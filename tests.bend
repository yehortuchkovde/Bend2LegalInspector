import Base
import ./main.bend as A

# Synthetic examples; labels were fixed in examples/minimal/expected_results.json
# before implementation. Each assertion covers ALL THREE results AND the verdict.
# Sources: R1 29 USC 1056(d)(3)(D)(iii); R2 Marsh I.7 p.3; R3 Marsh II.3 p.9.

# Fixture: examples/minimal/cases/baseline.json (all-three source vector).
law test_selected_R1_R2_R3_baseline:
  {A.validate(True{}, A.Facts{Some{100000n}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, A.Candidate{Some{50000n}}) == A.Report{A.RulePass{}, A.RulePass{}, A.RulePass{}, A.PassSelected{}} : A.Report}
def test_selected_R1_R2_R3_baseline():
  {==}

# Fixture: examples/minimal/cases/violate_R1.json (all-three source vector).
law test_usc29_1056_d_3_D_iii_violate_R1:
  {A.validate(True{}, A.Facts{Some{100000n}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, A.Candidate{Some{70001n}}) == A.Report{A.RuleFail{}, A.RulePass{}, A.RulePass{}, A.Failed{}} : A.Report}
def test_usc29_1056_d_3_D_iii_violate_R1():
  {==}

# Fixture: examples/minimal/cases/violate_R2.json (all-three source vector).
law test_mmc_db_I_7_violate_R2:
  {A.validate(True{}, A.Facts{Some{100000n}, Some{30000n}, Some{False{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, A.Candidate{Some{50000n}}) == A.Report{A.RulePass{}, A.RuleFail{}, A.RulePass{}, A.Failed{}} : A.Report}
def test_mmc_db_I_7_violate_R2():
  {==}

# Fixture: examples/minimal/cases/violate_R3.json (all-three source vector).
law test_mmc_db_II_3_election_violate_R3:
  {A.validate(True{}, A.Facts{Some{100000n}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{False{}}, Some{False{}}}, A.Candidate{Some{50000n}}) == A.Report{A.RulePass{}, A.RulePass{}, A.RuleFail{}, A.Failed{}} : A.Report}
def test_mmc_db_II_3_election_violate_R3():
  {==}

# Fixture: examples/minimal/cases/R1_boundary.json (all-three source vector).
law test_usc29_1056_d_3_D_iii_R1_boundary:
  {A.validate(True{}, A.Facts{Some{100000n}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, A.Candidate{Some{70000n}}) == A.Report{A.RulePass{}, A.RulePass{}, A.RulePass{}, A.PassSelected{}} : A.Report}
def test_usc29_1056_d_3_D_iii_R1_boundary():
  {==}

# Fixture: examples/minimal/cases/R2_both_waivers.json (all-three source vector).
law test_mmc_db_I_7_R2_both_waivers:
  {A.validate(True{}, A.Facts{Some{100000n}, Some{30000n}, Some{False{}}, Some{True{}}, Some{True{}}, Some{True{}}, Some{False{}}}, A.Candidate{Some{50000n}}) == A.Report{A.RulePass{}, A.RulePass{}, A.RulePass{}, A.PassSelected{}} : A.Report}
def test_mmc_db_I_7_R2_both_waivers():
  {==}

# Fixture: examples/minimal/cases/R2_participant_only.json (all-three source vector).
law test_mmc_db_I_7_R2_participant_only:
  {A.validate(True{}, A.Facts{Some{100000n}, Some{30000n}, Some{False{}}, Some{True{}}, Some{False{}}, Some{True{}}, Some{False{}}}, A.Candidate{Some{50000n}}) == A.Report{A.RulePass{}, A.RuleFail{}, A.RulePass{}, A.Failed{}} : A.Report}
def test_mmc_db_I_7_R2_participant_only():
  {==}

# Fixture: examples/minimal/cases/R2_recipient_only.json (all-three source vector).
law test_mmc_db_I_7_R2_recipient_only:
  {A.validate(True{}, A.Facts{Some{100000n}, Some{30000n}, Some{False{}}, Some{False{}}, Some{True{}}, Some{True{}}, Some{False{}}}, A.Candidate{Some{50000n}}) == A.Report{A.RulePass{}, A.RuleFail{}, A.RulePass{}, A.Failed{}} : A.Report}
def test_mmc_db_I_7_R2_recipient_only():
  {==}

# Fixture: examples/minimal/cases/R1_unknown.json (all-three source vector).
law test_usc29_1056_d_3_D_iii_R1_unknown:
  {A.validate(True{}, A.Facts{None{}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, A.Candidate{Some{50000n}}) == A.Report{A.RuleUnknown{}, A.RulePass{}, A.RulePass{}, A.Review{}} : A.Report}
def test_usc29_1056_d_3_D_iii_R1_unknown():
  {==}

# Fixture: examples/minimal/cases/R2_unknown.json (all-three source vector).
law test_mmc_db_I_7_R2_unknown:
  {A.validate(True{}, A.Facts{Some{100000n}, Some{30000n}, None{}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, A.Candidate{Some{50000n}}) == A.Report{A.RulePass{}, A.RuleUnknown{}, A.RulePass{}, A.Review{}} : A.Report}
def test_mmc_db_I_7_R2_unknown():
  {==}

# Fixture: examples/minimal/cases/R3_unknown.json (all-three source vector).
law test_mmc_db_II_3_election_R3_unknown:
  {A.validate(True{}, A.Facts{Some{100000n}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, None{}, Some{False{}}}, A.Candidate{Some{50000n}}) == A.Report{A.RulePass{}, A.RulePass{}, A.RuleUnknown{}, A.Review{}} : A.Report}
def test_mmc_db_II_3_election_R3_unknown():
  {==}

# Fixture: examples/minimal/cases/active_appeal.json (all-three source vector).
law test_mmc_db_I_7_active_appeal:
  {A.validate(True{}, A.Facts{Some{100000n}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{True{}}}, A.Candidate{Some{50000n}}) == A.Report{A.RulePass{}, A.RulePass{}, A.RulePass{}, A.Review{}} : A.Report}
def test_mmc_db_I_7_active_appeal():
  {==}

# Fixture: examples/minimal/cases/active_appeal_unknown.json (all-three source vector).
law test_mmc_db_I_7_active_appeal_unknown:
  {A.validate(True{}, A.Facts{Some{100000n}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, None{}}, A.Candidate{Some{50000n}}) == A.Report{A.RulePass{}, A.RulePass{}, A.RulePass{}, A.Review{}} : A.Report}
def test_mmc_db_I_7_active_appeal_unknown():
  {==}

# Fixture: examples/minimal/cases/unknown_and_failure.json (all-three source vector).
law test_selected_R1_R2_R3_unknown_and_failure:
  {A.validate(True{}, A.Facts{None{}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{False{}}, Some{False{}}}, A.Candidate{Some{50000n}}) == A.Report{A.RuleUnknown{}, A.RulePass{}, A.RuleFail{}, A.Review{}} : A.Report}
def test_selected_R1_R2_R3_unknown_and_failure():
  {==}

