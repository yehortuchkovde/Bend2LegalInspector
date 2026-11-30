#!/usr/bin/env python3
"""Evaluate frozen synthetic labels; report official-example coverage separately."""

import argparse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
from pathlib import Path
import subprocess

import validate

ROOT = Path(__file__).resolve().parent
DATA = ROOT / 'benchmarks'
CLASSES = ('PASS_SELECTED', 'FAIL', 'NEEDS_REVIEW')


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def measure(rows):
    """BEV = mean of per-gold-class complete-vector-and-verdict exact-match rates."""
    counts = Counter(row['expected']['verdict'] for row in rows)
    exact = {label: 0 for label in CLASSES}
    confusion = {gold: dict.fromkeys(CLASSES, 0) for gold in CLASSES}
    false_pass = false_fail = unnecessary_review = decisive = decidable = infrastructure = 0
    for row in rows:
        gold, actual = row['expected'], row['actual']
        confusion[gold['verdict']][actual['verdict']] += 1
        healthy = not row.get('infrastructure_error', False)
        infrastructure += not healthy
        if healthy and gold['vector'] == actual['vector'] and gold['verdict'] == actual['verdict']:
            exact[gold['verdict']] += 1
        false_pass += actual['verdict'] == 'PASS_SELECTED' and gold['verdict'] != 'PASS_SELECTED'
        false_fail += actual['verdict'] == 'FAIL' and gold['verdict'] == 'PASS_SELECTED'
        if gold['verdict'] != 'NEEDS_REVIEW':
            decidable += 1
            decisive += healthy and actual['verdict'] != 'NEEDS_REVIEW'
            unnecessary_review += actual['verdict'] == 'NEEDS_REVIEW'
    rates = {label: exact[label] / counts[label] if counts[label] else None for label in CLASSES}
    score = sum(rates.values()) / 3 if all(value is not None for value in rates.values()) else None
    nonpasses = counts['FAIL'] + counts['NEEDS_REVIEW']
    return {'balanced_exact_validation': score, 'class_counts': dict(counts), 'exact_counts': exact,
            'per_class_exact_rate': rates, 'overall_exact_rate': sum(exact.values()) / len(rows) if rows else None,
            'false_passes': false_pass, 'false_pass_rate': false_pass / nonpasses if nonpasses else None,
            'false_rejections_of_passing_cases': false_fail,
            'unnecessary_reviews': unnecessary_review,
            'decidable_case_coverage': decisive / decidable if decidable else None,
            'infrastructure_errors': infrastructure, 'confusion_matrix': confusion}


def metric_tests():
    sample = [{'id': label, 'expected': {'vector': {'R': value}, 'verdict': label}}
              for label, value in zip(CLASSES, ('PASS', 'FAIL', 'NEEDS_REVIEW'))]
    perfect = [{**r, 'actual': r['expected']} for r in sample]
    assert measure(perfect)['balanced_exact_validation'] == 1
    review = [{**r, 'actual': {'vector': {'R': 'NEEDS_REVIEW'}, 'verdict': 'NEEDS_REVIEW'}} for r in sample]
    assert abs(measure(review)['balanced_exact_validation'] - 1 / 3) < 1e-12
    assert measure(review)['decidable_case_coverage'] == 0
    accept = [{**r, 'actual': {'vector': {'R': 'PASS'}, 'verdict': 'PASS_SELECTED'}} for r in sample]
    assert measure(accept)['false_pass_rate'] == 1
    broken = [{**r, 'actual': r['expected'], 'infrastructure_error': True} for r in sample]
    assert measure(broken)['balanced_exact_validation'] == 0
    swapped = [{'expected': {'vector': {'R1': 'FAIL', 'R2': 'PASS'}, 'verdict': 'FAIL'},
                'actual': {'vector': {'R1': 'PASS', 'R2': 'FAIL'}, 'verdict': 'FAIL'}}]
    assert measure(swapped)['exact_counts']['FAIL'] == 0
    assert measure(swapped)['balanced_exact_validation'] is None  # missing classes cannot manufacture a perfect score


def evaluate_case(case):
    raw = json.dumps(case['input'], sort_keys=True, separators=(',', ':')).encode()
    assert sha(raw) == case['input_canonical_sha256'], case['id']
    report = validate.evaluate(case['input'], raw)
    infrastructure = any(reason.startswith('Bend execution unavailable:') for reason in report['review_reasons'])
    failures = report['legal_fragment_failures'] + report['commencement_procedure_failures'] + report.get('plan_profile_failures', [])
    expected_failed = {key for key, status in case['expected']['vector'].items() if status == 'FAIL'}
    categories_correct = True
    if report['versions']['profile'] == 'ACME_SHARED_V1':
        actual_failed = {key for key, status in report['vector'].items() if status == 'FAIL'}
        categories_correct = (
            {f['rule'] for f in report.get('plan_profile_failures', [])} == actual_failed & {'A_TOTAL'}
            and {f['rule'] for f in report['legal_fragment_failures']} == actual_failed - {'A_TOTAL'}
        )
    witnessed = {f['rule'] for f in failures if f['witness'] is not None and f.get('citation')}
    return {'id': case['id'], 'family': case['family'], 'expected': case['expected'],
            'actual': {'vector': report['vector'], 'verdict': report['verdict']},
            'infrastructure_error': infrastructure, 'review_reasons': report['review_reasons'],
            'all_expected_failures_have_sourced_witnesses': expected_failed <= witnessed,
            'failure_categories_correct': categories_correct,
            'failures': failures, 'input_sha256': sha(raw),
            'profile': report['versions']['profile'], 'rule_set': report['versions']['rule_set'],
            'input_schema': report['versions']['input_schema'],
            'encoded_bend_sha256': report['versions']['encoded_bend_sha256']}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true', help='fail if any frozen label differs or infrastructure fails')
    args = parser.parse_args()
    metric_tests()
    manifest = json.loads((DATA / 'dataset_manifest.json').read_text())
    raw = (DATA / 'synthetic.jsonl').read_bytes()
    assert sha(raw) == manifest['sha256'], 'dataset changed: review labels and version it explicitly'
    assert sha((DATA / 'build_dataset.py').read_bytes()) == manifest['generator_sha256'], 'generator changed: explicitly review/rebuild the dataset'
    official_raw = (DATA / 'official_examples.jsonl').read_bytes()
    assert sha(official_raw) == manifest['official_examples_sha256']
    sources = json.loads((DATA / 'sources_manifest.json').read_text())
    for source in sources['sources']:
        assert sha((DATA / source['file']).read_bytes()) == source['sha256'], source['file']
    plan_manifest = json.loads((ROOT / 'examples/payments/sources_manifest.json').read_text())
    for source in (plan_manifest['legal_source'], plan_manifest['profile_source']):
        assert sha((ROOT / 'examples/payments' / source['file']).read_bytes()) == source['sha256']
    cases = [json.loads(line) for line in raw.splitlines()]
    assert len(cases) == manifest['case_count'] and len({c['id'] for c in cases}) == len(cases)
    assert len({c['input_canonical_sha256'] for c in cases}) == len(cases), 'duplicate inputs inflate the benchmark'
    assert Counter(c['expected']['verdict'] for c in cases) == manifest['class_counts']
    official = [json.loads(line) for line in official_raw.splitlines()]
    assert len(official) == 9
    official_failures = [case for case in official if case['full_order_qualification_label'] == 'FAIL']
    assert {case['id'] for case in official_failures} == {'d_2_1', 'd_2_3', 'd_2_4'}
    assert all(case['full_order_qualification_label'] in (None, 'FAIL') for case in official)
    # No faithful encoding exists for these examples yet. Do not equate missing coverage with correct review.
    assert all(not c['supported_by_current_model'] for c in official)
    print(f'Evaluating {len(cases)} frozen synthetic cases...', flush=True)
    with ThreadPoolExecutor(max_workers=4) as executor:
        rows = []
        for row in executor.map(evaluate_case, cases):
            rows.append(row)
            if len(rows) % 50 == 0:
                print(f'  {len(rows)}/{len(cases)} complete', flush=True)
    scores = measure(rows)
    baselines = {}
    for label, value in [('always_review', 'NEEDS_REVIEW'), ('always_pass', 'PASS'), ('always_fail', 'FAIL')]:
        verdict = {'always_review': 'NEEDS_REVIEW', 'always_pass': 'PASS_SELECTED', 'always_fail': 'FAIL'}[label]
        baseline_rows = [{**r, 'infrastructure_error': False,
                          'actual': {'vector': dict.fromkeys(r['expected']['vector'], value), 'verdict': verdict}} for r in rows]
        baselines[label] = measure(baseline_rows)
    per_family = {family: measure([r for r in rows if r['family'] == family])
                  for family in sorted({r['family'] for r in rows})}
    failure_cases = [r for r in rows if any(value == 'FAIL' for value in r['expected']['vector'].values())]
    report = {'dataset_version': manifest['dataset_version'], 'dataset_sha256': manifest['sha256'],
              'dataset_manifest_sha256': sha((DATA / 'dataset_manifest.json').read_bytes()),
              'case_count': len(rows), 'metric': 'Balanced Exact Validation (BEV), project-defined synthetic conformance metric',
              'scores': scores, 'constant_baselines': baselines, 'per_family': per_family,
              'public_examples': {'source': '29 CFR 2530.206(b)(2), (c)(2), (d)(2)', 'total': len(official),
                                  'faithfully_encoded': 0, 'coverage': 0.0, 'accuracy': None,
                                  'explicit_failure_labels': len(official_failures),
                                  'partial_conclusion_labels': len(official) - len(official_failures),
                                  'reason': 'Three explicit primary-scenario failures and six partial conclusions; no faithful encodings for the current pension models. Excluded from synthetic accuracy.'},
              'failure_witness_case_count': len(failure_cases),
              'failure_category_errors': sum(not row['failure_categories_correct'] for row in rows),
              'failure_witness_coverage': sum(r['all_expected_failures_have_sourced_witnesses'] for r in failure_cases) / len(failure_cases) if failure_cases else None,
              'version_hashes': {name: sha((ROOT / name).read_bytes()) for name in ('main.bend', 'LAWS.bend', 'validate.py', 'benchmark.py')},
              'profile_and_source_hashes': {name: sha((ROOT / name).read_bytes()) for name in (
                  'examples/minimal/CUSTOM_RULES.md', 'examples/minimal/sources/manifest.json',
                  'examples/payments/CUSTOM_RULES.md', 'examples/payments/sources_manifest.json',
                  'benchmarks/sources_manifest.json')},
              'compiler': subprocess.check_output([str(validate.BEND), 'version'], text=True).strip(),
              'verification_scope': 'Built-in Bend checking/evaluation; no kernel-verification claim. JSON and synthetic labelling oracle are outside the proof.',
              'limitations': manifest['limitations']}
    (DATA / 'results.json').write_text(json.dumps(report, indent=2) + '\n')
    (DATA / 'predictions.jsonl').write_text(''.join(json.dumps(row, sort_keys=True) + '\n' for row in rows))
    print(json.dumps({'BEV': scores['balanced_exact_validation'], 'false_passes': scores['false_passes'],
                      'decidable_case_coverage': scores['decidable_case_coverage'], 'public_example_coverage': '0/9'}, indent=2))
    wrong = [r for r in rows if r['actual'] != r['expected'] or r['infrastructure_error']
             or not r['all_expected_failures_have_sourced_witnesses'] or not r['failure_categories_correct']]
    for row in wrong[:12]:
        print('MISMATCH', json.dumps(row))
    if args.check and wrong:
        raise SystemExit(1)


if __name__ == '__main__':
    main()
