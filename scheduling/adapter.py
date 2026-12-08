"""JSON-to-Bend boundary for LARGE_CLOSE_V1. No scheduling decisions here."""
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
import validate


def load(path):
    return validate.load(Path(path).read_bytes())


def nat(x):
    if type(x) is not int or not 0 <= x <= 1000000:
        raise ValueError('unsupported nonnegative integer')
    return f'{x}n'


def job_source(j):
    p = j['common_proposal']
    _, issues = validate.encode(p)
    if issues or p['profile_id'] != validate.PROFILE:
        raise ValueError('unknown or unsupported common pension facts')
    values = []
    for k,t in validate.FIELDS.items():
        v = p['facts'][k]
        values.append('Some{' + (('True{}' if v else 'False{}') if t=='Bool' else nat(v)) + '}')
    fields = [nat(j[k]) for k in ('family','release_slot','deadline_slot','standard_duration_slots','expedited_duration_slots','standard_cost_cents','expedited_cost_cents','fee_cents')]
    fields += ['Legal.Facts{' + ', '.join(values) + '}', 'Legal.Candidate{Some{' + nat(p['proposal']['new_monthly_award_cents']) + '}}']
    return 'S.Job{' + ', '.join(fields) + '}'


def entries(case, plan):
    if not isinstance(plan,dict) or set(plan) != {'teams'} or not isinstance(plan['teams'],dict) or set(plan['teams']) != set(case['team_ids']):
        raise ValueError('expected only teams T1 and T2')
    ids = {j['job_id']:i for i,j in enumerate(case['jobs'])}
    found = {}
    for team in case['team_ids']:
        queue = plan['teams'][team]
        if not isinstance(queue,list):
            raise ValueError('team queue must be a list')
        previous = None
        for item in queue:
            if not isinstance(item,dict) or set(item) != {'job_id','mode','start_slot'}:
                raise ValueError('each job needs exactly job_id, mode, start_slot')
            job_id = item['job_id']
            if type(job_id) is not str or job_id not in ids or job_id in found:
                raise ValueError('unknown or duplicate job ID')
            if item['mode'] not in ('STANDARD','EXPEDITED'):
                raise ValueError('unsupported processing mode')
            nat(item['start_slot'])
            if item['start_slot'] > 10000:
                raise ValueError('unsupported start slot')
            found[job_id] = (team, item['start_slot'], item['mode'], previous)
            previous = ids[job_id]
    if set(found) != set(ids):
        raise ValueError('missing job; all 20 jobs required exactly once')
    out = []
    for j in case['jobs']:
        team,start,mode,prev = found[j['job_id']]
        out.append('S.Placement{' + ', '.join(['True{}' if team=='T2' else 'False{}', nat(start), 'True{}' if mode=='EXPEDITED' else 'False{}', 'None{}' if prev is None else 'Some{' + nat(prev) + '}']) + '}')
    return '[' + ', '.join(out) + ']'


def binding(case, answer):
    prelude = 'import Base\nimport ../../../scheduling/main.bend as S\nimport ../../../main.bend as Legal\n'
    body = '\ndef jobs() -> List<&2, S.Job>:\n  [' + ',\n   '.join(job_source(j) for j in case['jobs']) + ']\n'
    matrix = '[' + ', '.join('[' + ', '.join(nat(x) for x in row) + ']' for row in case['setup_matrix_slots']) + ']'
    index = {j['job_id']:i for i,j in enumerate(case['jobs'])}
    edges = '[' + ', '.join('S.Edge{' + nat(index[e['before']]) + ', ' + nat(index[e['after']]) + '}' for e in case['dependencies']) + ']'
    for name,kind,value in [('matrix','List<&2, List<&2, Nat>>',matrix),('edges','List<&2, S.Edge>',edges),('horizon','Nat',nat(case['horizon_slots'])),('quota','Nat',nat(case['work_quota_slots'])),('budget','Nat',nat(case['budget_cents'])),('answer','List<&2, S.Placement>',entries(case,answer))]:
        body += f'\ndef {name}() -> {kind}:\n  {value}\n'
    body += '\ndef checks(entries: List<&2, S.Placement>) -> List<&2, Bool>:\n  S.checks(jobs(), matrix(), edges(), entries, horizon(), quota(), budget())\n'
    return prelude+body
