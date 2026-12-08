import Base
import ./main.bend as S
import ../main.bend as Legal

# Independent miniature fixtures for LARGE_CLOSE_POLICY_V1 / L1/S1/R1/D1/P1/T1/W1/B1/F1.
# Two jobs: first setup+processing ends at 3; second releases at 3 and ends at 6.
def jobs() -> List<&2, S.Job>:
  [S.Job{0n, 0n, 3n, 2n, 1n, 10n, 15n, 50n, Legal.Facts{Some{100n}, Some{30n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{50n}}},
   S.Job{1n, 3n, 6n, 2n, 1n, 10n, 15n, 50n, Legal.Facts{Some{100n}, Some{30n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{50n}}}]

def entries(second: Nat) -> List<&2, S.Placement>:
  [S.Placement{False{}, 0n, False{}, None{}}, S.Placement{False{}, second, False{}, Some{0n}}]

def report(second: Nat, quota: Nat, budget: Nat) -> String:
  S.wire(S.checks(jobs(), [[2n, 1n], [1n, 2n]], [S.Edge{0n, 1n}], entries(second), 8n, quota, budget))

law test_L1_S1_R1_D1_P1_T1_W1_B1_F1_boundaries:
  {report(3n, 4n, 20n) == "1111111" : String}
def test_L1_S1_R1_D1_P1_T1_W1_B1_F1_boundaries(): {==}

law test_R1_T1_overlap_and_P1_precedence:
  {report(2n, 4n, 20n) == "1110011" : String}
def test_R1_T1_overlap_and_P1_precedence(): {==}

law test_D1_one_slot_late:
  {report(4n, 4n, 20n) == "1110111" : String}
def test_D1_one_slot_late(): {==}

law test_W1_quota_one_slot_short:
  {report(3n, 3n, 20n) == "0111111" : String}
def test_W1_quota_one_slot_short(): {==}

law test_B1_budget_one_cent_short:
  {report(3n, 4n, 19n) == "1111101" : String}
def test_B1_budget_one_cent_short(): {==}

# T1: falsely declaring both jobs first must not evade setup or team ordering.
law test_T1_invalid_first_job_claim:
  {S.all(S.checks(jobs(), [[2n, 1n], [1n, 2n]], [], [S.Placement{False{}, 0n, False{}, None{}}, S.Placement{False{}, 3n, False{}, None{}}], 8n, 4n, 20n)) == False{} : Bool}
def test_T1_invalid_first_job_claim(): {==}
