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

law solver_reports_no_feasible_schedule:
  {A.ops_optimize(C.scenario()) == None{} : Maybe<&2, A.OpsPlan>}
def solver_reports_no_feasible_schedule():
  {==}

law minimum_timely_cost_is_attained:
  {A.ops_deadlines_ok(C.scenario(), C.proposed()) == True{} : Bool}
def minimum_timely_cost_is_attained():
  {==}

law minimum_timely_cost_witness_value:
  {Nat.is_eq(A.ops_cost(C.scenario(), C.proposed()), 80000n) == True{} : Bool}
def minimum_timely_cost_witness_value():
  {==}

law no_schedule_satisfies_this_case:
  for candidate: A.OpsPlan
  {A.ops_admitted(C.scenario(), candidate) == False{} : Bool}
def no_schedule_satisfies_this_case(candidate):
  match candidate:
    case A.OpsPlan{A.OpsOrderABC{}, False{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderACB{}, False{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBAC{}, False{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBCA{}, False{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCAB{}, False{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCBA{}, False{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderABC{}, False{}, False{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderACB{}, False{}, False{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBAC{}, False{}, False{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBCA{}, False{}, False{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCAB{}, False{}, False{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCBA{}, False{}, False{}, True{}}:
      {==}
    case A.OpsPlan{order, False{}, True{}, False{}}:
      {==}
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


law minimum_timely_cost:
  for candidate: A.OpsPlan
  for timely: {A.ops_deadlines_ok(C.scenario(), candidate) == True{} : Bool}
  {Nat.is_le(80000n, A.ops_cost(C.scenario(), candidate)) == True{} : Bool}
def minimum_timely_cost(candidate, timely):
  match candidate:
    case A.OpsPlan{A.OpsOrderABC{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(timely))
    case A.OpsPlan{A.OpsOrderACB{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(timely))
    case A.OpsPlan{A.OpsOrderBAC{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(timely))
    case A.OpsPlan{A.OpsOrderBCA{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(timely))
    case A.OpsPlan{A.OpsOrderCAB{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(timely))
    case A.OpsPlan{A.OpsOrderCBA{}, False{}, False{}, False{}}:
      absurd({False{} == True{} : Bool}, impossible(timely))
    case A.OpsPlan{A.OpsOrderABC{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(timely))
    case A.OpsPlan{A.OpsOrderACB{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(timely))
    case A.OpsPlan{A.OpsOrderBAC{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(timely))
    case A.OpsPlan{A.OpsOrderBCA{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(timely))
    case A.OpsPlan{A.OpsOrderCAB{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(timely))
    case A.OpsPlan{A.OpsOrderCBA{}, False{}, False{}, True{}}:
      absurd({False{} == True{} : Bool}, impossible(timely))
    case A.OpsPlan{order, False{}, True{}, False{}}:
      {==}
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
  {Nat.is_le(A.ops_cost(C.scenario(), candidate), 75000n) == True{} : Bool}
def B1_budget_cannot_be_exceeded(candidate, accepted):
  budget_of_admitted(C.scenario(), candidate, accepted)


law T1_deadlines_cannot_be_exceeded:
  for candidate: A.OpsPlan
  for accepted: {A.ops_admitted(C.scenario(), candidate) == True{} : Bool}
  {A.ops_deadlines_checked(2n, 3n, 5n, A.ops_finish(candidate)) == True{} : Bool}
def T1_deadlines_cannot_be_exceeded(candidate, accepted):
  deadlines_of_admitted(C.scenario(), candidate, accepted)

