import Base
import ./main.bend as S
import ./arithmetic.bend as N

law admission_requires_resource_limit:
  for +jobs: List<&2, S.Job>
  for +matrix: List<&2, List<&2, Nat>>
  for +edges: List<&2, S.Edge>
  for +entries: List<&2, S.Placement>
  for +horizon: Nat
  for +quota: Nat
  for +budget: Nat
  for admitted: {S.all(S.checks(jobs, matrix, edges, entries, horizon, quota, budget)) == True{} : Bool}
  {N.le(S.work(jobs, entries), quota) == True{} : Bool}
def admission_requires_resource_limit(jobs, matrix, edges, entries, horizon, quota, budget, admitted):
  N.from_native(S.work(jobs, entries), quota, N.left(Nat.is_le(S.work(jobs, entries), quota), S.all(S.bool_tail(S.checks(jobs, matrix, edges, entries, horizon, quota, budget))), admitted))

# LARGE_CLOSE_POLICY_V1 / W1: local dual bounds and universal sum theorem.
def min_left(a: Nat, b: Nat) -> {N.le(Nat.min(a, b), a) == True{} : Bool}:
  match a b:
    case 0n _: {==}
    case 1n+a 0n: {==}
    case 1n+a 1n+b: min_left(a, b)

def min_right(a: Nat, b: Nat) -> {N.le(Nat.min(a, b), b) == True{} : Bool}:
  match a b:
    case 0n _: {==}
    case 1n+a 0n: {==}
    case 1n+a 1n+b: min_right(a, b)

def local_bound(+job: S.Job, +rate: Nat, mode: Bool) -> {N.le(S.credit(job, rate), Nat.add(S.cost(job, mode), Nat.mul(S.time(job, mode), rate))) == True{} : Bool}:
  match mode:
    case False{}: min_left(Nat.add(S.cost(job, False{}), Nat.mul(S.time(job, False{}), rate)), Nat.add(S.cost(job, True{}), Nat.mul(S.time(job, True{}), rate)))
    case True{}: min_right(Nat.add(S.cost(job, False{}), Nat.mul(S.time(job, False{}), rate)), Nat.add(S.cost(job, True{}), Nat.mul(S.time(job, True{}), rate)))

def sum_identity(+c: Nat, +d: Nat, +cs: Nat, +ds: Nat, +r: Nat) -> {Nat.add(Nat.add(c, Nat.mul(d, r)), Nat.add(cs, Nat.mul(ds, r))) == Nat.add(Nat.add(c, cs), Nat.mul(Nat.add(d, ds), r)) : Nat}:
  Equal.trans(Nat, Nat.add(Nat.add(c, Nat.mul(d, r)), Nat.add(cs, Nat.mul(ds, r))), Nat.add(Nat.add(c, cs), Nat.add(Nat.mul(d, r), Nat.mul(ds, r))), Nat.add(Nat.add(c, cs), Nat.mul(Nat.add(d, ds), r)),
    N.shuffle(c, Nat.mul(d, r), cs, Nat.mul(ds, r)),
    Equal.cong(Nat, Nat, x => Nat.add(Nat.add(c, cs), x), Nat.add(Nat.mul(d, r), Nat.mul(ds, r)), Nat.mul(Nat.add(d, ds), r), Equal.sym(Nat, Nat.mul(Nat.add(d, ds), r), Nat.add(Nat.mul(d, r), Nat.mul(ds, r)), N.distribute(d, ds, r))))

law all_modes_dual_bound:
  for +jobs: List<&2, S.Job>
  for +entries: List<&2, S.Placement>
  for +rate: Nat
  {N.le(S.credits(jobs, rate), Nat.add(S.expense(jobs, entries), Nat.mul(S.work(jobs, entries), rate))) == True{} : Bool}
def all_modes_dual_bound(jobs, entries, rate):
  match jobs:
    case Nil{}: {==}
    case +job <> +rest:
      %sum_identity(S.cost(job, S.fast(entries)), S.time(job, S.fast(entries)), S.expense(rest, S.tail(entries)), S.work(rest, S.tail(entries)), rate) : {N.le(Nat.add(S.credit(job, rate), S.credits(rest, rate)), _) == True{} : Bool}
      N.add_le(S.credit(job, rate), Nat.add(S.cost(job, S.fast(entries)), Nat.mul(S.time(job, S.fast(entries)), rate)), S.credits(rest, rate), Nat.add(S.expense(rest, S.tail(entries)), Nat.mul(S.work(rest, S.tail(entries)), rate)), local_bound(job, rate, S.fast(entries)), all_modes_dual_bound(rest, S.tail(entries), rate))

# Cancelling the resource credit proves a bound on actual cost, never an assumed optimum.
law resource_lower_bound:
  for +jobs: List<&2, S.Job>
  for +entries: List<&2, S.Placement>
  for +rate: Nat
  for +quota: Nat
  for +bound: Nat
  for credit: {N.le(Nat.add(bound, Nat.mul(quota, rate)), S.credits(jobs, rate)) == True{} : Bool}
  for capacity: {N.le(S.work(jobs, entries), quota) == True{} : Bool}
  {N.le(bound, S.expense(jobs, entries)) == True{} : Bool}
def resource_lower_bound(jobs, entries, rate, quota, bound, credit, capacity):
  N.cancel(Nat.mul(quota, rate), bound, S.expense(jobs, entries),
    %N.commute(bound, Nat.mul(quota, rate)) : {N.le(_, Nat.add(Nat.mul(quota, rate), S.expense(jobs, entries))) == True{} : Bool}
    %N.commute(S.expense(jobs, entries), Nat.mul(quota, rate)) : {N.le(Nat.add(bound, Nat.mul(quota, rate)), _) == True{} : Bool}
    N.trans(Nat.add(bound, Nat.mul(quota, rate)), Nat.add(S.expense(jobs, entries), Nat.mul(S.work(jobs, entries), rate)), Nat.add(S.expense(jobs, entries), Nat.mul(quota, rate)),
      N.trans(Nat.add(bound, Nat.mul(quota, rate)), S.credits(jobs, rate), Nat.add(S.expense(jobs, entries), Nat.mul(S.work(jobs, entries), rate)), credit, all_modes_dual_bound(jobs, entries, rate)),
      N.shift(S.expense(jobs, entries), Nat.mul(S.work(jobs, entries), rate), Nat.mul(quota, rate), N.multiply(rate, S.work(jobs, entries), quota, capacity))))
