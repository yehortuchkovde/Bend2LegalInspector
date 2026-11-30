import Base

# DEMO_THREE_CHECKS_2026_11_30_V1 / DEMO_MMC_STYLE_V1.
# Scope, source versions and interpretation: examples/minimal/CUSTOM_RULES.md.
# Nat is unbounded, nonnegative cents. No subtraction or wrapping money arithmetic.
type CheckResult is Data:
  RulePass{}
  RuleFail{}
  RuleUnknown{}

type Verdict is Data:
  PassSelected{}
  Failed{}
  Review{}

type Report is Data:
  Report{r1: CheckResult, r2: CheckResult, r3: CheckResult, verdict: Verdict}

# Reference facts are separate from the proposed new award. None means unknown.
type ModelFacts is Data:
  Facts{pension: Maybe<&2, Nat>, prior: Maybe<&2, Nat>, expired: Maybe<&2, Bool>, participant_waiver: Maybe<&2, Bool>, recipient_waiver: Maybe<&2, Bool>, paperwork: Maybe<&2, Bool>, active_appeal: Maybe<&2, Bool>}

type Candidate is Data:
  Candidate{new_award: Maybe<&2, Nat>}

# R1: 29 USC 1056(d)(3)(D)(iii), PARTIAL, unchanged same-basis assignments.
# https://uscode.house.gov/us/usc/119-118/t29/s1056/
# Independent order predicate: zero <= anything; successor comparison recurses.
def spec_le(a: Nat, b: Nat) -> Bool:
  match a b:
    case 0n b:
      True{}
    case 1n+ap 0n:
      False{}
    case 1n+ap 1n+bp:
      spec_le(ap, bp)

def spec_usc29_1056_d_3_D_iii(pension: Nat, prior: Nat, new_award: Nat) -> Bool:
  spec_le(Nat.add(prior, new_award), pension)

def check_usc29_1056_d_3_D_iii(pension: Nat, prior: Nat, new_award: Nat) -> Bool:
  Nat.is_le(Nat.add(prior, new_award), pension)

# R2: Marsh defined-benefit procedures I.7, printed p.3, PARTIAL.
# https://clients.qdros.com/clients/mmc/db-procedures_1.29.2026.pdf#page=3
# Predicate states alternatives directly; the checker uses Boolean operators.
def spec_mmc_db_I_7(expired: Bool, participant: Bool, recipient: Bool) -> Bool:
  match expired participant recipient:
    case True{} participant recipient:
      True{}
    case False{} True{} True{}:
      True{}
    case False{} True{} False{}:
      False{}
    case False{} False{} recipient:
      False{}

def check_mmc_db_I_7(expired: Bool, participant: Bool, recipient: Bool) -> Bool:
  Bool.or(expired, Bool.and(participant, recipient))

# R3: Marsh II.3, pp.8-9, paperwork note p.9, PARTIAL. Complete AND received
# is a trusted attestation; source says properly completed and submitted.
# https://clients.qdros.com/clients/mmc/db-procedures_1.29.2026.pdf#page=9
def spec_mmc_db_II_3_election(paperwork: Bool) -> Bool:
  match paperwork:
    case True{}:
      True{}
    case False{}:
      False{}

def check_mmc_db_II_3_election(paperwork: Bool) -> Bool:
  paperwork

# Shared R1/R2/R3 result representation; never interprets missing evidence.
def from_bool(b: Bool) -> CheckResult:
  match b:
    case True{}:
      RulePass{}
    case False{}:
      RuleFail{}

def is_pass(result: CheckResult) -> Bool:
  match result:
    case RulePass{}:
      True{}
    case RuleFail{}:
      False{}
    case RuleUnknown{}:
      False{}

def observed_usc29_1056_d_3_D_iii(pension: Maybe<&2, Nat>, prior: Maybe<&2, Nat>, new_award: Maybe<&2, Nat>) -> CheckResult:
  match pension prior new_award:
    case Some{p} Some{q} Some{n}:
      from_bool(check_usc29_1056_d_3_D_iii(p, q, n))
    case _ _ _:
      RuleUnknown{}

def observed_mmc_db_I_7(expired: Maybe<&2, Bool>, participant: Maybe<&2, Bool>, recipient: Maybe<&2, Bool>) -> CheckResult:
  match expired participant recipient:
    case Some{e} Some{p} Some{r}:
      from_bool(check_mmc_db_I_7(e, p, r))
    case _ _ _:
      RuleUnknown{}

def observed_mmc_db_II_3_election(paperwork: Maybe<&2, Bool>) -> CheckResult:
  match paperwork:
    case Some{p}:
      from_bool(check_mmc_db_II_3_election(p))
    case None{}:
      RuleUnknown{}

# Conjunction of the three named predicates, under the declared known-input model.
def spec_selected(pension: Nat, prior: Nat, new_award: Nat, expired: Bool, participant: Bool, recipient: Bool, paperwork: Bool) -> Bool:
  Bool.and(spec_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(spec_mmc_db_I_7(expired, participant, recipient), spec_mmc_db_II_3_election(paperwork)))

# Review takes precedence; known failures remain visible in their individual slots.
def aggregate(r1: CheckResult, r2: CheckResult, r3: CheckResult) -> Verdict:
  match r1 r2 r3:
    case RuleUnknown{} _ _:
      Review{}
    case _ RuleUnknown{} _:
      Review{}
    case _ _ RuleUnknown{}:
      Review{}
    case RulePass{} RulePass{} RulePass{}:
      PassSelected{}
    case _ _ _:
      Failed{}

def verdict_accepts(verdict: Verdict) -> Bool:
  match verdict:
    case PassSelected{}:
      True{}
    case Failed{}:
      False{}
    case Review{}:
      False{}

def accepted(report: Report) -> Bool:
  Report{r1, r2, r3, verdict} = report
  verdict_accepts(verdict)

# Profile and active-appeal status are domain guards, not extra substantive checks.
# I.8 is unsupported; neither an appeal nor an unknown appeal status can pass.
def finish(profile_supported: Bool, appeal: Maybe<&2, Bool>, +r1: CheckResult, +r2: CheckResult, +r3: CheckResult) -> Report:
  match profile_supported appeal:
    case True{} Some{False{}}:
      Report{r1, r2, r3, aggregate(r1, r2, r3)}
    case _ _:
      Report{r1, r2, r3, Review{}}

def validate(profile_supported: Bool, facts: ModelFacts, candidate: Candidate) -> Report:
  Facts{pension, prior, expired, participant, recipient, paperwork, appeal} = facts
  Candidate{new_award} = candidate
  finish(profile_supported, appeal, observed_usc29_1056_d_3_D_iii(pension, prior, new_award), observed_mmc_db_I_7(expired, participant, recipient), observed_mmc_db_II_3_election(paperwork))

# Synthetic baseline; not a legal decision or actual employer record.
def demo_facts() -> ModelFacts:
  Facts{Some{100000n}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}

def main() -> Report:
  validate(True{}, demo_facts(), Candidate{Some{50000n}})

# ACME_SHARED_V1 payment tables
# 29 USC 1056(d)(3)(A), PARTIAL conditional implementation; fixed Acme terms.
# Source: https://uscode.house.gov/us/usc/119-118/t29/s1056/; examples/payments/CUSTOM_RULES.md.
type LifeState is Data:
  Lives111{}
  Lives110{}
  Lives101{}
  Lives100{}
  Lives011{}
  Lives010{}
  Lives001{}
  Lives000{}

type StatePayment is Data:
  StatePayment{state: LifeState, member: Nat, prior: Nat, new_payee: Nat}

type PaymentKind is Data:
  PriorPayment{}
  NewPayment{}
  TotalPayment{}

type PaymentInput is Data:
  PaymentInput{pension: Nat, prior_award: Nat, new_award: Nat, start: Nat, before: List<&2, StatePayment>, after: List<&2, StatePayment>}

type PaymentReport is Data:
  PaymentReport{capacity: CheckResult, prior: CheckResult, new_payee: CheckResult, total: CheckResult, states: CheckResult, verdict: Verdict}

def life_state(member: Bool, prior: Bool, new_payee: Bool) -> LifeState:
  match member prior new_payee:
    case True{} True{} True{}:
      Lives111{}
    case True{} True{} False{}:
      Lives110{}
    case True{} False{} True{}:
      Lives101{}
    case True{} False{} False{}:
      Lives100{}
    case False{} True{} True{}:
      Lives011{}
    case False{} True{} False{}:
      Lives010{}
    case False{} False{} True{}:
      Lives001{}
    case False{} False{} False{}:
      Lives000{}

def all_life_states() -> List<&2, LifeState>:
  [Lives111{}, Lives110{}, Lives101{}, Lives100{}, Lives011{}, Lives010{}, Lives001{}, Lives000{}]

def life_equal(a: LifeState, b: LifeState) -> Bool:
  match a b:
    case Lives111{} Lives111{}:
      True{}
    case Lives110{} Lives110{}:
      True{}
    case Lives101{} Lives101{}:
      True{}
    case Lives100{} Lives100{}:
      True{}
    case Lives011{} Lives011{}:
      True{}
    case Lives010{} Lives010{}:
      True{}
    case Lives001{} Lives001{}:
      True{}
    case Lives000{} Lives000{}:
      True{}
    case _ _:
      False{}

def count_bump(hit: Bool, count: Nat) -> Nat:
  match hit:
    case True{}:
      1n+count
    case False{}:
      count

def life_count(states: List<&2, LifeState>, +state: LifeState) -> Nat:
  match states:
    case Nil{}:
      0n
    case h <> t:
      count_bump(life_equal(h, state), life_count(t, state))

def state_count(rows: List<&2, StatePayment>, +state: LifeState) -> Nat:
  match rows:
    case Nil{}:
      0n
    case StatePayment{row_state, m, p, n} <> rest:
      count_bump(life_equal(row_state, state), state_count(rest, state))

def valid_state_table(+rows: List<&2, StatePayment>) -> Bool:
  Bool.and(Nat.is_eq(state_count(rows, Lives111{}), 1n), Bool.and(Nat.is_eq(state_count(rows, Lives110{}), 1n), Bool.and(Nat.is_eq(state_count(rows, Lives101{}), 1n), Bool.and(Nat.is_eq(state_count(rows, Lives100{}), 1n), Bool.and(Nat.is_eq(state_count(rows, Lives011{}), 1n), Bool.and(Nat.is_eq(state_count(rows, Lives010{}), 1n), Bool.and(Nat.is_eq(state_count(rows, Lives001{}), 1n), Nat.is_eq(state_count(rows, Lives000{}), 1n))))))))

def original_due(amount: Nat, state: LifeState) -> Nat:
  match state:
    case Lives111{}:
      amount
    case Lives110{}:
      amount
    case Lives101{}:
      amount
    case Lives100{}:
      amount
    case Lives011{}:
      0n
    case Lives010{}:
      0n
    case Lives001{}:
      0n
    case Lives000{}:
      0n

def prior_due(amount: Nat, state: LifeState) -> Nat:
  match state:
    case Lives111{}:
      amount
    case Lives110{}:
      amount
    case Lives101{}:
      0n
    case Lives100{}:
      0n
    case Lives011{}:
      0n
    case Lives010{}:
      0n
    case Lives001{}:
      0n
    case Lives000{}:
      0n

def new_due(amount: Nat, state: LifeState) -> Nat:
  match state:
    case Lives111{}:
      amount
    case Lives110{}:
      0n
    case Lives101{}:
      amount
    case Lives100{}:
      0n
    case Lives011{}:
      0n
    case Lives010{}:
      0n
    case Lives001{}:
      0n
    case Lives000{}:
      0n

# Independent natural-number equality predicate used by the source specification.
def spec_nat_equal(a: Nat, b: Nat) -> Bool:
  match a b:
    case 0n 0n:
      True{}
    case 0n 1n+b:
      False{}
    case 1n+a 0n:
      False{}
    case 1n+a 1n+b:
      spec_nat_equal(a, b)

def check_payment_row(kind: PaymentKind, pension: Nat, prior: Nat, new_award: Nat, row: StatePayment) -> Bool:
  match kind row:
    case PriorPayment{} StatePayment{state, m, p, n}:
      Nat.is_eq(p, prior_due(prior, state))
    case NewPayment{} StatePayment{state, m, p, n}:
      Nat.is_eq(n, new_due(new_award, state))
    case TotalPayment{} StatePayment{state, m, p, n}:
      Nat.is_eq(Nat.add(m, Nat.add(p, n)), original_due(pension, state))

def check_usc29_1056_d_3_A_rows(+kind: PaymentKind, +pension: Nat, +prior: Nat, +new_award: Nat, rows: List<&2, StatePayment>) -> Bool:
  match rows:
    case Nil{}:
      True{}
    case row <> rest:
      Bool.and(check_payment_row(kind, pension, prior, new_award, row), check_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rest))

def spec_payment_row(kind: PaymentKind, pension: Nat, prior: Nat, new_award: Nat, row: StatePayment) -> Bool:
  match kind row:
    case PriorPayment{} StatePayment{state, m, p, n}:
      spec_nat_equal(p, prior_due(prior, state))
    case NewPayment{} StatePayment{state, m, p, n}:
      spec_nat_equal(n, new_due(new_award, state))
    case TotalPayment{} StatePayment{state, m, p, n}:
      spec_nat_equal(Nat.add(m, Nat.add(p, n)), original_due(pension, state))

def spec_usc29_1056_d_3_A_rows(+kind: PaymentKind, +pension: Nat, +prior: Nat, +new_award: Nat, rows: List<&2, StatePayment>) -> Bool:
  match rows:
    case Nil{}:
      True{}
    case row <> rest:
      Bool.and(spec_payment_row(kind, pension, prior, new_award, row), spec_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rest))

# Obligations of rows applicable to a named state, independently of the checker.
def applies_or_true(applies: Bool, obligation: Bool) -> Bool:
  match applies:
    case True{}:
      obligation
    case False{}:
      True{}

def spec_usc29_1056_d_3_A_rows_at(+kind: PaymentKind, +pension: Nat, +prior: Nat, +new_award: Nat, rows: List<&2, StatePayment>, +state: LifeState) -> Bool:
  match rows:
    case Nil{}:
      True{}
    case StatePayment{+row_state, m, p, n} <> rest:
      Bool.and(applies_or_true(life_equal(row_state, state), spec_payment_row(kind, pension, prior, new_award, StatePayment{row_state, m, p, n})), spec_usc29_1056_d_3_A_rows_at(kind, pension, prior, new_award, rest, state))

# Period indices range over the externally fixed monthly schedule. No date arithmetic.
def period_table(before_start: Bool, before: List<&2, StatePayment>, after: List<&2, StatePayment>) -> List<&2, StatePayment>:
  match before_start:
    case True{}:
      before
    case False{}:
      after

def period_award(before_start: Bool, new_award: Nat) -> Nat:
  match before_start:
    case True{}:
      0n
    case False{}:
      new_award

def period_state_count(+period: Nat, input: PaymentInput, state: LifeState) -> Nat:
  PaymentInput{pension, prior, new_award, start, before, after} = input
  state_count(period_table(Nat.is_lt(period, start), before, after), state)

def spec_usc29_1056_d_3_A_period(kind: PaymentKind, +period: Nat, input: PaymentInput, state: LifeState) -> Bool:
  PaymentInput{pension, prior, new_award, +start, before, after} = input
  spec_usc29_1056_d_3_A_rows_at(kind, pension, prior, period_award(Nat.is_lt(period, start), new_award), period_table(Nat.is_lt(period, start), before, after), state)

def combine_results(a: CheckResult, b: CheckResult) -> CheckResult:
  match a b:
    case RuleUnknown{} _:
      RuleUnknown{}
    case _ RuleUnknown{}:
      RuleUnknown{}
    case RuleFail{} _:
      RuleFail{}
    case _ RuleFail{}:
      RuleFail{}
    case RulePass{} RulePass{}:
      RulePass{}

def state_table_result(valid: Bool) -> CheckResult:
  match valid:
    case True{}:
      RulePass{}
    case False{}:
      RuleUnknown{}

def payment_assemble(capacity: Bool, prior: Bool, new_payee: Bool, total: Bool, states: Bool) -> PaymentReport:
  +c = from_bool(capacity)
  +p = from_bool(prior)
  +n = from_bool(new_payee)
  +t = from_bool(total)
  +s = state_table_result(states)
  PaymentReport{c, p, n, t, s, aggregate(c, p, combine_results(n, combine_results(t, s)))}

def payment_accepts(report: PaymentReport) -> Bool:
  PaymentReport{c, p, n, t, s, verdict} = report
  verdict_accepts(verdict)

def unknown_payment_report() -> PaymentReport:
  PaymentReport{RuleUnknown{}, RuleUnknown{}, RuleUnknown{}, RuleUnknown{}, RuleUnknown{}, Review{}}

def validate_payments(profile_supported: Bool, input: Maybe<&2, PaymentInput>) -> PaymentReport:
  match profile_supported input:
    case True{} Some{PaymentInput{+pension, +prior, +new_award, start, +before, +after}}:
      payment_assemble(check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(check_usc29_1056_d_3_A_rows(PriorPayment{}, pension, prior, 0n, before), check_usc29_1056_d_3_A_rows(PriorPayment{}, pension, prior, new_award, after)), Bool.and(check_usc29_1056_d_3_A_rows(NewPayment{}, pension, prior, 0n, before), check_usc29_1056_d_3_A_rows(NewPayment{}, pension, prior, new_award, after)), Bool.and(check_usc29_1056_d_3_A_rows(TotalPayment{}, pension, prior, 0n, before), check_usc29_1056_d_3_A_rows(TotalPayment{}, pension, prior, new_award, after)), Bool.and(valid_state_table(before), valid_state_table(after)))
    case _ _:
      unknown_payment_report()

# Source predicates and input completeness, independent of check_payment_row.
def spec_acme_payments(+pension: Nat, +prior: Nat, +new_award: Nat, +before: List<&2, StatePayment>, +after: List<&2, StatePayment>) -> Bool:
  Bool.and(spec_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(spec_usc29_1056_d_3_A_rows(PriorPayment{}, pension, prior, 0n, before), spec_usc29_1056_d_3_A_rows(PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(spec_usc29_1056_d_3_A_rows(NewPayment{}, pension, prior, 0n, before), spec_usc29_1056_d_3_A_rows(NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(spec_usc29_1056_d_3_A_rows(TotalPayment{}, pension, prior, 0n, before), spec_usc29_1056_d_3_A_rows(TotalPayment{}, pension, prior, new_award, after)), Bool.and(valid_state_table(before), valid_state_table(after))))))

# Company optimization category: no new statutory rules.
# All business constraints are scenario-specific; see catalogue/optimization/.
type OpsOrder is Data:
  OpsOrderABC{}
  OpsOrderACB{}
  OpsOrderBAC{}
  OpsOrderBCA{}
  OpsOrderCAB{}
  OpsOrderCBA{}

type OpsPlan is Data:
  OpsPlan{order: OpsOrder, expedited_a: Bool, expedited_b: Bool, expedited_c: Bool}

type OpsJob is Data:
  OpsJob{facts: ModelFacts, candidate: Candidate, fee: Nat, standard_cost: Nat, expedited_cost: Nat}

type OpsCase is Data:
  OpsCase{a: OpsJob, b: OpsJob, c: OpsJob, budget: Nat, deadline_a: Nat, deadline_b: Nat, deadline_c: Nat}

type OpsFinish is Data:
  OpsFinish{a: Nat, b: Nat, c: Nat}

def ops_duration(expedited: Bool) -> Nat:
  match expedited:
    case True{}:
      1n
    case False{}:
      2n

def ops_job_common_ready(job: OpsJob) -> Bool:
  OpsJob{facts, candidate, fee, standard, expedited} = job
  accepted(validate(True{}, facts, candidate))

def ops_common_ready(scenario: OpsCase) -> Bool:
  OpsCase{a, b, c, budget, da, db, dc} = scenario
  Bool.and(ops_job_common_ready(a), Bool.and(ops_job_common_ready(b), ops_job_common_ready(c)))

def ops_job_cost(job: OpsJob, expedited: Bool) -> Nat:
  OpsJob{facts, candidate, fee, standard, fast} = job
  Bool.pick(Nat, expedited, fast, standard)

def ops_job_fee(job: OpsJob) -> Nat:
  OpsJob{facts, candidate, fee, standard, fast} = job
  fee

def ops_revenue(scenario: OpsCase) -> Nat:
  OpsCase{a, b, c, budget, da, db, dc} = scenario
  Nat.add(ops_job_fee(a), Nat.add(ops_job_fee(b), ops_job_fee(c)))

def ops_cost(scenario: OpsCase, plan: OpsPlan) -> Nat:
  OpsCase{a, b, c, budget, da, db, dc} = scenario
  OpsPlan{order, ea, eb, ec} = plan
  Nat.add(ops_job_cost(a, ea), Nat.add(ops_job_cost(b, eb), ops_job_cost(c, ec)))

# A typed order executes every required job exactly once, sequentially without idle.
def ops_finish_order(order: OpsOrder, +a: Nat, +b: Nat, +c: Nat) -> OpsFinish:
  match order:
    case OpsOrderABC{}:
      OpsFinish{a, Nat.add(a, b), Nat.add(a, Nat.add(b, c))}
    case OpsOrderACB{}:
      OpsFinish{a, Nat.add(a, Nat.add(c, b)), Nat.add(a, c)}
    case OpsOrderBAC{}:
      OpsFinish{Nat.add(b, a), b, Nat.add(b, Nat.add(a, c))}
    case OpsOrderBCA{}:
      OpsFinish{Nat.add(b, Nat.add(c, a)), b, Nat.add(b, c)}
    case OpsOrderCAB{}:
      OpsFinish{Nat.add(c, a), Nat.add(c, Nat.add(a, b)), c}
    case OpsOrderCBA{}:
      OpsFinish{Nat.add(c, Nat.add(b, a)), Nat.add(c, b), c}

def ops_finish(plan: OpsPlan) -> OpsFinish:
  OpsPlan{order, ea, eb, ec} = plan
  ops_finish_order(order, ops_duration(ea), ops_duration(eb), ops_duration(ec))

def ops_deadlines_checked(da: Nat, db: Nat, dc: Nat, finish: OpsFinish) -> Bool:
  OpsFinish{a, b, c} = finish
  Bool.and(Nat.is_le(a, da), Bool.and(Nat.is_le(b, db), Nat.is_le(c, dc)))

def ops_deadlines_ok(scenario: OpsCase, plan: OpsPlan) -> Bool:
  OpsCase{a, b, c, budget, da, db, dc} = scenario
  ops_deadlines_checked(da, db, dc, ops_finish(plan))

def ops_budget_ok(+scenario: OpsCase, plan: OpsPlan) -> Bool:
  OpsCase{a, b, c, budget, da, db, dc} = scenario
  Nat.is_le(ops_cost(OpsCase{a, b, c, budget, da, db, dc}, plan), budget)

def ops_funded(+scenario: OpsCase, plan: OpsPlan) -> Bool:
  Nat.is_le(ops_cost(scenario, plan), ops_revenue(scenario))

def ops_business_feasible(+scenario: OpsCase, +plan: OpsPlan) -> Bool:
  Bool.and(ops_budget_ok(scenario, plan), Bool.and(ops_deadlines_ok(scenario, plan), ops_funded(scenario, plan)))

def ops_admitted(+scenario: OpsCase, plan: OpsPlan) -> Bool:
  Bool.and(ops_common_ready(scenario), ops_business_feasible(scenario, plan))

# Establish funds before Nat.sub; unaffordable cost returns None, never a zero profit.
def ops_profit_guard(funded: Bool, fee: Nat, cost: Nat) -> Maybe<&2, Nat>:
  match funded:
    case True{}:
      Some{Nat.sub(fee, cost)}
    case False{}:
      None{}

def ops_profit(+scenario: OpsCase, +plan: OpsPlan) -> Maybe<&2, Nat>:
  ops_profit_guard(ops_funded(scenario, plan), ops_revenue(scenario), ops_cost(scenario, plan))

def ops_profit_le(a: Maybe<&2, Nat>, b: Maybe<&2, Nat>) -> Bool:
  match a b:
    case Some{x} Some{y}:
      Nat.is_le(x, y)
    case _ _:
      False{}

def ops_all_plans() -> List<&2, OpsPlan>:
  [
    OpsPlan{OpsOrderABC{}, False{}, False{}, False{}},
    OpsPlan{OpsOrderABC{}, False{}, False{}, True{}},
    OpsPlan{OpsOrderABC{}, False{}, True{}, False{}},
    OpsPlan{OpsOrderABC{}, False{}, True{}, True{}},
    OpsPlan{OpsOrderABC{}, True{}, False{}, False{}},
    OpsPlan{OpsOrderABC{}, True{}, False{}, True{}},
    OpsPlan{OpsOrderABC{}, True{}, True{}, False{}},
    OpsPlan{OpsOrderABC{}, True{}, True{}, True{}},
    OpsPlan{OpsOrderACB{}, False{}, False{}, False{}},
    OpsPlan{OpsOrderACB{}, False{}, False{}, True{}},
    OpsPlan{OpsOrderACB{}, False{}, True{}, False{}},
    OpsPlan{OpsOrderACB{}, False{}, True{}, True{}},
    OpsPlan{OpsOrderACB{}, True{}, False{}, False{}},
    OpsPlan{OpsOrderACB{}, True{}, False{}, True{}},
    OpsPlan{OpsOrderACB{}, True{}, True{}, False{}},
    OpsPlan{OpsOrderACB{}, True{}, True{}, True{}},
    OpsPlan{OpsOrderBAC{}, False{}, False{}, False{}},
    OpsPlan{OpsOrderBAC{}, False{}, False{}, True{}},
    OpsPlan{OpsOrderBAC{}, False{}, True{}, False{}},
    OpsPlan{OpsOrderBAC{}, False{}, True{}, True{}},
    OpsPlan{OpsOrderBAC{}, True{}, False{}, False{}},
    OpsPlan{OpsOrderBAC{}, True{}, False{}, True{}},
    OpsPlan{OpsOrderBAC{}, True{}, True{}, False{}},
    OpsPlan{OpsOrderBAC{}, True{}, True{}, True{}},
    OpsPlan{OpsOrderBCA{}, False{}, False{}, False{}},
    OpsPlan{OpsOrderBCA{}, False{}, False{}, True{}},
    OpsPlan{OpsOrderBCA{}, False{}, True{}, False{}},
    OpsPlan{OpsOrderBCA{}, False{}, True{}, True{}},
    OpsPlan{OpsOrderBCA{}, True{}, False{}, False{}},
    OpsPlan{OpsOrderBCA{}, True{}, False{}, True{}},
    OpsPlan{OpsOrderBCA{}, True{}, True{}, False{}},
    OpsPlan{OpsOrderBCA{}, True{}, True{}, True{}},
    OpsPlan{OpsOrderCAB{}, False{}, False{}, False{}},
    OpsPlan{OpsOrderCAB{}, False{}, False{}, True{}},
    OpsPlan{OpsOrderCAB{}, False{}, True{}, False{}},
    OpsPlan{OpsOrderCAB{}, False{}, True{}, True{}},
    OpsPlan{OpsOrderCAB{}, True{}, False{}, False{}},
    OpsPlan{OpsOrderCAB{}, True{}, False{}, True{}},
    OpsPlan{OpsOrderCAB{}, True{}, True{}, False{}},
    OpsPlan{OpsOrderCAB{}, True{}, True{}, True{}},
    OpsPlan{OpsOrderCBA{}, False{}, False{}, False{}},
    OpsPlan{OpsOrderCBA{}, False{}, False{}, True{}},
    OpsPlan{OpsOrderCBA{}, False{}, True{}, False{}},
    OpsPlan{OpsOrderCBA{}, False{}, True{}, True{}},
    OpsPlan{OpsOrderCBA{}, True{}, False{}, False{}},
    OpsPlan{OpsOrderCBA{}, True{}, False{}, True{}},
    OpsPlan{OpsOrderCBA{}, True{}, True{}, False{}},
    OpsPlan{OpsOrderCBA{}, True{}, True{}, True{}},
  ]

def ops_order_equal(a: OpsOrder, b: OpsOrder) -> Bool:
  match a b:
    case OpsOrderABC{} OpsOrderABC{}:
      True{}
    case OpsOrderACB{} OpsOrderACB{}:
      True{}
    case OpsOrderBAC{} OpsOrderBAC{}:
      True{}
    case OpsOrderBCA{} OpsOrderBCA{}:
      True{}
    case OpsOrderCAB{} OpsOrderCAB{}:
      True{}
    case OpsOrderCBA{} OpsOrderCBA{}:
      True{}
    case _ _:
      False{}

def ops_plan_equal(a: OpsPlan, b: OpsPlan) -> Bool:
  OpsPlan{ao, aa, ab, ac} = a
  OpsPlan{bo, ba, bb, bc} = b
  Bool.and(ops_order_equal(ao, bo), Bool.and(Bool.not(Bool.xor(aa, ba)), Bool.and(Bool.not(Bool.xor(ab, bb)), Bool.not(Bool.xor(ac, bc)))))

def ops_plan_count(plans: List<&2, OpsPlan>, +plan: OpsPlan) -> Nat:
  match plans:
    case Nil{}:
      0n
    case head <> rest:
      count_bump(ops_plan_equal(head, plan), ops_plan_count(rest, plan))

def ops_cheaper(take: Bool, challenger: OpsPlan, incumbent: OpsPlan) -> Maybe<&2, OpsPlan>:
  match take:
    case True{}:
      Some{challenger}
    case False{}:
      Some{incumbent}

def ops_choose(allowed: Bool, +scenario: OpsCase, +challenger: OpsPlan, incumbent: Maybe<&2, OpsPlan>) -> Maybe<&2, OpsPlan>:
  match allowed incumbent:
    case False{} incumbent:
      incumbent
    case True{} None{}:
      Some{challenger}
    case True{} Some{+current}:
      ops_cheaper(Nat.is_le(ops_cost(scenario, challenger), ops_cost(scenario, current)), challenger, current)

def ops_search(plans: List<&2, OpsPlan>, +scenario: OpsCase) -> Maybe<&2, OpsPlan>:
  match plans:
    case Nil{}:
      None{}
    case +head <> rest:
      ops_choose(ops_business_feasible(scenario, head), scenario, head, ops_search(rest, scenario))

def ops_search_ready(ready: Bool, scenario: OpsCase) -> Maybe<&2, OpsPlan>:
  match ready:
    case True{}:
      ops_search(ops_all_plans(), scenario)
    case False{}:
      None{}

def ops_optimize(+scenario: OpsCase) -> Maybe<&2, OpsPlan>:
  ops_search_ready(ops_common_ready(scenario), scenario)

# Catalogue reporting: separate common rules, business constraints and economics.
type OpsAssessment is Data:
  OpsAssessment{common: Bool, budget: Bool, timeline: Bool, funded: Bool, admitted: Bool, cost: Nat, fees: Nat, margin: Maybe<&2, Nat>, finish: OpsFinish}

def ops_budget_limit(scenario: OpsCase) -> Nat:
  OpsCase{a, b, c, budget, da, db, dc} = scenario
  budget

def ops_assess_ready(+ready: Bool, +scenario: OpsCase, +plan: OpsPlan) -> OpsAssessment:
  +cost = ops_cost(scenario, plan)
  +fees = ops_revenue(scenario)
  +budget = Nat.is_le(cost, ops_budget_limit(scenario))
  +timeline = ops_deadlines_ok(scenario, plan)
  +funded = Nat.is_le(cost, fees)
  OpsAssessment{ready, budget, timeline, funded, Bool.and(ready, Bool.and(budget, Bool.and(timeline, funded))), cost, fees, ops_profit_guard(funded, fees, cost), ops_finish(plan)}

def ops_assess(+scenario: OpsCase, plan: OpsPlan) -> OpsAssessment:
  ops_assess_ready(ops_common_ready(scenario), scenario, plan)

def ops_assess_ready_many(+ready: Bool, +scenario: OpsCase, plans: List<&2, OpsPlan>) -> List<&2, OpsAssessment>:
  match plans:
    case Nil{}:
      Nil{}
    case plan <> rest:
      ops_assess_ready(ready, scenario, plan) <> ops_assess_ready_many(ready, scenario, rest)

def ops_assess_all(+scenario: OpsCase) -> List<&2, OpsAssessment>:
  ops_assess_ready_many(ops_common_ready(scenario), scenario, ops_all_plans())

# Lossless scalar wire format avoids the Bend 2.0.40 pretty-printer's deep-Nat
# stack limit for nested reports. Economics and proof statements are unchanged.
def ops_bool_wire(value: Bool) -> String:
  match value:
    case True{}:
      "1"
    case False{}:
      "0"

def ops_margin_wire(value: Maybe<&2, Nat>) -> String:
  match value:
    case Some{n}:
      Nat.show(n)
    case None{}:
      "NA"

def ops_finish_wire(value: OpsFinish) -> String:
  OpsFinish{a, b, c} = value
  Nat.show(a) ++ "," ++ Nat.show(b) ++ "," ++ Nat.show(c)

def ops_assessment_wire(value: OpsAssessment) -> String:
  OpsAssessment{common, budget, timeline, funded, admitted, cost, fees, margin, finish} = value
  ops_bool_wire(common) ++ "," ++ ops_bool_wire(budget) ++ "," ++ ops_bool_wire(timeline) ++ "," ++ ops_bool_wire(funded) ++ "," ++ ops_bool_wire(admitted) ++ "," ++ Nat.show(cost) ++ "," ++ Nat.show(fees) ++ "," ++ ops_margin_wire(margin) ++ "," ++ ops_finish_wire(finish)

def ops_assessments_wire(values: List<&2, OpsAssessment>) -> String:
  match values:
    case Nil{}:
      ""
    case value <> rest:
      ops_assessment_wire(value) ++ ";" ++ ops_assessments_wire(rest)

# Reflection-friendly exact profit assertion; None is never treated as zero.
def ops_profit_equals(value: Maybe<&2, Nat>, expected: Nat) -> Bool:
  match value:
    case Some{actual}:
      Nat.is_eq(actual, expected)
    case None{}:
      False{}
