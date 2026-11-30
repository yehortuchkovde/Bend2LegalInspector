#!/usr/bin/env python3
"""Optimize a registered company case without editing its common/ad hoc rules."""

import argparse
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timedelta
import hashlib
import itertools
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile

import validate

ROOT = Path(__file__).resolve().parent
CATALOGUE = ROOT / 'catalogue/optimization'
BEND = ROOT / '.tools/bend/bin/bend'
ORDERS = {''.join(order) for order in itertools.permutations('ABC')}


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def read_json(path):
    return validate.load(path.read_bytes())


def encode_plan(plan):
    if not isinstance(plan, dict) or set(plan) != {'order', 'modes'}:
        raise ValueError('candidate may contain only order and modes; it cannot edit case facts or rules')
    if (not isinstance(plan['order'], list) or len(plan['order']) != 3
            or any(type(job) is not str for job in plan['order']) or set(plan['order']) != set('ABC')):
        raise ValueError('candidate must schedule A, B and C exactly once')
    if not isinstance(plan['modes'], dict) or set(plan['modes']) != set('ABC'):
        raise ValueError('one mode is required for every job')
    if any(value not in ('STANDARD', 'EXPEDITED') for value in plan['modes'].values()):
        raise ValueError('unsupported mode')
    bits = ['True{}' if plan['modes'][job] == 'EXPEDITED' else 'False{}' for job in 'ABC']
    return 'A.OpsPlan{A.OpsOrder' + ''.join(plan['order']) + '{}, ' + ', '.join(bits) + '}'


def nat(value):
    if type(value) is not int or not 0 <= value <= 4294967295:
        raise ValueError('unknown or unsupported exact cents/slot value')
    return f'{value}n'


def render_binding(case, initial, proposed):
    if [job['job_id'] for job in case['jobs']] != list('ABC'):
        raise ValueError('this category requires exactly jobs A/B/C')
    rules = case['ad_hoc_laws']
    fixed = {'required_jobs': ['A', 'B', 'C'], 'single_team': True, 'nonpreemptive': True,
             'no_idle': True, 'standard_duration_slots': 2, 'expedited_duration_slots': 1, 'minimum_margin_cents': 0}
    if set(rules) != {'budget_cents', 'deadline_slots', *fixed} or any(rules[key] != value for key, value in fixed.items()):
        raise ValueError('unsupported company scheduling category')
    if set(rules['deadline_slots']) != set('ABC') or any(type(v) is not int or not 1 <= v <= 6 for v in rules['deadline_slots'].values()):
        raise ValueError('unknown or unsupported SLA deadline')
    jobs = []
    for job in case['jobs']:
        if set(job) != {'job_id', 'common_proposal', 'fee_cents', 'standard_cost_cents', 'expedited_cost_cents'}:
            raise ValueError('missing or unsupported job data')
        proposal = job['common_proposal']
        if proposal['profile_id'] != validate.PROFILE:
            raise ValueError('unsupported common-rule profile')
        _, issues = validate.encode(proposal)
        if issues:
            raise ValueError('common input requires review: ' + '; '.join(issues))
        fields = []
        for key, kind in validate.FIELDS.items():
            value = proposal['facts'][key]
            literal = ('True{}' if value else 'False{}') if kind == 'Bool' else nat(value)
            fields.append('Some{' + literal + '}')
        facts = 'A.Facts{' + ', '.join(fields) + '}'
        award = nat(proposal['proposal']['new_monthly_award_cents'])
        prices = ', '.join(nat(job[key]) for key in ('fee_cents', 'standard_cost_cents', 'expedited_cost_cents'))
        jobs.append('A.OpsJob{' + facts + ', A.Candidate{Some{' + award + '}}, ' + prices + '}')
    lines = ['import Base', 'import ../../../main.bend as A', '',
             '# Immutable case/policy binding; checked against case.json by optimize.py.',
             'def scenario() -> A.OpsCase:',
             '  A.OpsCase{' + ', '.join(jobs + [nat(rules['budget_cents'])] + [nat(rules['deadline_slots'][j]) for j in 'ABC']) + '}',
             '', 'def initial() -> A.OpsPlan:', '  ' + encode_plan(initial), '',
             'def proposed() -> A.OpsPlan:', '  ' + encode_plan(proposed), '']
    return '\n'.join(lines) + '\n'


def load_case(identifier):
    manifest = read_json(CATALOGUE / 'manifest.json')
    entries = [entry for entry in manifest['entries'] if identifier in (entry['id'], entry['directory'])]
    if len(entries) != 1:
        raise ValueError('unknown case; choose month_close, early_close or tight_budget')
    entry = entries[0]
    folder = CATALOGUE / entry['directory']
    for filename, key in [('case.json', 'case_sha256'), ('expected_results.json', 'expected_results_sha256'),
                          ('AD_HOC_LAWS.md', 'ad_hoc_laws_sha256'), ('oracle_enumeration.json', 'oracle_sha256')]:
        if sha((folder / filename).read_bytes()) != entry[key]:
            raise ValueError(filename + ' changed: register a reviewed case/version instead of changing its rules silently')
    case = read_json(folder / 'case.json')
    if case['category'] != manifest['category'] or case['case_id'] != entry['id']:
        raise ValueError('case identity/category mismatch')
    calendar = case['calendar']
    start = datetime.fromisoformat(calendar['window_start'].replace('Z', '+00:00'))
    if calendar['timezone'] != 'UTC' or start.utcoffset() != timedelta(0) or calendar['slot_minutes'] != 60 or len(calendar['slot_ends']) != 6:
        raise ValueError('unsupported calendar; six explicit one-hour UTC slots required')
    for index, end in enumerate(calendar['slot_ends'], start=1):
        if datetime.fromisoformat(end.replace('Z', '+00:00')) != start + timedelta(hours=index):
            raise ValueError('calendar slots are inconsistent')
    proposed_file = 'ai_plan.json' if (folder / 'ai_plan.json').exists() else 'minimum_timeline_cost_plan.json'
    expected_binding = render_binding(case, read_json(folder / 'initial_plan.json'), read_json(folder / proposed_file))
    if (folder / 'case.bend').read_text() != expected_binding:
        raise ValueError('Bend case binding differs from the fixed JSON case/candidates')
    return folder, case


def bend_query(folder, expression, result_type='String', law_source=None):
    prelude = ('import Base\nimport ../../main.bend as A\n'
               f'import ../../catalogue/optimization/{folder.name}/case.bend as C\n')
    source = prelude + (law_source if law_source else f'def main() -> {result_type}:\n  {expression}\n')
    with tempfile.TemporaryDirectory(prefix='ops_', dir=ROOT / '.tools') as temp:
        path = Path(temp) / 'query.bend'
        path.write_text(source)
        result = subprocess.run([str(BEND), str(path), *(['--check-only'] if law_source else [])],
                                cwd=ROOT, text=True, capture_output=True, timeout=180,
                                env={**os.environ, 'BEND_NO_TELEMETRY': '1'}, check=False)
    return result, source


def require_output(result):
    if result.returncode:
        raise RuntimeError((result.stdout + result.stderr).strip())
    return result.stdout.strip()


def parse_assessment(wire):
    values = wire.split(',')
    if len(values) != 11 or any(value not in ('0', '1') for value in values[:5]):
        raise RuntimeError('invalid native assessment wire format')
    numbers = [int(value) for value in values[5:7]]
    margin = None if values[7] == 'NA' else int(values[7])
    finish = dict(zip('ABC', (int(value) for value in values[8:])))
    return {'checks': dict(zip(('COMMON', 'B1_BUDGET', 'T1_DEADLINES', 'F1_FUNDED'), (v == '1' for v in values[:4]))),
            'admitted': values[4] == '1', 'cost_cents': numbers[0], 'fees_cents': numbers[1],
            'guarded_margin_cents': margin, 'finish_slots': finish}


def assess(folder, plan):
    result, _ = bend_query(folder, 'A.ops_assessment_wire(A.ops_assess(C.scenario(), ' + encode_plan(plan) + '))')
    return parse_assessment(json.loads(require_output(result)))


def solve(folder):
    result, _ = bend_query(folder, 'A.ops_optimize(C.scenario())', 'Maybe<&2, A.OpsPlan>')
    output = require_output(result)
    if output == 'None{}':
        return None
    order = re.findall(r'OpsOrder(ABC|ACB|BAC|BCA|CAB|CBA)\{\}', output)
    bits = re.findall(r'\b(True|False)\{\}', output)
    if len(order) != 1 or len(bits) != 3:
        raise RuntimeError('unrecognised native optimizer result: ' + output)
    return {'order': list(order[0]), 'modes': dict(zip('ABC', ('EXPEDITED' if bit == 'True' else 'STANDARD' for bit in bits)))}


def verify_certificate(folder):
    result = subprocess.run([str(BEND), str(folder / 'LAWS.bend'), '--check-only'], cwd=ROOT, text=True,
                            capture_output=True, timeout=300, env={**os.environ, 'BEND_NO_TELEMETRY': '1'}, check=False)
    require_output(result)
    if 'ALL PROOFS CHECK' not in result.stdout:
        raise RuntimeError('certificate checker returned no success marker')
    return 'Case-specific optimization certificate passed Bend --check-only; no kernel-verification claim.'


def report_case(identifier, candidate=None, check_proof=True):
    folder, case = load_case(identifier)
    certificate = verify_certificate(folder) if check_proof else 'Checked separately by make prove; this invocation evaluates candidates.'
    common = {}
    for job in case['jobs']:
        raw = json.dumps(job['common_proposal'], sort_keys=True).encode()
        report = validate.evaluate(job['common_proposal'], raw)
        common[job['job_id']] = {'verdict': report['verdict'], 'vector': report['vector']}
    best = solve(folder)
    selected = candidate if candidate is not None else best
    assessment = assess(folder, selected) if selected is not None else None
    initial = assess(folder, read_json(folder / 'initial_plan.json'))
    best_assessment = assess(folder, best) if best is not None else None
    if any(item['verdict'] != 'PASS_SELECTED' for item in common.values()):
        outcome = 'NEEDS_REVIEW' if any(item['verdict'] == 'NEEDS_REVIEW' for item in common.values()) else 'FAIL'
        business = 'BLOCKED_COMMON_CHECKS'
    elif best is None:
        outcome, business = 'NEEDS_REVIEW', 'NO_FEASIBLE_SCHEDULE_IN_CATEGORY'
    elif not assessment['admitted']:
        outcome, business = 'FAIL', 'AD_HOC_CONSTRAINT_FAILURE'
    else:
        outcome, business = 'PASS_SELECTED', 'FEASIBLE_SCHEDULE'
    optimal = bool(assessment and assessment['admitted'] and assessment['cost_cents'] == best_assessment['cost_cents'])
    gap = assessment['cost_cents'] - best_assessment['cost_cents'] if assessment and assessment['admitted'] and best_assessment else None
    result = {'case_id': case['case_id'], 'category': case['category'], 'verdict': outcome, 'business_outcome': business,
              'common_checks': common, 'ad_hoc_laws': case['ad_hoc_laws'], 'candidate': selected,
              'assessment': assessment, 'optimal_within_category': optimal, 'optimality_gap_cents': gap,
              'contribution_margin_cents': assessment['guarded_margin_cents'] if assessment and assessment['admitted'] else None,
              'initial_assessment': initial, 'best_plan': best, 'best_assessment': best_assessment,
              'saving_vs_initial_cents': initial['cost_cents'] - best_assessment['cost_cents'] if initial['admitted'] and best_assessment else None,
              'certificate': certificate, 'calendar': case['calendar'],
              'versions': {'case': case['case_id'], 'rules': case['rule_set_version'],
                           'case_sha256': sha((folder / 'case.json').read_bytes()), 'ad_hoc_laws_sha256': sha((folder / 'AD_HOC_LAWS.md').read_bytes()),
                           'certificate_sha256': sha((folder / 'LAWS.bend').read_bytes()), 'binding_sha256': sha((folder / 'case.bend').read_bytes()),
                           'model_sha256': sha((ROOT / 'main.bend').read_bytes()), 'adapter_sha256': sha(Path(__file__).read_bytes())},
              'limits': ['Maximum contribution margin only in the 48-schedule category and fixed case policy.',
                         'Fees/costs/durations, equal quality, supplied legal facts and other eligibility are synthetic/trusted assumptions.',
                         'No overhead/tax/risk model, real profitability claim, new legal coverage, payment authorisation or filing.']}
    if assessment:
        result['finish_utc'] = {job: case['calendar']['slot_ends'][slot - 1] for job, slot in assessment['finish_slots'].items()}
    if best is None:
        timely_plan = read_json(folder / 'minimum_timeline_cost_plan.json')
        timely = assess(folder, timely_plan)
        if not timely['checks']['T1_DEADLINES'] or timely['cost_cents'] <= case['ad_hoc_laws']['budget_cents']:
            raise RuntimeError('minimum-timeline-cost witness does not support the stated budget shortfall')
        shortfall = timely['cost_cents'] - case['ad_hoc_laws']['budget_cents']
        result['minimum_timely_cost_cents'] = timely['cost_cents']
        result['budget_shortfall_cents'] = shortfall
        result['recommendation'] = f'Management could consider a new policy with at least ${shortfall / 100:.2f} more budget; the current case is not altered.'
    return result


def test_catalogue():
    summary = {}
    for name in ('month_close', 'early_close', 'tight_budget'):
        folder, case = load_case(name)
        oracle = read_json(folder / 'oracle_enumeration.json')
        # Bound intermediate report size in the prototype evaluator; do not alter
        # prices, category or labels to avoid a resource limit.
        chunks = [oracle['rows'][start:start + 8] for start in range(0, 48, 8)]
        def assess_chunk(chunk):
            plans = '[' + ', '.join(encode_plan(row['plan']) for row in chunk) + ']'
            expression = 'A.ops_assessments_wire(A.ops_assess_ready_many(A.ops_common_ready(C.scenario()), C.scenario(), ' + plans + '))'
            result, _ = bend_query(folder, expression)
            wires = json.loads(require_output(result)).split(';')
            if wires[-1] != '':
                raise RuntimeError('incomplete batch wire format')
            return [parse_assessment(wire) for wire in wires[:-1]]
        with ThreadPoolExecutor(max_workers=3) as executor:
            rows = [row for chunk in executor.map(assess_chunk, chunks) for row in chunk]
        assert len(rows) == oracle['category_count'] == 48
        for actual, expected in zip(rows, oracle['rows']):
            assert actual == {k: v for k, v in expected.items() if k != 'plan'}, (name, expected['plan'], actual, expected)
        feasible = [row for row in rows if row['admitted']]
        assert len(feasible) == oracle['feasible_count']
        best = solve(folder)
        if best is None:
            assert not feasible and oracle['best_cost_cents'] is None
        else:
            actual = assess(folder, best)
            assert actual['admitted'] and actual['cost_cents'] == oracle['best_cost_cents']
        expected = read_json(folder / 'expected_results.json')
        assert len(feasible) == expected['feasible_count']
        initial = assess(folder, read_json(folder / 'initial_plan.json'))
        trace = {'workflow': 'AI agent proposed candidates and authored case-specific laws. Bend searched the finite category and checked the proofs; no external AI invocation is claimed.',
                 'initial_plan': read_json(folder / 'initial_plan.json'), 'initial_assessment': initial,
                 'solver_plan': best, 'category_count': 48, 'feasible_count': len(feasible)}
        if best:
            assert initial['admitted'] and initial['cost_cents'] == expected['initial_cost_cents']
            assert initial['guarded_margin_cents'] == expected['initial_margin_cents']
            assert actual['cost_cents'] == expected['optimal_cost_cents'] and actual['guarded_margin_cents'] == expected['optimal_margin_cents']
            assert initial['cost_cents'] - actual['cost_cents'] == expected['saving_cents']
            assert best == read_json(folder / 'ai_plan.json')
            false_claim = ('law initial_is_optimal_against_this_feasible_challenger:\n'
                           '  {Nat.is_le(A.ops_cost(C.scenario(), C.initial()), A.ops_cost(C.scenario(), C.proposed())) == True{} : Bool}\n'
                           'def initial_is_optimal_against_this_feasible_challenger():\n  {==}\n')
            rejected, source = bend_query(folder, '', law_source=false_claim)
            assert rejected.returncode and 'SOME PROOFS FAIL' in rejected.stdout + rejected.stderr
            assert 'stack overflow' not in rejected.stdout + rejected.stderr
            trace['rejected_suboptimal_claim'] = {'source': source, 'checker_output': rejected.stdout + rejected.stderr}
            trace['improvement_cents'] = initial['cost_cents'] - actual['cost_cents']
        else:
            assert not initial['admitted'] and not initial['checks']['B1_BUDGET']
            trace['reason'] = 'Budget $750 is below the proved $800 minimum timely cost; no constraints were relaxed.'
        (folder / 'ai_trace.json').write_text(json.dumps(trace, indent=2) + '\n')
        summary[name] = {'category_count': 48, 'feasible_count': len(feasible), 'optimal_plan': best,
                         'optimal_cost_cents': actual['cost_cents'] if best else None,
                         'optimal_margin_cents': actual['guarded_margin_cents'] if best else None,
                         'initial_cost_cents': initial['cost_cents'],
                         'initial_margin_cents': initial['guarded_margin_cents'] if initial['admitted'] else None,
                         'saving_cents': initial['cost_cents'] - actual['cost_cents'] if best else None,
                         'expected_economics': expected}
        print('PASS optimization', name, '48/48 oracle matches; feasible', len(feasible), 'best', oracle['best_cost_cents'], flush=True)
    for invalid in ({'order': ['A', 'A', 'C'], 'modes': dict.fromkeys('ABC', 'STANDARD')},
                    {'order': [{}, 'B', 'C'], 'modes': dict.fromkeys('ABC', 'STANDARD')},
                    {'order': list('ABC'), 'modes': dict.fromkeys('ABC', 'STANDARD'), 'budget_cents': 999999}):
        try:
            encode_plan(invalid)
        except ValueError:
            pass
        else:
            raise AssertionError('candidate edited the category/rules')
    (CATALOGUE / 'results.json').write_text(json.dumps({'verification_scope': 'make prove checks case-specific universal laws; runtime tests matched all 144 schedules to independent oracle data. No kernel-verification claim.', 'cases': summary}, indent=2) + '\n')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('case', nargs='?', help='registered catalogue case name')
    parser.add_argument('--candidate', type=Path)
    parser.add_argument('--test', action='store_true')
    args = parser.parse_args()
    if args.test:
        test_catalogue()
        return 0
    if args.case is None:
        parser.error('specify a registered case or --test')
    try:
        result = report_case(args.case, read_json(args.candidate) if args.candidate else None)
    except (ValueError, KeyError, TypeError, OSError, RuntimeError, subprocess.TimeoutExpired) as error:
        print(json.dumps({'verdict': 'NEEDS_REVIEW', 'reason': str(error)}, indent=2))
        return 2
    print(json.dumps(result, indent=2))
    return {'PASS_SELECTED': 0, 'FAIL': 1, 'NEEDS_REVIEW': 2}[result['verdict']]


if __name__ == '__main__':
    raise SystemExit(main())
