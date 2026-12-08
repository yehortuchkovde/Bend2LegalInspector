"""Independent arithmetic interpretation of task.md; never imports Bend/adapter."""


def assess(case, plan):
    jobs = {j['job_id']:j for j in case['jobs']}
    complete = sorted(x['job_id'] for q in plan['teams'].values() for x in q) == sorted(jobs)
    starts, finishes = {}, {}
    timeline = True
    work = cost = 0
    for queue in plan['teams'].values():
        clock, family = 0, None
        for item in queue:
            j = jobs[item['job_id']]
            quick = item['mode']=='EXPEDITED'
            setup = 1 if family is None else case['setup_matrix_slots'][family][j['family']]
            duration = j['expedited_duration_slots' if quick else 'standard_duration_slots']
            end = item['start_slot']+setup+duration
            timeline &= item['start_slot'] >= max(clock,j['release_slot']) and end <= min(j['deadline_slot'],case['horizon_slots'])
            starts[j['job_id']],finishes[j['job_id']] = item['start_slot'],end
            clock,family = end,j['family']
            work += duration
            cost += j['expedited_cost_cents' if quick else 'standard_cost_cents']
    dependencies = all(finishes[e['before']] <= starts[e['after']] for e in case['dependencies'])
    common = True
    for j in jobs.values():
        p = j['common_proposal']; f = p['facts']
        common &= f['prior_award_cents']+p['proposal']['new_monthly_award_cents'] <= f['monthly_pension_cents']
        common &= f['appeal_window_expired'] or (f['participant_written_waiver_received'] and f['recipient_written_waiver_received'])
        common &= f['election_paperwork_complete_and_received'] and not f['active_appeal']
    fees = sum(j['fee_cents'] for j in jobs.values())
    flags = [work<=case['work_quota_slots'], bool(common), complete, bool(timeline), dependencies, cost<=case['budget_cents'], cost<=fees]
    return dict(flags=flags, cost_cents=cost, work_slots=work, fees_cents=fees)


def witnesses(case, plan):
    """Concrete business-constraint witnesses; never legal-qualification labels."""
    jobs={j['job_id']:j for j in case['jobs']}
    out=[]; starts={}; finishes={}
    totals=assess(case,plan)
    for key,actual,limit in [('W1',totals['work_slots'],case['work_quota_slots']),('B1',totals['cost_cents'],case['budget_cents']),('F1',totals['cost_cents'],totals['fees_cents'])]:
        if actual>limit:
            out.append(dict(source=f'task.md / {key}',actual=actual,maximum=limit))
    for team,queue in plan['teams'].items():
        previous_end=0; family=None
        for item in queue:
            j=jobs[item['job_id']]; begin=item['start_slot']
            setup=1 if family is None else case['setup_matrix_slots'][family][j['family']]
            end=begin+setup+j['expedited_duration_slots' if item['mode']=='EXPEDITED' else 'standard_duration_slots']
            starts[j['job_id']],finishes[j['job_id']]=begin,end
            if begin<j['release_slot']:
                out.append(dict(source='task.md / R1',job=j['job_id'],start=begin,release=j['release_slot']))
            if begin<previous_end:
                out.append(dict(source='task.md / S1/T1',job=j['job_id'],team=team,start=begin,previous_finish=previous_end))
            if end>min(j['deadline_slot'],case['horizon_slots']):
                out.append(dict(source='task.md / D1',job=j['job_id'],finish=end,latest=min(j['deadline_slot'],case['horizon_slots'])))
            previous_end,family=end,j['family']
    for e in case['dependencies']:
        if finishes[e['before']]>starts[e['after']]:
            out.append(dict(source='task.md / P1',**e,predecessor_finish=finishes[e['before']],successor_start=starts[e['after']]))
    return out
