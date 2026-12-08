"""Deterministic synthetic authoring, with an explicit planted feasible schedule.

Not held-out data or empirical difficulty evidence. Never uses validator output.
Run only when deliberately authoring a new case/version.
"""
import copy
import json
from pathlib import Path
import random

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def build():
    rng = random.Random(20261208)
    originals = json.loads((ROOT / 'catalogue/optimization/month_close/case.json').read_text())['jobs']
    ids = list(range(20))
    rng.shuffle(ids)
    chosen = set(rng.sample(ids, 11))
    matrix = [[1 if b == (a + 1) % 4 else 2 + (a * 3 + b) % 3 for b in range(4)] for a in range(4)]
    jobs = []
    for i in range(20):
        std, quick = rng.randint(5, 8), rng.randint(2, 4)
        base = rng.randrange(400, 901, 5)
        premium = 100 * (std - quick) + (-rng.randint(5, 35) if i in chosen else rng.randint(5, 35))
        jobs.append(dict(job_id=f'J{i+1:02}', family=0, release_slot=0, deadline_slot=0,
                         standard_duration_slots=std, expedited_duration_slots=quick,
                         standard_cost_cents=base, expedited_cost_cents=base+premium,
                         fee_cents=2000, common_proposal=copy.deepcopy(originals[i % 3]['common_proposal'])))
    teams, finishes, starts = {}, {}, {}
    for t in range(2):
        now = 0
        team = []
        for pos, i in enumerate(ids[t*10:t*10+10]):
            job = jobs[i]
            job['family'] = (pos + 2*t) % 4
            start = now
            now += 1 + job['expedited_duration_slots' if i in chosen else 'standard_duration_slots']
            job['release_slot'] = max(0, start-rng.randint(0, 4))
            job['deadline_slot'] = now + rng.randint(0, 3)
            starts[i], finishes[i] = start, now
            team.append(dict(job_id=job['job_id'], mode='EXPEDITED' if i in chosen else 'STANDARD', start_slot=start))
        teams[f'T{t+1}'] = team
    eligible = [(a,b) for a in ids for b in ids if a != b and finishes[a] <= starts[b]]
    rng.shuffle(eligible)
    edges = [dict(before=jobs[a]['job_id'], after=jobs[b]['job_id']) for a,b in eligible[:28]]
    quota = sum(j['expedited_duration_slots' if i in chosen else 'standard_duration_slots'] for i,j in enumerate(jobs))
    cost = sum(j['expedited_cost_cents' if i in chosen else 'standard_cost_cents'] for i,j in enumerate(jobs))
    horizon = max(finishes.values()) + 2
    case = dict(case_id='OPS_LARGE_CLOSE_V1', rule_set_version='LARGE_CLOSE_POLICY_V1',
                synthetic=True, calendar=dict(timezone='UTC', window_start='2026-12-01T08:00:00Z', slot_minutes=15),
                team_ids=['T1','T2'], horizon_slots=horizon, work_quota_slots=quota,
                budget_cents=cost+1000, first_setup_slots=1, setup_matrix_slots=matrix,
                jobs=jobs, dependencies=edges)
    return case, dict(teams=teams)


if __name__ == '__main__':
    case, planted = build()
    for path, obj in [(HERE/'case.json', case), (HERE/'results/planted.json', planted)]:
        raw = json.dumps(obj, indent=2)+'\n'
        if path.exists() and path.read_text() != raw:
            raise SystemExit('Changed authoring bytes: create a new case version instead.')
        path.write_text(raw)
    print('Authored OPS_LARGE_CLOSE_V1; planted economics are synthetic.')
