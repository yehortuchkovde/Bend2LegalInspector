"""Conventional Python relaxation plus exact schedule backtracking; no Bend imports."""
import json
from pathlib import Path
import time

HERE = Path(__file__).resolve().parent


def solve(case):
    start_clock = time.monotonic()
    jobs = case['jobs']
    index = {j['job_id']: i for i,j in enumerate(jobs)}
    predecessors = [set() for _ in jobs]
    for e in case['dependencies']:
        predecessors[index[e['after']]].add(index[e['before']])
    # Lagrangian resource relaxation. A feasible schedule attaining it is optimal.
    rate = 100
    modes = []
    credit = 0
    for j in jobs:
        s = j['standard_cost_cents'] + rate*j['standard_duration_slots']
        e = j['expedited_cost_cents'] + rate*j['expedited_duration_slots']
        modes.append('EXPEDITED' if e < s else 'STANDARD')
        credit += min(s,e)
    lower_bound = credit-rate*case['work_quota_slots']
    nodes = 0
    def dfs(done, teams, clocks, families, finishes):
        nonlocal nodes
        nodes += 1
        if len(done) == len(jobs):
            return teams
        choices = []
        for i,j in enumerate(jobs):
            if i in done or not predecessors[i] <= done:
                continue
            ready = max([j['release_slot']] + [finishes[p] for p in predecessors[i]])
            for t in range(2):
                if t == 1 and not teams[0] and not teams[1]:
                    continue  # identical team symmetry only
                setup = 1 if families[t] is None else case['setup_matrix_slots'][families[t]][j['family']]
                begin = max(ready, clocks[t])
                end = begin+setup+j['expedited_duration_slots' if modes[i]=='EXPEDITED' else 'standard_duration_slots']
                if end <= min(j['deadline_slot'],case['horizon_slots']):
                    choices.append((j['deadline_slot'], end, setup, i, t, begin))
        for _,end,_,i,t,begin in sorted(choices):
            nt = [list(x) for x in teams]
            nt[t].append(dict(job_id=jobs[i]['job_id'], mode=modes[i], start_slot=begin))
            nc,nf,fin = list(clocks),list(families),dict(finishes)
            nc[t],nf[t],fin[i] = end,jobs[i]['family'],end
            new_done = done | {i}
            # Safe optimistic earliest-finish test, ignoring future setup and contention.
            impossible = any(k not in new_done and min(nc)+1+jobs[k]['expedited_duration_slots' if modes[k]=='EXPEDITED' else 'standard_duration_slots'] > min(jobs[k]['deadline_slot'],case['horizon_slots']) for k in range(len(jobs)))
            if not impossible:
                result = dfs(new_done, nt, nc, nf, fin)
                if result is not None:
                    return result
        return None
    result = dfs(set(), [[],[]], [0,0], [None,None], {})
    if result is None:
        raise RuntimeError('Relaxation modes did not yield a schedule; no optimality claim.')
    plan = {'teams':dict(zip(case['team_ids'],result))}
    cost = sum(j['expedited_cost_cents' if m=='EXPEDITED' else 'standard_cost_cents'] for j,m in zip(jobs,modes))
    work = sum(j['expedited_duration_slots' if m=='EXPEDITED' else 'standard_duration_slots'] for j,m in zip(jobs,modes))
    assert work <= case['work_quota_slots'] and cost == lower_bound
    return plan, dict(algorithm='Lagrangian bound plus backtracking; no formal model consulted', rate_cents_per_slot=rate, lower_bound_cents=lower_bound, cost_cents=cost, work_slots=work, nodes=nodes, seconds=time.monotonic()-start_clock)


if __name__ == '__main__':
    plan,trace = solve(json.loads((HERE/'case.json').read_text()))
    (HERE/'results/answer.json').write_text(json.dumps(plan,indent=2)+'\n')
    (HERE/'results/solver_trace.json').write_text(json.dumps(trace,indent=2)+'\n')
    print(json.dumps(trace,indent=2))
