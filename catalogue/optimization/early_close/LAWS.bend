import Base
import ../../../main.bend as A
import ./case.bend as C

# Source: this case's AD_HOC_LAWS.md B1/T1/S1/F1/L1, not a statute.
def false_type(value: Bool) -> Type:
  match value:
    case False{}:
      Unit
    case True{}:
      Empty

def impossible(e: {False{} == True{} : Bool}) -> Empty:
  %e : false_type(_)
  Unit{}

def absurd(-T: Type, e: Empty) -> T:
  match e:

def both_left(a: Bool, b: Bool, e: {Bool.and(a, b) == True{} : Bool}) -> {a == True{} : Bool}:
  match a b:
    case True{} True{}: {==}
    case True{} False{}: {==}
    case False{} True{}: absurd({False{} == True{} : Bool}, impossible(e))
    case False{} False{}: absurd({False{} == True{} : Bool}, impossible(e))

def both_right(a: Bool, b: Bool, e: {Bool.and(a, b) == True{} : Bool}) -> {b == True{} : Bool}:
  match a b:
    case True{} True{}: {==}
    case True{} False{}: e
    case False{} True{}: {==}
    case False{} False{}: e

def budget_of_admitted(+scenario: A.OpsCase, +candidate: A.OpsPlan, e: {A.ops_admitted(scenario, candidate) == True{} : Bool}) -> {A.ops_budget_ok(scenario, candidate) == True{} : Bool}:
  both_left(A.ops_budget_ok(scenario, candidate), Bool.and(A.ops_deadlines_ok(scenario, candidate), A.ops_funded(scenario, candidate)), both_right(A.ops_common_ready(scenario), A.ops_business_feasible(scenario, candidate), e))

def deadlines_of_admitted(+scenario: A.OpsCase, +candidate: A.OpsPlan, e: {A.ops_admitted(scenario, candidate) == True{} : Bool}) -> {A.ops_deadlines_ok(scenario, candidate) == True{} : Bool}:
  both_left(A.ops_deadlines_ok(scenario, candidate), A.ops_funded(scenario, candidate), both_right(A.ops_budget_ok(scenario, candidate), Bool.and(A.ops_deadlines_ok(scenario, candidate), A.ops_funded(scenario, candidate)), both_right(A.ops_common_ready(scenario), A.ops_business_feasible(scenario, candidate), e)))

law common_checks_ready:
  {A.ops_common_ready(C.scenario()) == True{} : Bool}
def common_checks_ready():
  {==}

law initially_proposed_is_feasible:
  {A.ops_admitted(C.scenario(), C.initial()) == True{} : Bool}
def initially_proposed_is_feasible():
  {==}

law ai_proposal_is_feasible:
  {A.ops_admitted(C.scenario(), C.proposed()) == True{} : Bool}
def ai_proposal_is_feasible():
  {==}

law solver_matches_ai_proposal:
  {A.ops_optimize(C.scenario()) == Some{C.proposed()} : Maybe<&2, A.OpsPlan>}
def solver_matches_ai_proposal():
  {==}

law improvement_is_strict:
  {Nat.is_lt(A.ops_cost(C.scenario(), C.proposed()), A.ops_cost(C.scenario(), C.initial())) == True{} : Bool}
def improvement_is_strict():
  {==}

law expected_optimal_cost:
  {Nat.is_eq(A.ops_cost(C.scenario(), C.proposed()), 90000n) == True{} : Bool}
def expected_optimal_cost():
  {==}

law expected_optimal_margin:
  {A.ops_profit_equals(A.ops_profit(C.scenario(), C.proposed()), 180000n) == True{} : Bool}
def expected_optimal_margin():
  {==}

law globally_minimum_cost:
  for candidate: A.OpsPlan
  for accepted: {A.ops_admitted(C.scenario(), candidate) == True{} : Bool}
  {Nat.is_le(A.ops_cost(C.scenario(), C.proposed()), A.ops_cost(C.scenario(), candidate)) == True{} : Bool}
def globally_minimum_cost(candidate, accepted):
  match candidate:
    case A.OpsPlan{A.OpsOrderABC{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderACB{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderBAC{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderBCA{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderCAB{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderCBA{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderABC{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderACB{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderBAC{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderBCA{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderCAB{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderCBA{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderABC{}, False{}, True{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderACB{}, False{}, True{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderBAC{}, False{}, True{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderBCA{}, False{}, True{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderCAB{}, False{}, True{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderCBA{}, False{}, True{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{order, False{}, True{}, True{}}:
      {==}
    case A.OpsPlan{order, True{}, False{}, False{}}:
      {==}
    case A.OpsPlan{order, True{}, False{}, True{}}:
      {==}
    case A.OpsPlan{order, True{}, True{}, False{}}:
      {==}
    case A.OpsPlan{order, True{}, True{}, True{}}:
      {==}


law globally_maximum_contribution:
  for candidate: A.OpsPlan
  for accepted: {A.ops_admitted(C.scenario(), candidate) == True{} : Bool}
  {A.ops_profit_le(A.ops_profit(C.scenario(), candidate), A.ops_profit(C.scenario(), C.proposed())) == True{} : Bool}
def globally_maximum_contribution(candidate, accepted):
  match candidate:
    case A.OpsPlan{A.OpsOrderABC{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderACB{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderBAC{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderBCA{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderCAB{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderCBA{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderABC{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderACB{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderBAC{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderBCA{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderCAB{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderCBA{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderABC{}, False{}, True{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderACB{}, False{}, True{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderBAC{}, False{}, True{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderBCA{}, False{}, True{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderCAB{}, False{}, True{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{A.OpsOrderCBA{}, False{}, True{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(accepted))
    case A.OpsPlan{order, False{}, True{}, True{}}:
      {==}
    case A.OpsPlan{order, True{}, False{}, False{}}:
      {==}
    case A.OpsPlan{order, True{}, False{}, True{}}:
      {==}
    case A.OpsPlan{order, True{}, True{}, False{}}:
      {==}
    case A.OpsPlan{order, True{}, True{}, True{}}:
      {==}


law B1_budget_cannot_be_exceeded:
  for candidate: A.OpsPlan
  for accepted: {A.ops_admitted(C.scenario(), candidate) == True{} : Bool}
  {Nat.is_le(A.ops_cost(C.scenario(), candidate), 110000n) == True{} : Bool}
def B1_budget_cannot_be_exceeded(candidate, accepted):
  budget_of_admitted(C.scenario(), candidate, accepted)


law T1_deadlines_cannot_be_exceeded:
  for candidate: A.OpsPlan
  for accepted: {A.ops_admitted(C.scenario(), candidate) == True{} : Bool}
  {A.ops_deadlines_checked(2n, 3n, 4n, A.ops_finish(candidate)) == True{} : Bool}
def T1_deadlines_cannot_be_exceeded(candidate, accepted):
  deadlines_of_admitted(C.scenario(), candidate, accepted)

