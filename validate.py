#!/usr/bin/env python3
"""JSON boundary for the three Bend checks; no duplicate implementation of rules."""

import argparse
import copy
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent
EXAMPLES = ROOT / 'examples/minimal'
BEND = ROOT / '.tools/bend/bin/bend'
PROFILE = 'DEMO_MMC_STYLE_V1'
RULE_SET = 'DEMO_THREE_CHECKS_2026_11_30_V1'
SCHEMA = 'MINIMAL_PROPOSAL_V1'
FIELDS = {
    'monthly_pension_cents': 'Nat',
    'prior_award_cents': 'Nat',
    'appeal_window_expired': 'Bool',
    'participant_written_waiver_received': 'Bool',
    'recipient_written_waiver_received': 'Bool',
    'election_paperwork_complete_and_received': 'Bool',
    'active_appeal': 'Bool',
}
SOURCES = {
    'R1': {'citation': '29 USC §1056(d)(3)(D)(iii) (partial)', 'url': 'https://uscode.house.gov/us/usc/119-118/t29/s1056/'},
    'R2': {'citation': 'Marsh defined-benefit procedures I.7, printed p.3 (partial)', 'url': 'https://clients.qdros.com/clients/mmc/db-procedures_1.29.2026.pdf#page=3'},
    'R3': {'citation': 'Marsh defined-benefit procedures II.3, pp.8–9, paperwork note p.9 (partial)', 'url': 'https://clients.qdros.com/clients/mmc/db-procedures_1.29.2026.pdf#page=9'},
}
CHECK_NAMES = {'RulePass': 'PASS', 'RuleFail': 'FAIL', 'RuleUnknown': 'NEEDS_REVIEW'}
VERDICT_NAMES = {'PassSelected': 'PASS_SELECTED', 'Failed': 'FAIL', 'Review': 'NEEDS_REVIEW'}


def digest(data):
    return hashlib.sha256(data).hexdigest()


def unique_object(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError(f'duplicate JSON key: {key}')
        result[key] = value
    return result


def reject_constant(value):
    raise ValueError(f'invalid JSON constant: {value}')


def load(raw):
    return json.loads(raw, object_pairs_hook=unique_object,
                      parse_constant=reject_constant)


def encode(document):
    """Preserve every required value; unsupported input cannot select another rule set."""
    issues = []
    supported = True
    if not isinstance(document, dict):
        document = {}
        issues.append('input must be a JSON object')
        supported = False
    if document.get('profile_id') != PROFILE:
        issues.append('missing or unsupported profile_id')
        supported = False
    extra = set(document) - {'profile_id', 'facts', 'proposal'}
    if extra:
        issues.append('unsupported top-level fields: ' + ', '.join(sorted(extra)))
        supported = False

    def section(name, allowed):
        nonlocal supported
        value = document.get(name)
        if not isinstance(value, dict):
            issues.append(f'{name} must be an object')
            supported = False
            return {}
        extras = set(value) - set(allowed)
        if extras:
            issues.append(f'unsupported {name} fields: ' + ', '.join(sorted(extras)))
            supported = False
        return value

    facts = section('facts', FIELDS)
    proposal = section('proposal', ['new_monthly_award_cents'])

    def observed(values, key, kind, section_name):
        value = values.get(key)
        if value is None:
            issues.append(f'unknown required fact: {section_name}.{key}')
            return 'None{}'
        valid = type(value) is bool if kind == 'Bool' else type(value) is int and 0 <= value <= 4294967295
        if not valid:
            issues.append(f'unsupported {section_name}.{key}: expected ' + ('Boolean' if kind == 'Bool' else 'integer cents in 0..4294967295'))
            return 'None{}'
        literal = ('True{}' if value else 'False{}') if kind == 'Bool' else f'{value}n'
        return f'Some{{{literal}}}'

    fields = [observed(facts, key, kind, 'facts') for key, kind in FIELDS.items()]
    award = observed(proposal, 'new_monthly_award_cents', 'Nat', 'proposal')
    profile = 'True{}' if supported else 'False{}'
    expression = f'A.validate({profile}, A.Facts{{' + ', '.join(fields) + f'}}, A.Candidate{{{award}}})'
    return expression, issues


def execute(expression):
    # Only validated numeric/Boolean literals enter generated code. No user text is executable.
    source = 'import Base\nimport ../../main.bend as A\ndef main() -> A.Report:\n  ' + expression + '\n'
    with tempfile.TemporaryDirectory(prefix='minimal_', dir=ROOT / '.tools') as temp:
        path = Path(temp) / 'input.bend'
        path.write_text(source)
        result = subprocess.run([str(BEND), str(path)], cwd=ROOT, text=True, capture_output=True,
                                env={**os.environ, 'BEND_NO_TELEMETRY': '1'}, timeout=60, check=False)
    if result.returncode:
        raise RuntimeError((result.stdout + result.stderr).strip())
    tokens = re.findall(r'\b(RulePass|RuleFail|RuleUnknown|PassSelected|Failed|Review)\{\}', result.stdout)
    if len(tokens) != 4 or any(t not in CHECK_NAMES for t in tokens[:3]) or tokens[3] not in VERDICT_NAMES:
        raise RuntimeError('unrecognised Bend result: ' + result.stdout.strip())
    return dict(zip(('R1', 'R2', 'R3'), (CHECK_NAMES[t] for t in tokens[:3]))), VERDICT_NAMES[tokens[3]], digest(source.encode())


def evaluate(document, raw):
    expression, issues = encode(document)
    try:
        vector, verdict, encoding_hash = execute(expression)
    except (OSError, RuntimeError, subprocess.TimeoutExpired) as error:
        vector = dict.fromkeys(SOURCES, 'NEEDS_REVIEW')
        verdict, encoding_hash = 'NEEDS_REVIEW', None
        issues.append('Bend execution unavailable: ' + str(error))
    facts = document.get('facts', {}) if isinstance(document, dict) else {}
    facts = facts if isinstance(facts, dict) else {}
    if facts.get('active_appeal') is True:
        issues.append('active appeal unsupported: Marsh I.8 is outside this model')
    failures = []
    for rule, status in vector.items():
        if status != 'FAIL':
            continue
        if rule == 'R1':
            prior, new, pension = facts['prior_award_cents'], document['proposal']['new_monthly_award_cents'], facts['monthly_pension_cents']
            witness = {'prior_award_cents': prior, 'new_monthly_award_cents': new, 'monthly_pension_cents': pension,
                       'combined_award_cents': prior + new, 'excess_cents': prior + new - pension}
        elif rule == 'R2':
            witness = {key: facts[key] for key in ('appeal_window_expired', 'participant_written_waiver_received', 'recipient_written_waiver_received')}
        else:
            witness = {'election_paperwork_complete_and_received': facts['election_paperwork_complete_and_received']}
        failures.append({'rule': rule, **SOURCES[rule], 'witness': witness})
    manifest = json.loads((EXAMPLES / 'sources/manifest.json').read_text())
    return {
        'verdict': verdict, 'vector': vector,
        'legal_fragment_failures': [f for f in failures if f['rule'] == 'R1'],
        'commencement_procedure_failures': [f for f in failures if f['rule'] != 'R1'],
        'review_reasons': issues,
        'checked_constraints': [{'rule': rule, 'result': vector[rule], **source} for rule, source in SOURCES.items()],
        'versions': {'rule_set': RULE_SET, 'profile': PROFILE, 'submitted_profile': document.get('profile_id') if isinstance(document, dict) else None,
                     'input_schema': SCHEMA, 'input_sha256': digest(raw),
                     'rules_sha256': digest((EXAMPLES / 'CUSTOM_RULES.md').read_bytes()),
                     'adapter_sha256': digest(Path(__file__).read_bytes()),
                     'sources_manifest_sha256': digest((EXAMPLES / 'sources/manifest.json').read_bytes()),
                     'implementation_sha256': digest((ROOT / 'main.bend').read_bytes()),
                     'laws_sha256': digest((ROOT / 'LAWS.bend').read_bytes()), 'encoded_bend_sha256': encoding_hash},
        'source_versions': manifest['sources'],
        'external_assumptions': ['One pension; one unchanged qualified prior award; fixed monthly amounts on the same payment basis.',
                                 'Qualification and all other commencement eligibility are supplied assumptions.',
                                 'Source interpretation, faithful JSON encoding, source records, signatures, waiver meaning, expiry, document completeness and actual receipt are trusted.'],
        'exclusions': ['All constraints other than R1/R2/R3; complete Marsh profile; calendar calculation; active-appeal processing.',
                       'Actuarial/benefit-form rules; changing prior awards; payment/life-state tables; document extraction; payment authorisation; court filing.'],
        'verification_scope': 'Bend built-in checking/evaluation; make prove and make test use --check-only. No kernel-verification claim. JSON adapter is outside the formal proof.',
        'encoded_expression': expression,
    }


def test_fixtures():
    expected = json.loads((EXAMPLES / 'expected_results.json').read_text())
    baseline = load((EXAMPLES / 'proposal.json').read_bytes())
    for name, label in expected['cases'].items():
        raw = (EXAMPLES / 'cases' / f'{name}.json').read_bytes()
        document = load(raw)
        declared = copy.deepcopy(baseline)
        for path, value in label['mutation'].items():
            section, key = path.split('.')
            declared[section][key] = value
        assert document == declared, f'{name}: undeclared mutation of fixed facts/candidate'
        actual = evaluate(document, raw)
        assert (actual['vector'], actual['verdict']) == (label['vector'], label['verdict']), (name, actual)
        assert not any(reason.startswith('Bend execution unavailable:') for reason in actual['review_reasons']), actual
        assert [f['rule'] for f in actual['legal_fragment_failures']] == (['R1'] if label['vector']['R1'] == 'FAIL' else [])
        assert [f['rule'] for f in actual['commencement_procedure_failures']] == [r for r in ('R2', 'R3') if label['vector'][r] == 'FAIL']
        print(f"PASS {name}: {list(actual['vector'].values())} / {actual['verdict']}")
    # Independently specified boundary contract: every missing field must prevent acceptance.
    for section, keys in [('facts', list(FIELDS)), ('proposal', ['new_monthly_award_cents'])]:
        for key in keys:
            document = copy.deepcopy(baseline)
            del document[section][key]
            result = evaluate(document, json.dumps(document).encode())
            vector = dict.fromkeys(SOURCES, 'PASS')
            if key != 'active_appeal':
                rule = ('R1' if key in ('monthly_pension_cents', 'prior_award_cents', 'new_monthly_award_cents')
                        else 'R3' if key == 'election_paperwork_complete_and_received' else 'R2')
                vector[rule] = 'NEEDS_REVIEW'
            assert (result['vector'], result['verdict']) == (vector, 'NEEDS_REVIEW') and result['review_reasons'], (key, result)
    # Unsupported profile, candidate-supplied rules, non-integer/negative/oversized cents.
    for path, value in [('profile_id', 'OTHER'), ('rules', {}), ('proposal.new_monthly_award_cents', -1),
                        ('proposal.new_monthly_award_cents', True), ('proposal.new_monthly_award_cents', 1.5),
                        ('proposal.new_monthly_award_cents', 4294967296)]:
        document = copy.deepcopy(baseline)
        if '.' in path:
            section, key = path.split('.'); document[section][key] = value
        else:
            document[path] = value
        result = evaluate(document, json.dumps(document).encode())
        vector = dict.fromkeys(SOURCES, 'PASS')
        if path.startswith('proposal.'):
            vector['R1'] = 'NEEDS_REVIEW'
        assert (result['vector'], result['verdict']) == (vector, 'NEEDS_REVIEW') and result['review_reasons'], (path, result)
    try:
        load(b'{"profile_id":"DEMO_MMC_STYLE_V1","profile_id":"OTHER"}')
    except ValueError:
        pass
    else:
        raise AssertionError('duplicate keys accepted')
    for source in json.loads((EXAMPLES / 'sources/manifest.json').read_text())['sources']:
        assert digest((EXAMPLES / 'sources' / source['file']).read_bytes()) == source['sha256']
    print('PASS missing-field, unsupported-input, duplicate-key, failure-category and source-hash checks')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('proposal', type=Path, nargs='?')
    parser.add_argument('--test', action='store_true')
    args = parser.parse_args()
    if args.test:
        test_fixtures()
        return 0
    if args.proposal is None:
        parser.error('supply a proposal.json or --test')
    raw = args.proposal.read_bytes()
    try:
        report = evaluate(load(raw), raw)
    except (ValueError, UnicodeDecodeError) as error:
        report = evaluate({}, raw)
        report['review_reasons'].insert(0, 'invalid JSON: ' + str(error))
    print(json.dumps(report, indent=2))
    return {'PASS_SELECTED': 0, 'FAIL': 1, 'NEEDS_REVIEW': 2}[report['verdict']]


if __name__ == '__main__':
    raise SystemExit(main())
