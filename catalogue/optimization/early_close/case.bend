import Base
import ../../../main.bend as A

# Immutable case/policy binding; checked against case.json by optimize.py.
def scenario() -> A.OpsCase:
  A.OpsCase{A.OpsJob{A.Facts{Some{100000n}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, A.Candidate{Some{50000n}}, 100000n, 20000n, 50000n}, A.OpsJob{A.Facts{Some{120000n}, Some{20000n}, Some{False{}}, Some{True{}}, Some{True{}}, Some{True{}}, Some{False{}}}, A.Candidate{Some{60000n}}, 90000n, 25000n, 45000n}, A.OpsJob{A.Facts{Some{80000n}, Some{0n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, A.Candidate{Some{40000n}}, 80000n, 15000n, 25000n}, 110000n, 2n, 3n, 4n}

def initial() -> A.OpsPlan:
  A.OpsPlan{A.OpsOrderABC{}, True{}, False{}, True{}}

def proposed() -> A.OpsPlan:
  A.OpsPlan{A.OpsOrderABC{}, False{}, True{}, True{}}

