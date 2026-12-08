import Base
import ../../../scheduling/main.bend as S
import ../../../scheduling/arithmetic.bend as N
import ../../../scheduling/LAWS.bend as Proof
import ./case.bend as C

# Source: task.md / W1 and objective. No new legal assertions.
law fixed_reference_dual_credit:
  {N.le(Nat.add(15815n, Nat.mul(C.quota(), 100n)), S.credits(C.jobs(), 100n)) == True{} : Bool}
def fixed_reference_dual_credit():
  N.from_native(Nat.add(15815n, Nat.mul(C.quota(), 100n)), S.credits(C.jobs(), 100n), {==})

law every_resource_feasible_candidate_costs_at_least_bound:
  for +entries: List<&2, S.Placement>
  for work: {N.le(S.work(C.jobs(), entries), C.quota()) == True{} : Bool}
  {N.le(15815n, S.expense(C.jobs(), entries)) == True{} : Bool}
def every_resource_feasible_candidate_costs_at_least_bound(entries, work):
  Proof.resource_lower_bound(C.jobs(), entries, 100n, C.quota(), 15815n, fixed_reference_dual_credit(), work)

# The resource theorem above is stronger than a feasible-schedule-only bound:
# it quantifies over every list of mode choices satisfying W1. The generic
# Proof.admission_requires_resource_limit links admission to W1 without
# expanding the 20-job timeline symbolically (Bend 2.0.40 stack limitation).

law our_answer_is_admitted:
  {S.all(C.checks(C.answer())) == True{} : Bool}
def our_answer_is_admitted(): {==}

law our_answer_attains_lower_bound:
  {Nat.is_eq(S.expense(C.jobs(), C.answer()), 15815n) == True{} : Bool}
def our_answer_attains_lower_bound(): {==}
