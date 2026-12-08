#!/usr/bin/env python3
"""Verify submitted JSON with existing pension checks and new scheduling rules."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0,str(ROOT / 'scheduling'))
import adapter

BEND = ROOT / '.tools/bend/bin/bend'
LABELS = ['W1_LABOR_QUOTA','L1_SELECTED_INTAKE','S1_COMPLETENESS','R1_D1_T1_TEAM_TIMELINE','P1_DEPENDENCIES','B1_BUDGET','F1_FUNDED']
BOUND = 15815


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def check_binding():
    manifest = adapter.load(HERE/'manifest.json')
    for name,value in manifest['fixed_sha256'].items():
        if digest((HERE/name).read_bytes()) != value:
            raise ValueError(f'fixed {name} changed; register a new reviewed case/version')
    case = adapter.load(HERE/'case.json')
    if (HERE/'case.bend').read_text() != adapter.binding(case,adapter.load(HERE/'results/planted.json')):
        raise ValueError('JSON/Bend case binding mismatch')
    return case


def prelude(proof=True):
    return ('import Base\nimport ../../../../scheduling/main.bend as S\nimport ../case.bend as C\n'
            + ('import ../LAWS.bend as Certificate\n' if proof else ''))


def execute(source, check_only=False):
    # Same directory as saved candidate_certificate.bend: imports remain reproducible.
    with tempfile.NamedTemporaryFile(mode='w',suffix='.bend',prefix='candidate_',dir=HERE/'results',delete=False) as out:
        out.write(source)
        path=Path(out.name)
    try:
        r=subprocess.run([str(BEND),str(path)]+(['--check-only'] if check_only else []),cwd=ROOT,text=True,capture_output=True,timeout=300,env={**os.environ,'BEND_NO_TELEMETRY':'1'})
        if r.returncode:
            raise RuntimeError((r.stdout+r.stderr).strip())
        if check_only and 'ALL PROOFS CHECK' not in r.stdout:
            raise RuntimeError('missing proof success marker')
        return r.stdout.strip()
    finally:
        path.unlink()


def expression(case,plan):
    return adapter.entries(case,plan)


def record_expr(e):
    return f'S.wire(C.checks({e})) ++ "," ++ Nat.show(S.expense(C.jobs(), {e})) ++ "," ++ Nat.show(S.work(C.jobs(), {e})) ++ "," ++ Nat.show(S.fees(C.jobs()))'


def parse_wire(wire):
    bits,cost,work,fees=wire.split(',')
    if len(bits)!=7 or any(c not in '01' for c in bits):
        raise RuntimeError('invalid report from Bend')
    return dict(flags=[c=='1' for c in bits],cost_cents=int(cost),work_slots=int(work),fees_cents=int(fees))


def verify(path, save_report=False):
    import oracle
    case=check_binding()
    raw=Path(path).read_bytes()
    plan=adapter.validate.load(raw)
    e=expression(case,plan)
    source=prelude()+f'\ndef submitted() -> List<&2, S.Placement>:\n  {e}\n\ndef main() -> String:\n  '+record_expr('submitted()')+'\n'
    observed=parse_wire(json.loads(execute(source)))
    if observed != oracle.assess(case,plan):
        raise RuntimeError('Bend report differs from independent arithmetic interpretation')
    flags=observed.pop('flags')
    feasible=all(flags)
    if feasible and observed['cost_cents'] < BOUND:
        raise RuntimeError('feasible report contradicts the proved lower bound')
    optimal=feasible and observed['cost_cents']==BOUND
    certificate=None
    if optimal:
        certificate=prelude()+f'\ndef submitted() -> List<&2, S.Placement>:\n  {e}\n'
        certificate+='\nlaw submitted_is_admitted:\n  {S.all(C.checks(submitted())) == True{} : Bool}\ndef submitted_is_admitted(): {==}\n'
        certificate+=f'\nlaw submitted_attains_global_lower_bound:\n  {{Nat.is_eq(S.expense(C.jobs(), submitted()), {BOUND}n) == True{{}} : Bool}}\ndef submitted_attains_global_lower_bound(): {{==}}\n'
        execute(certificate,check_only=True)
    result=dict(case_id=case['case_id'],rule_set_version=case['rule_set_version'],verdict='PASS_SELECTED' if feasible else 'FAIL',
                optimality='VERIFIED_OPTIMAL' if optimal else ('SUBOPTIMAL' if feasible else 'INFEASIBLE'),checks=dict(zip(LABELS,flags)),
                **observed,lower_bound_cents=BOUND,
                margin_cents=observed['fees_cents']-observed['cost_cents'] if feasible else None,
                failed_constraints=[label for label,flag in zip(LABELS,flags) if not flag],
                witnesses=oracle.witnesses(case,plan),
                scope='Bend built-in --check-only; generic universal resource lower-bound proof plus fixed-data certificate and submitted-candidate checks. No kernel-verification claim.',
                assumptions='Synthetic business data; fixed-record truth, faithful legal translation, other qualification and equal mode quality are external. No payment/filing authority.',
                input_sha256=digest(raw),case_sha256=digest((HERE/'case.json').read_bytes()),
                implementation_sha256={str(p.relative_to(ROOT)):digest(p.read_bytes()) for p in [ROOT/'main.bend',ROOT/'scheduling/main.bend',ROOT/'scheduling/LAWS.bend',ROOT/'scheduling/arithmetic.bend',ROOT/'scheduling/adapter.py',HERE/'verify.py',HERE/'oracle.py',HERE/'LAWS.bend',HERE/'case.bend']})
    if save_report:
        (HERE/'results/verification.json').write_text(json.dumps(result,indent=2)+'\n')
        if certificate:
            (HERE/'results/candidate_certificate.bend').write_text(certificate)
    return result


def tests():
    import copy
    import oracle
    case=check_binding()
    answer=adapter.load(HERE/'results/planted.json')
    fixtures={'original':answer}
    # Source-labelled mutations: timing, setup occupancy, mode duration, dependency and budget effects.
    for name,team,pos,key,value in [
        ('S1_overlap','T1',1,'start_slot',0),
        ('D1_late','T1',0,'start_slot',case['horizon_slots']),
        ('W1_standard_everywhere','T1',0,'mode','STANDARD'),
        ('feasible_suboptimal','T1',0,'mode','EXPEDITED')]:
        plan=copy.deepcopy(answer)
        plan['teams'][team][pos][key]=value
        if name=='W1_standard_everywhere':
            for q in plan['teams'].values():
                for item in q: item['mode']='STANDARD'
        fixtures[name]=plan
    swapped={'teams':{'T1':answer['teams']['T2'],'T2':answer['teams']['T1']}}
    fixtures['S1_team_symmetry']=swapped
    # One-slot earlier starts isolate boundaries at many releases/dependencies/setup transitions.
    for t,q in answer['teams'].items():
        for i,item in enumerate(q):
            if item['start_slot']:
                plan=copy.deepcopy(answer)
                plan['teams'][t][i]['start_slot']-=1
                fixtures[f'R1_T1_P1_earlier_{item["job_id"]}']=plan
    expected={name:oracle.assess(case,p) for name,p in fixtures.items()}
    assert all(expected['original']['flags']) and all(expected['feasible_suboptimal']['flags'])
    assert expected['feasible_suboptimal']['cost_cents']>BOUND
    lines=[]
    for i,plan in enumerate(fixtures.values()):
        lines.append(f'def fixture_{i}() -> List<&2, S.Placement>:\n  '+expression(case,plan)+'\n')
    main=' ++ ";" ++ '.join('('+record_expr(f'fixture_{i}()')+')' for i in range(len(fixtures)))
    source=prelude(False)+'\n'+'\n'.join(lines)+'\ndef main() -> String:\n  '+main+'\n'
    actual=[parse_wire(s) for s in json.loads(execute(source)).split(';')]
    assert actual==list(expected.values()),'native reports differ from independent expected reports'
    for name,mutate in [('missing',lambda p:p['teams']['T1'].pop()),('duplicate',lambda p:p['teams']['T1'].append(p['teams']['T1'][0])),('policy_edit',lambda p:p.update(budget_cents=999999))]:
        plan=copy.deepcopy(answer);mutate(plan)
        try: expression(case,plan)
        except ValueError: pass
        else: raise AssertionError(name+' was not rejected')
    outcome=dict(case_id=case['case_id'],fixture_count=len(fixtures),full_report_matches=len(fixtures),schema_rejections=3,
                 fixtures={name:dict(expected=want,observed=got) for (name,want),got in zip(expected.items(),actual)},
                 label_provenance='Separate oracle.py arithmetic, plus source-labelled mutations. No Bend output used as an expected label.')
    (HERE/'results/test_results.json').write_text(json.dumps(outcome,indent=2)+'\n')
    print(f'PASS large_close: {len(fixtures)} full-report oracle matches; malformed/override inputs rejected')


def summary(result, candidate):
    status = ('VALID AND OPTIMAL' if result['optimality']=='VERIFIED_OPTIMAL' else
              'VALID SCHEDULE, SUBOPTIMAL' if result['verdict']=='PASS_SELECTED' else 'INVALID SCHEDULE')
    print(f"{status} — {result['case_id']} ({result['verdict']})")
    print(f'Candidate: {candidate}')
    print('Validates: selected pension intake checks; complete job assignment; team sequencing, setup, releases and deadlines; dependencies; labor quota; budget and funding.')
    print(f"Cost: ${result['cost_cents']/100:.2f}; optimal cost: ${result['lower_bound_cents']/100:.2f}.")
    if result['margin_cents'] is not None:
        print(f"Contribution margin: ${result['margin_cents']/100:.2f}.")
    for witness in result['witnesses']:
        print('Violation: '+json.dumps(witness))
    print('Scope: fixed synthetic model; Bend built-in checker, not kernel verification or all-law compliance.')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('candidate',nargs='?',type=Path,default=HERE/'results/answer.json')
    parser.add_argument('--save-report',action='store_true')
    parser.add_argument('--test',action='store_true')
    parser.add_argument('--json',action='store_true',help='print full audit JSON, including hashes')
    args=parser.parse_args()
    try:
        if args.test: tests()
        else:
            result=verify(args.candidate,args.save_report)
            if args.json: print(json.dumps(result,indent=2))
            else: summary(result,args.candidate)
            sys.exit(0 if result['optimality']=='VERIFIED_OPTIMAL' else 1)
    except (ValueError,KeyError,TypeError,OSError,RuntimeError,AssertionError,subprocess.TimeoutExpired) as exc:
        if args.json:
            print(json.dumps(dict(verdict='NEEDS_REVIEW',optimality='NOT_VERIFIED',reason=str(exc)),indent=2))
        else:
            print(f'NEEDS_REVIEW — validation not completed: {exc}')
        sys.exit(2)
