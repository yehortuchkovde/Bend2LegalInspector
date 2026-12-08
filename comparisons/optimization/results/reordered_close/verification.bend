import Base
import ../../../../main.bend as A

# Source: ../../reordered_close.md; fixed case.json and answer.json in this directory.
def scenario() -> A.OpsCase:
  A.OpsCase{A.OpsJob{A.Facts{Some{100000n}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, A.Candidate{Some{50000n}}, 100000n, 23740n, 40965n}, A.OpsJob{A.Facts{Some{120000n}, Some{20000n}, Some{False{}}, Some{True{}}, Some{True{}}, Some{True{}}, Some{False{}}}, A.Candidate{Some{60000n}}, 90000n, 26410n, 38985n}, A.OpsJob{A.Facts{Some{80000n}, Some{0n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, A.Candidate{Some{40000n}}, 80000n, 17850n, 44710n}, 110000n, 3n, 4n, 1n}

def initial() -> A.OpsPlan:
  A.OpsPlan{A.OpsOrderCAB{}, False{}, True{}, True{}}

def proposed() -> A.OpsPlan:
  A.OpsPlan{A.OpsOrderCAB{}, False{}, True{}, True{}}


# Case-specific statements using existing rules, not new legal predicates.
law proposed_is_admitted:
  {A.ops_admitted(scenario(), proposed()) == True{} : Bool}
def proposed_is_admitted():
  {==}

law solver_matches_proposed:
  {A.ops_optimize(scenario()) == Some{proposed()} : Maybe<&2, A.OpsPlan>}
def solver_matches_proposed():
  {==}

law expected_cost:
  {Nat.is_eq(A.ops_cost(scenario(), proposed()), 107435n) == True{} : Bool}
def expected_cost():
  {==}

law expected_margin:
  {A.ops_profit_equals(A.ops_profit(scenario(), proposed()), 162565n) == True{} : Bool}
def expected_margin():
  {==}

def main() -> String:
  A.ops_assessments_wire(A.ops_assess_all(scenario()))
