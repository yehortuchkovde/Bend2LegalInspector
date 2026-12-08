import Base
import ./main.bend as A
import ./catalogue/optimization/month_close/case.bend as Ops_month_close
import ./catalogue/optimization/early_close/case.bend as Ops_early_close
import ./catalogue/optimization/tight_budget/case.bend as Ops_tight_budget
import ./scheduling/tests.bend as Large_scheduling_tests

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


# Synthetic Acme cases: 29 USC 1056(d)(3)(A)/(D)(iii) and fixed Acme terms.
# Labels in examples/payments/expected_results.json were authored before implementation.
# Fixture: examples/payments/cases/baseline.json
law test_usc29_1056_d_3_A_acme_baseline:
  {A.validate_payments(True{}, Some{A.PaymentInput{100000n, 30000n, 50000n, 3n, [A.StatePayment{A.Lives111{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives110{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives101{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 0n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}, A.StatePayment{A.Lives000{}, 0n, 0n, 0n}], [A.StatePayment{A.Lives111{}, 20000n, 30000n, 50000n}, A.StatePayment{A.Lives110{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives101{}, 50000n, 0n, 50000n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 0n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}, A.StatePayment{A.Lives000{}, 0n, 0n, 0n}]}}) == A.PaymentReport{A.RulePass{}, A.RulePass{}, A.RulePass{}, A.RulePass{}, A.RulePass{}, A.PassSelected{}} : A.PaymentReport}
def test_usc29_1056_d_3_A_acme_baseline():
  {==}

# Fixture: examples/payments/cases/prior_diverted_correct_total.json
law test_usc29_1056_d_3_A_acme_prior_diverted_correct_total:
  {A.validate_payments(True{}, Some{A.PaymentInput{100000n, 30000n, 50000n, 3n, [A.StatePayment{A.Lives111{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives110{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives101{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 0n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}, A.StatePayment{A.Lives000{}, 0n, 0n, 0n}], [A.StatePayment{A.Lives111{}, 50000n, 0n, 50000n}, A.StatePayment{A.Lives110{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives101{}, 50000n, 0n, 50000n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 0n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}, A.StatePayment{A.Lives000{}, 0n, 0n, 0n}]}}) == A.PaymentReport{A.RulePass{}, A.RuleFail{}, A.RulePass{}, A.RulePass{}, A.RulePass{}, A.Failed{}} : A.PaymentReport}
def test_usc29_1056_d_3_A_acme_prior_diverted_correct_total():
  {==}

# Fixture: examples/payments/cases/new_underpaid_correct_total.json
law test_usc29_1056_d_3_A_acme_new_underpaid_correct_total:
  {A.validate_payments(True{}, Some{A.PaymentInput{100000n, 30000n, 50000n, 3n, [A.StatePayment{A.Lives111{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives110{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives101{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 0n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}, A.StatePayment{A.Lives000{}, 0n, 0n, 0n}], [A.StatePayment{A.Lives111{}, 20001n, 30000n, 49999n}, A.StatePayment{A.Lives110{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives101{}, 50000n, 0n, 50000n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 0n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}, A.StatePayment{A.Lives000{}, 0n, 0n, 0n}]}}) == A.PaymentReport{A.RulePass{}, A.RulePass{}, A.RuleFail{}, A.RulePass{}, A.RulePass{}, A.Failed{}} : A.PaymentReport}
def test_usc29_1056_d_3_A_acme_new_underpaid_correct_total():
  {==}

# Fixture: examples/payments/cases/total_excess.json
law test_usc29_1056_d_3_A_acme_total_excess:
  {A.validate_payments(True{}, Some{A.PaymentInput{100000n, 30000n, 50000n, 3n, [A.StatePayment{A.Lives111{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives110{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives101{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 0n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}, A.StatePayment{A.Lives000{}, 0n, 0n, 0n}], [A.StatePayment{A.Lives111{}, 20001n, 30000n, 50000n}, A.StatePayment{A.Lives110{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives101{}, 50000n, 0n, 50000n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 0n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}, A.StatePayment{A.Lives000{}, 0n, 0n, 0n}]}}) == A.PaymentReport{A.RulePass{}, A.RulePass{}, A.RulePass{}, A.RuleFail{}, A.RulePass{}, A.Failed{}} : A.PaymentReport}
def test_usc29_1056_d_3_A_acme_total_excess():
  {==}

# Fixture: examples/payments/cases/new_paid_before_start.json
law test_usc29_1056_d_3_A_acme_new_paid_before_start:
  {A.validate_payments(True{}, Some{A.PaymentInput{100000n, 30000n, 50000n, 3n, [A.StatePayment{A.Lives111{}, 69999n, 30000n, 1n}, A.StatePayment{A.Lives110{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives101{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 0n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}, A.StatePayment{A.Lives000{}, 0n, 0n, 0n}], [A.StatePayment{A.Lives111{}, 20000n, 30000n, 50000n}, A.StatePayment{A.Lives110{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives101{}, 50000n, 0n, 50000n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 0n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}, A.StatePayment{A.Lives000{}, 0n, 0n, 0n}]}}) == A.PaymentReport{A.RulePass{}, A.RulePass{}, A.RuleFail{}, A.RulePass{}, A.RulePass{}, A.Failed{}} : A.PaymentReport}
def test_usc29_1056_d_3_A_acme_new_paid_before_start():
  {==}

# Fixture: examples/payments/cases/recipient_dead_still_paid.json
law test_usc29_1056_d_3_A_acme_recipient_dead_still_paid:
  {A.validate_payments(True{}, Some{A.PaymentInput{100000n, 30000n, 50000n, 3n, [A.StatePayment{A.Lives111{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives110{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives101{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 0n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}, A.StatePayment{A.Lives000{}, 0n, 0n, 0n}], [A.StatePayment{A.Lives111{}, 20000n, 30000n, 50000n}, A.StatePayment{A.Lives110{}, 69999n, 30000n, 1n}, A.StatePayment{A.Lives101{}, 50000n, 0n, 50000n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 0n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}, A.StatePayment{A.Lives000{}, 0n, 0n, 0n}]}}) == A.PaymentReport{A.RulePass{}, A.RulePass{}, A.RuleFail{}, A.RulePass{}, A.RulePass{}, A.Failed{}} : A.PaymentReport}
def test_usc29_1056_d_3_A_acme_recipient_dead_still_paid():
  {==}

# Fixture: examples/payments/cases/member_dead_still_paid.json
law test_usc29_1056_d_3_A_acme_member_dead_still_paid:
  {A.validate_payments(True{}, Some{A.PaymentInput{100000n, 30000n, 50000n, 3n, [A.StatePayment{A.Lives111{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives110{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives101{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 0n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}, A.StatePayment{A.Lives000{}, 0n, 0n, 0n}], [A.StatePayment{A.Lives111{}, 20000n, 30000n, 50000n}, A.StatePayment{A.Lives110{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives101{}, 50000n, 0n, 50000n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 1n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}, A.StatePayment{A.Lives000{}, 0n, 0n, 0n}]}}) == A.PaymentReport{A.RulePass{}, A.RulePass{}, A.RulePass{}, A.RuleFail{}, A.RulePass{}, A.Failed{}} : A.PaymentReport}
def test_usc29_1056_d_3_A_acme_member_dead_still_paid():
  {==}

# Fixture: examples/payments/cases/missing_state.json
law test_usc29_1056_d_3_A_acme_missing_state:
  {A.validate_payments(True{}, Some{A.PaymentInput{100000n, 30000n, 50000n, 3n, [A.StatePayment{A.Lives111{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives110{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives101{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 0n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}, A.StatePayment{A.Lives000{}, 0n, 0n, 0n}], [A.StatePayment{A.Lives111{}, 20000n, 30000n, 50000n}, A.StatePayment{A.Lives110{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives101{}, 50000n, 0n, 50000n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 0n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}]}}) == A.PaymentReport{A.RulePass{}, A.RulePass{}, A.RulePass{}, A.RulePass{}, A.RuleUnknown{}, A.Review{}} : A.PaymentReport}
def test_usc29_1056_d_3_A_acme_missing_state():
  {==}

# Fixture: examples/payments/cases/duplicate_state.json
law test_usc29_1056_d_3_A_acme_duplicate_state:
  {A.validate_payments(True{}, Some{A.PaymentInput{100000n, 30000n, 50000n, 3n, [A.StatePayment{A.Lives111{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives110{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives101{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 0n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}, A.StatePayment{A.Lives000{}, 0n, 0n, 0n}], [A.StatePayment{A.Lives111{}, 20000n, 30000n, 50000n}, A.StatePayment{A.Lives110{}, 70000n, 30000n, 0n}, A.StatePayment{A.Lives101{}, 50000n, 0n, 50000n}, A.StatePayment{A.Lives100{}, 100000n, 0n, 0n}, A.StatePayment{A.Lives011{}, 0n, 0n, 0n}, A.StatePayment{A.Lives010{}, 0n, 0n, 0n}, A.StatePayment{A.Lives001{}, 0n, 0n, 0n}, A.StatePayment{A.Lives000{}, 0n, 0n, 0n}, A.StatePayment{A.Lives111{}, 20000n, 30000n, 50000n}]}}) == A.PaymentReport{A.RulePass{}, A.RulePass{}, A.RulePass{}, A.RulePass{}, A.RuleUnknown{}, A.Review{}} : A.PaymentReport}
def test_usc29_1056_d_3_A_acme_duplicate_state():
  {==}

# Fixture: examples/payments/cases/unknown_payment.json
law test_usc29_1056_d_3_A_acme_unknown_payment:
  {A.validate_payments(True{}, None{}) == A.PaymentReport{A.RuleUnknown{}, A.RuleUnknown{}, A.RuleUnknown{}, A.RuleUnknown{}, A.RuleUnknown{}, A.Review{}} : A.PaymentReport}
def test_usc29_1056_d_3_A_acme_unknown_payment():
  {==}


# Company catalogue: case-owned B1/T1/S1/F1/L1, not additional statutory rules.
law test_ops_month_close_initial_complete_report:
  {A.ops_assessment_wire(A.ops_assess(Ops_month_close.scenario(), Ops_month_close.initial())) == "1,1,1,1,1,120000,270000,150000,1,2,3" : String}
def test_ops_month_close_initial_complete_report():
  {==}

law test_ops_month_close_proposed_complete_report:
  {A.ops_assessment_wire(A.ops_assess(Ops_month_close.scenario(), Ops_month_close.proposed())) == "1,1,1,1,1,80000,270000,190000,2,3,5" : String}
def test_ops_month_close_proposed_complete_report():
  {==}

law test_ops_early_close_initial_complete_report:
  {A.ops_assessment_wire(A.ops_assess(Ops_early_close.scenario(), Ops_early_close.initial())) == "1,1,1,1,1,100000,270000,170000,1,3,4" : String}
def test_ops_early_close_initial_complete_report():
  {==}

law test_ops_early_close_proposed_complete_report:
  {A.ops_assessment_wire(A.ops_assess(Ops_early_close.scenario(), Ops_early_close.proposed())) == "1,1,1,1,1,90000,270000,180000,2,3,4" : String}
def test_ops_early_close_proposed_complete_report():
  {==}

law test_ops_tight_budget_initial_complete_report:
  {A.ops_assessment_wire(A.ops_assess(Ops_tight_budget.scenario(), Ops_tight_budget.initial())) == "1,0,1,1,0,120000,270000,150000,1,2,3" : String}
def test_ops_tight_budget_initial_complete_report():
  {==}

law test_ops_tight_budget_proposed_complete_report:
  {A.ops_assessment_wire(A.ops_assess(Ops_tight_budget.scenario(), Ops_tight_budget.proposed())) == "1,0,1,1,0,80000,270000,190000,2,3,5" : String}
def test_ops_tight_budget_proposed_complete_report():
  {==}

