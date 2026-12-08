import Base
import ../main.bend as Legal
import ./arithmetic.bend as N

# LARGE_CLOSE_V1 / L1, S1, R1, D1, P1, T1, W1, B1 (task.md).
# Business constraints only. Legal/profile meanings are unchanged.
type Job is Data:
  Job{family: Nat, release: Nat, deadline: Nat, standard_time: Nat, fast_time: Nat, standard_cost: Nat, fast_cost: Nat, fee: Nat, facts: Legal.ModelFacts, award: Legal.Candidate}

# Positional list: entry i belongs to immutable job i, never a candidate job ID.
type Placement is Data:
  Placement{team: Bool, start: Nat, fast: Bool, previous: Maybe<&2, Nat>}

type Edge is Data:
  Edge{before: Nat, after: Nat}

def fast(xs: List<&2, Placement>) -> Bool:
  match xs:
    case Nil{}: False{}
    case Placement{_, _, f, _} <> _: f

def tail(xs: List<&2, Placement>) -> List<&2, Placement>:
  match xs:
    case Nil{}: Nil{}
    case _ <> rest: rest

def time(job: Job, f: Bool) -> Nat:
  Job{_, _, _, s, e, _, _, _, _, _} = job
  Bool.pick(Nat, f, e, s)

def cost(job: Job, f: Bool) -> Nat:
  Job{_, _, _, _, _, s, e, _, _, _} = job
  Bool.pick(Nat, f, e, s)

def work(jobs: List<&2, Job>, +entries: List<&2, Placement>) -> Nat:
  match jobs:
    case Nil{}: 0n
    case job <> rest: Nat.add(time(job, fast(entries)), work(rest, tail(entries)))

def expense(jobs: List<&2, Job>, +entries: List<&2, Placement>) -> Nat:
  match jobs:
    case Nil{}: 0n
    case job <> rest: Nat.add(cost(job, fast(entries)), expense(rest, tail(entries)))

def fees(jobs: List<&2, Job>) -> Nat:
  match jobs:
    case Nil{}: 0n
    case Job{_, _, _, _, _, _, _, fee, _, _} <> rest: Nat.add(fee, fees(rest))

def common(jobs: List<&2, Job>) -> Bool:
  match jobs:
    case Nil{}: True{}
    case Job{_, _, _, _, _, _, _, _, facts, award} <> rest:
      Bool.and(Legal.accepted(Legal.validate(True{}, facts, award)), common(rest))

def job_at(jobs: List<&2, Job>, i: Nat) -> Job:
  match jobs i:
    case Nil{} _: Job{0n, 0n, 0n, 0n, 0n, 0n, 0n, 0n, Legal.Facts{None{}, None{}, None{}, None{}, None{}, None{}, None{}}, Legal.Candidate{None{}}}
    case j <> _ 0n: j
    case _ <> rest 1n+p: job_at(rest, p)

def entry_at(entries: List<&2, Placement>, i: Nat) -> Placement:
  match entries i:
    case Nil{} _: Placement{False{}, 0n, False{}, None{}}
    case x <> _ 0n: x
    case _ <> rest 1n+p: entry_at(rest, p)

def family(job: Job) -> Nat:
  Job{f, _, _, _, _, _, _, _, _, _} = job
  f

# T1: first setup one slot; subsequent setup from immutable family matrix.
def number_at(xs: List<&2, Nat>, i: Nat) -> Nat:
  match xs i:
    case Nil{} _: 0n
    case x <> _ 0n: x
    case _ <> rest 1n+p: number_at(rest, p)

def setup_row(rows: List<&2, List<&2, Nat>>, i: Nat, j: Nat) -> Nat:
  match rows i:
    case Nil{} _: 0n
    case row <> _ 0n: number_at(row, j)
    case _ <> rest 1n+p: setup_row(rest, p, j)

def setup(previous: Maybe<&2, Nat>, +jobs: List<&2, Job>, matrix: List<&2, List<&2, Nat>>, i: Nat) -> Nat:
  match previous:
    case None{}: 1n
    case Some{p}: setup_row(matrix, family(job_at(jobs, p)), family(job_at(jobs, i)))

def finish_entry(entry: Placement, +jobs: List<&2, Job>, matrix: List<&2, List<&2, Nat>>, +i: Nat) -> Nat:
  Placement{_, start, f, prev} = entry
  Nat.add(start, Nat.add(setup(prev, jobs, matrix, i), time(job_at(jobs, i), f)))

def finish(+jobs: List<&2, Job>, matrix: List<&2, List<&2, Nat>>, entries: List<&2, Placement>, +i: Nat) -> Nat:
  finish_entry(entry_at(entries, i), jobs, matrix, i)

def previous(entry: Placement) -> Maybe<&2, Nat>:
  Placement{_, _, _, p} = entry
  p

def release(job: Job) -> Nat:
  Job{_, r, _, _, _, _, _, _, _, _} = job
  r

def deadline(job: Job) -> Nat:
  Job{_, _, d, _, _, _, _, _, _, _} = job
  d

def start(entry: Placement) -> Nat:
  Placement{_, s, _, _} = entry
  s

def same_team(a: Placement, b: Placement) -> Bool:
  Placement{a, _, _, _} = a
  Placement{b, _, _, _} = b
  Bool.not(Bool.xor(a, b))

# T1/S1: previous must be the immediate preceding job on the same team.
# No job may occur between it and this job. Strictly positive duration makes cycles impossible.
def between_ok(+prev: Maybe<&2, Nat>, +jobs: List<&2, Job>, +matrix: List<&2, List<&2, Nat>>, +entries: List<&2, Placement>, +i: Nat, +k: Nat) -> Bool:
  match prev:
    case None{}: Nat.is_le(finish(jobs, matrix, entries, i), start(entry_at(entries, k)))
    case Some{p}:
      Bool.or(Nat.is_eq(p, k), Bool.or(Nat.is_le(finish(jobs, matrix, entries, k), start(entry_at(entries, p))), Nat.is_le(finish(jobs, matrix, entries, i), start(entry_at(entries, k)))))

def pairs(+ids: List<&2, Nat>, +jobs: List<&2, Job>, +matrix: List<&2, List<&2, Nat>>, +entries: List<&2, Placement>, +i: Nat) -> Bool:
  match ids:
    case Nil{}: True{}
    case k <> rest:
      prev = previous(entry_at(entries, i))
      Bool.and(Bool.or(Nat.is_eq(i, k), Bool.or(Bool.not(same_team(entry_at(entries, i), entry_at(entries, k))), between_ok(prev, jobs, matrix, entries, i, k))), pairs(rest, jobs, matrix, entries, i))

def previous_ok(+prev: Maybe<&2, Nat>, +jobs: List<&2, Job>, +matrix: List<&2, List<&2, Nat>>, +entries: List<&2, Placement>, +i: Nat) -> Bool:
  match prev:
    case None{}: True{}
    case Some{p}:
      Bool.and(Nat.is_lt(p, List.length(&2, Job, jobs)), Bool.and(Nat.is_ne(p, i), Bool.and(same_team(entry_at(entries, i), entry_at(entries, p)), Nat.is_le(finish(jobs, matrix, entries, p), start(entry_at(entries, i))))))

def timeline(+ids: List<&2, Nat>, +jobs: List<&2, Job>, +matrix: List<&2, List<&2, Nat>>, +entries: List<&2, Placement>, +horizon: Nat) -> Bool:
  match ids:
    case Nil{}: True{}
    case i <> rest:
      r = release(job_at(jobs, i))
      due = deadline(job_at(jobs, i))
      s = start(entry_at(entries, i))
      prev = previous(entry_at(entries, i))
      Bool.and(Nat.is_le(r, s), Bool.and(Nat.is_le(finish(jobs, matrix, entries, i), Nat.min(due, horizon)), Bool.and(previous_ok(prev, jobs, matrix, entries, i), Bool.and(pairs(List.range(List.length(&2, Job, jobs)), jobs, matrix, entries, i), timeline(rest, jobs, matrix, entries, horizon)))))

def dependencies(edges: List<&2, Edge>, +jobs: List<&2, Job>, +matrix: List<&2, List<&2, Nat>>, +entries: List<&2, Placement>) -> Bool:
  match edges:
    case Nil{}: True{}
    case Edge{a, b} <> rest:
      Bool.and(Nat.is_le(finish(jobs, matrix, entries, a), start(entry_at(entries, b))), dependencies(rest, jobs, matrix, entries))

# B1/F1 money, W1 processing-labor quota, L1 selected intake.
def checks(+jobs: List<&2, Job>, +matrix: List<&2, List<&2, Nat>>, +edges: List<&2, Edge>, +entries: List<&2, Placement>, +horizon: Nat, +quota: Nat, +budget: Nat) -> List<&2, Bool>:
  [Nat.is_le(work(jobs, entries), quota), common(jobs), Nat.is_eq(List.length(&2, Job, jobs), List.length(&2, Placement, entries)), timeline(List.range(List.length(&2, Job, jobs)), jobs, matrix, entries, horizon), dependencies(edges, jobs, matrix, entries), Nat.is_le(expense(jobs, entries), budget), Nat.is_le(expense(jobs, entries), fees(jobs))]

def all(xs: List<&2, Bool>) -> Bool:
  match xs:
    case Nil{}: True{}
    case x <> rest: Bool.and(x, all(rest))

def bool_tail(xs: List<&2, Bool>) -> List<&2, Bool>:
  match xs:
    case Nil{}: Nil{}
    case _ <> rest: rest

def wire(xs: List<&2, Bool>) -> String:
  match xs:
    case Nil{}: ""
    case x <> rest: Bool.pick(String, x, "1", "0") ++ wire(rest)

# Per-job adjusted-cost lower bound, independent of candidate/schedule.
def credit(+job: Job, +rate: Nat) -> Nat:
  Nat.min(Nat.add(cost(job, False{}), Nat.mul(time(job, False{}), rate)), Nat.add(cost(job, True{}), Nat.mul(time(job, True{}), rate)))

def credits(jobs: List<&2, Job>, +rate: Nat) -> Nat:
  match jobs:
    case Nil{}: 0n
    case job <> rest: Nat.add(credit(job, rate), credits(rest, rate))
