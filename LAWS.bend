import Base
import ./main.bend as A
import ./catalogue/optimization/month_close/LAWS.bend as Ops_month_close
import ./catalogue/optimization/early_close/LAWS.bend as Ops_early_close
import ./catalogue/optimization/tight_budget/LAWS.bend as Ops_tight_budget
import ./comparisons/optimization/large_close/LAWS.bend as Ops_large_close

# R1: 29 USC 1056(d)(3)(D)(iii); R2: Marsh I.7 p.3; R3: Marsh II.3 p.9.
# Definitions and source URLs are in main.bend and examples/minimal/CUSTOM_RULES.md.
# These claims concern the selected formal predicates, not all law or true records.

# Equality transport shared by the three source-specific soundness proofs.
def transport(-a: Bool, -b: Bool, -wanted: Bool, eq: {a == b : Bool}, evidence: {a == wanted : Bool}) -> {b == wanted : Bool}:
  %eq : {_ == wanted : Bool}
  evidence

# R1 supporting induction: independent recursive order equals Base's comparator.
law usc29_1056_d_3_D_iii_le_exact:
  for a: Nat
  for b: Nat
  {Nat.is_le(a, b) == A.spec_le(a, b) : Bool}
def usc29_1056_d_3_D_iii_le_exact(a, b):
  match a b:
    case 0n 0n:
      {==}
    case 0n 1n+bp:
      {==}
    case 1n+ap 0n:
      {==}
    case 1n+ap 1n+bp:
      usc29_1056_d_3_D_iii_le_exact(ap, bp)

law usc29_1056_d_3_D_iii_exact:
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  {A.check_usc29_1056_d_3_D_iii(pension, prior, new_award) == A.spec_usc29_1056_d_3_D_iii(pension, prior, new_award) : Bool}
def usc29_1056_d_3_D_iii_exact(pension, prior, new_award):
  usc29_1056_d_3_D_iii_le_exact(Nat.add(prior, new_award), pension)

law usc29_1056_d_3_D_iii_sound:
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  for evidence: {A.check_usc29_1056_d_3_D_iii(pension, prior, new_award) == True{} : Bool}
  {A.spec_usc29_1056_d_3_D_iii(pension, prior, new_award) == True{} : Bool}
def usc29_1056_d_3_D_iii_sound(pension, prior, new_award, evidence):
  transport(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), A.spec_usc29_1056_d_3_D_iii(pension, prior, new_award), True{}, usc29_1056_d_3_D_iii_exact(pension, prior, new_award), evidence)

law usc29_1056_d_3_D_iii_complete:
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  for evidence: {A.spec_usc29_1056_d_3_D_iii(pension, prior, new_award) == True{} : Bool}
  {A.check_usc29_1056_d_3_D_iii(pension, prior, new_award) == True{} : Bool}
def usc29_1056_d_3_D_iii_complete(pension, prior, new_award, evidence):
  transport(A.spec_usc29_1056_d_3_D_iii(pension, prior, new_award), A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), True{}, Equal.sym(Bool, A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), A.spec_usc29_1056_d_3_D_iii(pension, prior, new_award), usc29_1056_d_3_D_iii_exact(pension, prior, new_award)), evidence)

law usc29_1056_d_3_D_iii_refuted:
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  for evidence: {A.check_usc29_1056_d_3_D_iii(pension, prior, new_award) == False{} : Bool}
  {A.spec_usc29_1056_d_3_D_iii(pension, prior, new_award) == False{} : Bool}
def usc29_1056_d_3_D_iii_refuted(pension, prior, new_award, evidence):
  transport(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), A.spec_usc29_1056_d_3_D_iii(pension, prior, new_award), False{}, usc29_1056_d_3_D_iii_exact(pension, prior, new_award), evidence)

law mmc_db_I_7_exact:
  for +expired: Bool
  for +participant: Bool
  for +recipient: Bool
  {A.check_mmc_db_I_7(expired, participant, recipient) == A.spec_mmc_db_I_7(expired, participant, recipient) : Bool}
def mmc_db_I_7_exact(expired, participant, recipient):
  match expired participant recipient:
    case True{} True{} True{}:
      {==}
    case True{} True{} False{}:
      {==}
    case True{} False{} True{}:
      {==}
    case True{} False{} False{}:
      {==}
    case False{} True{} True{}:
      {==}
    case False{} True{} False{}:
      {==}
    case False{} False{} True{}:
      {==}
    case False{} False{} False{}:
      {==}

law mmc_db_I_7_sound:
  for +expired: Bool
  for +participant: Bool
  for +recipient: Bool
  for evidence: {A.check_mmc_db_I_7(expired, participant, recipient) == True{} : Bool}
  {A.spec_mmc_db_I_7(expired, participant, recipient) == True{} : Bool}
def mmc_db_I_7_sound(expired, participant, recipient, evidence):
  transport(A.check_mmc_db_I_7(expired, participant, recipient), A.spec_mmc_db_I_7(expired, participant, recipient), True{}, mmc_db_I_7_exact(expired, participant, recipient), evidence)

law mmc_db_I_7_complete:
  for +expired: Bool
  for +participant: Bool
  for +recipient: Bool
  for evidence: {A.spec_mmc_db_I_7(expired, participant, recipient) == True{} : Bool}
  {A.check_mmc_db_I_7(expired, participant, recipient) == True{} : Bool}
def mmc_db_I_7_complete(expired, participant, recipient, evidence):
  transport(A.spec_mmc_db_I_7(expired, participant, recipient), A.check_mmc_db_I_7(expired, participant, recipient), True{}, Equal.sym(Bool, A.check_mmc_db_I_7(expired, participant, recipient), A.spec_mmc_db_I_7(expired, participant, recipient), mmc_db_I_7_exact(expired, participant, recipient)), evidence)

law mmc_db_I_7_refuted:
  for +expired: Bool
  for +participant: Bool
  for +recipient: Bool
  for evidence: {A.check_mmc_db_I_7(expired, participant, recipient) == False{} : Bool}
  {A.spec_mmc_db_I_7(expired, participant, recipient) == False{} : Bool}
def mmc_db_I_7_refuted(expired, participant, recipient, evidence):
  transport(A.check_mmc_db_I_7(expired, participant, recipient), A.spec_mmc_db_I_7(expired, participant, recipient), False{}, mmc_db_I_7_exact(expired, participant, recipient), evidence)

law mmc_db_II_3_election_exact:
  for +paperwork: Bool
  {A.check_mmc_db_II_3_election(paperwork) == A.spec_mmc_db_II_3_election(paperwork) : Bool}
def mmc_db_II_3_election_exact(paperwork):
  match paperwork:
    case True{}:
      {==}
    case False{}:
      {==}

law mmc_db_II_3_election_sound:
  for +paperwork: Bool
  for evidence: {A.check_mmc_db_II_3_election(paperwork) == True{} : Bool}
  {A.spec_mmc_db_II_3_election(paperwork) == True{} : Bool}
def mmc_db_II_3_election_sound(paperwork, evidence):
  transport(A.check_mmc_db_II_3_election(paperwork), A.spec_mmc_db_II_3_election(paperwork), True{}, mmc_db_II_3_election_exact(paperwork), evidence)

law mmc_db_II_3_election_complete:
  for +paperwork: Bool
  for evidence: {A.spec_mmc_db_II_3_election(paperwork) == True{} : Bool}
  {A.check_mmc_db_II_3_election(paperwork) == True{} : Bool}
def mmc_db_II_3_election_complete(paperwork, evidence):
  transport(A.spec_mmc_db_II_3_election(paperwork), A.check_mmc_db_II_3_election(paperwork), True{}, Equal.sym(Bool, A.check_mmc_db_II_3_election(paperwork), A.spec_mmc_db_II_3_election(paperwork), mmc_db_II_3_election_exact(paperwork)), evidence)

law mmc_db_II_3_election_refuted:
  for +paperwork: Bool
  for evidence: {A.check_mmc_db_II_3_election(paperwork) == False{} : Bool}
  {A.spec_mmc_db_II_3_election(paperwork) == False{} : Bool}
def mmc_db_II_3_election_refuted(paperwork, evidence):
  transport(A.check_mmc_db_II_3_election(paperwork), A.spec_mmc_db_II_3_election(paperwork), False{}, mmc_db_II_3_election_exact(paperwork), evidence)

# R1 AND R2 AND R3: acceptance is exactly the conjunction, never an unknown.
law selected_aggregate_iff:
  for r1: A.CheckResult
  for r2: A.CheckResult
  for r3: A.CheckResult
  {A.verdict_accepts(A.aggregate(r1, r2, r3)) == Bool.and(A.is_pass(r1), Bool.and(A.is_pass(r2), A.is_pass(r3))) : Bool}
def selected_aggregate_iff(r1, r2, r3):
  match r1 r2 r3:
    case A.RulePass{} A.RulePass{} A.RulePass{}:
      {==}
    case A.RulePass{} A.RulePass{} A.RuleFail{}:
      {==}
    case A.RulePass{} A.RulePass{} A.RuleUnknown{}:
      {==}
    case A.RulePass{} A.RuleFail{} A.RulePass{}:
      {==}
    case A.RulePass{} A.RuleFail{} A.RuleFail{}:
      {==}
    case A.RulePass{} A.RuleFail{} A.RuleUnknown{}:
      {==}
    case A.RulePass{} A.RuleUnknown{} A.RulePass{}:
      {==}
    case A.RulePass{} A.RuleUnknown{} A.RuleFail{}:
      {==}
    case A.RulePass{} A.RuleUnknown{} A.RuleUnknown{}:
      {==}
    case A.RuleFail{} A.RulePass{} A.RulePass{}:
      {==}
    case A.RuleFail{} A.RulePass{} A.RuleFail{}:
      {==}
    case A.RuleFail{} A.RulePass{} A.RuleUnknown{}:
      {==}
    case A.RuleFail{} A.RuleFail{} A.RulePass{}:
      {==}
    case A.RuleFail{} A.RuleFail{} A.RuleFail{}:
      {==}
    case A.RuleFail{} A.RuleFail{} A.RuleUnknown{}:
      {==}
    case A.RuleFail{} A.RuleUnknown{} A.RulePass{}:
      {==}
    case A.RuleFail{} A.RuleUnknown{} A.RuleFail{}:
      {==}
    case A.RuleFail{} A.RuleUnknown{} A.RuleUnknown{}:
      {==}
    case A.RuleUnknown{} A.RulePass{} A.RulePass{}:
      {==}
    case A.RuleUnknown{} A.RulePass{} A.RuleFail{}:
      {==}
    case A.RuleUnknown{} A.RulePass{} A.RuleUnknown{}:
      {==}
    case A.RuleUnknown{} A.RuleFail{} A.RulePass{}:
      {==}
    case A.RuleUnknown{} A.RuleFail{} A.RuleFail{}:
      {==}
    case A.RuleUnknown{} A.RuleFail{} A.RuleUnknown{}:
      {==}
    case A.RuleUnknown{} A.RuleUnknown{} A.RulePass{}:
      {==}
    case A.RuleUnknown{} A.RuleUnknown{} A.RuleFail{}:
      {==}
    case A.RuleUnknown{} A.RuleUnknown{} A.RuleUnknown{}:
      {==}

law selected_aggregate_booleans:
  for r1: Bool
  for r2: Bool
  for r3: Bool
  {A.verdict_accepts(A.aggregate(A.from_bool(r1), A.from_bool(r2), A.from_bool(r3))) == Bool.and(r1, Bool.and(r2, r3)) : Bool}
def selected_aggregate_booleans(r1, r2, r3):
  match r1 r2 r3:
    case True{} True{} True{}:
      {==}
    case True{} True{} False{}:
      {==}
    case True{} False{} True{}:
      {==}
    case True{} False{} False{}:
      {==}
    case False{} True{} True{}:
      {==}
    case False{} True{} False{}:
      {==}
    case False{} False{} True{}:
      {==}
    case False{} False{} False{}:
      {==}

# R1/R2/R3 conjunction for the ACTUAL validator, all known facts, no active appeal.
law selected_acceptance_iff:
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  for +expired: Bool
  for +participant: Bool
  for +recipient: Bool
  for +paperwork: Bool
  {A.accepted(A.validate(True{}, A.Facts{Some{pension}, Some{prior}, Some{expired}, Some{participant}, Some{recipient}, Some{paperwork}, Some{False{}}}, A.Candidate{Some{new_award}})) == A.spec_selected(pension, prior, new_award, expired, participant, recipient, paperwork) : Bool}
def selected_acceptance_iff(pension, prior, new_award, expired, participant, recipient, paperwork):
  %usc29_1056_d_3_D_iii_exact(pension, prior, new_award) : {A.accepted(A.validate(True{}, A.Facts{Some{pension}, Some{prior}, Some{expired}, Some{participant}, Some{recipient}, Some{paperwork}, Some{False{}}}, A.Candidate{Some{new_award}})) == Bool.and(_, Bool.and(A.spec_mmc_db_I_7(expired, participant, recipient), A.spec_mmc_db_II_3_election(paperwork))) : Bool}
  %mmc_db_I_7_exact(expired, participant, recipient) : {A.accepted(A.validate(True{}, A.Facts{Some{pension}, Some{prior}, Some{expired}, Some{participant}, Some{recipient}, Some{paperwork}, Some{False{}}}, A.Candidate{Some{new_award}})) == Bool.and(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(_, A.spec_mmc_db_II_3_election(paperwork))) : Bool}
  %mmc_db_II_3_election_exact(paperwork) : {A.accepted(A.validate(True{}, A.Facts{Some{pension}, Some{prior}, Some{expired}, Some{participant}, Some{recipient}, Some{paperwork}, Some{False{}}}, A.Candidate{Some{new_award}})) == Bool.and(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(A.check_mmc_db_I_7(expired, participant, recipient), _)) : Bool}
  selected_aggregate_booleans(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), A.check_mmc_db_I_7(expired, participant, recipient), A.check_mmc_db_II_3_election(paperwork))

law usc29_1056_d_3_D_iii_unknown_1:
  for x1: Maybe<&2, Nat>
  for x2: Maybe<&2, Nat>
  {A.observed_usc29_1056_d_3_D_iii(None{}, x1, x2) == A.RuleUnknown{} : A.CheckResult}
def usc29_1056_d_3_D_iii_unknown_1(x1, x2):
  match x1 x2:
    case None{} None{}:
      {==}
    case None{} Some{v1}:
      {==}
    case Some{v0} None{}:
      {==}
    case Some{v0} Some{v1}:
      {==}

law usc29_1056_d_3_D_iii_unknown_2:
  for x0: Maybe<&2, Nat>
  for x2: Maybe<&2, Nat>
  {A.observed_usc29_1056_d_3_D_iii(x0, None{}, x2) == A.RuleUnknown{} : A.CheckResult}
def usc29_1056_d_3_D_iii_unknown_2(x0, x2):
  match x0 x2:
    case None{} None{}:
      {==}
    case None{} Some{v1}:
      {==}
    case Some{v0} None{}:
      {==}
    case Some{v0} Some{v1}:
      {==}

law usc29_1056_d_3_D_iii_unknown_3:
  for x0: Maybe<&2, Nat>
  for x1: Maybe<&2, Nat>
  {A.observed_usc29_1056_d_3_D_iii(x0, x1, None{}) == A.RuleUnknown{} : A.CheckResult}
def usc29_1056_d_3_D_iii_unknown_3(x0, x1):
  match x0 x1:
    case None{} None{}:
      {==}
    case None{} Some{v1}:
      {==}
    case Some{v0} None{}:
      {==}
    case Some{v0} Some{v1}:
      {==}

law mmc_db_I_7_unknown_1:
  for x1: Maybe<&2, Bool>
  for x2: Maybe<&2, Bool>
  {A.observed_mmc_db_I_7(None{}, x1, x2) == A.RuleUnknown{} : A.CheckResult}
def mmc_db_I_7_unknown_1(x1, x2):
  match x1 x2:
    case None{} None{}:
      {==}
    case None{} Some{v1}:
      {==}
    case Some{v0} None{}:
      {==}
    case Some{v0} Some{v1}:
      {==}

law mmc_db_I_7_unknown_2:
  for x0: Maybe<&2, Bool>
  for x2: Maybe<&2, Bool>
  {A.observed_mmc_db_I_7(x0, None{}, x2) == A.RuleUnknown{} : A.CheckResult}
def mmc_db_I_7_unknown_2(x0, x2):
  match x0 x2:
    case None{} None{}:
      {==}
    case None{} Some{v1}:
      {==}
    case Some{v0} None{}:
      {==}
    case Some{v0} Some{v1}:
      {==}

law mmc_db_I_7_unknown_3:
  for x0: Maybe<&2, Bool>
  for x1: Maybe<&2, Bool>
  {A.observed_mmc_db_I_7(x0, x1, None{}) == A.RuleUnknown{} : A.CheckResult}
def mmc_db_I_7_unknown_3(x0, x1):
  match x0 x1:
    case None{} None{}:
      {==}
    case None{} Some{v1}:
      {==}
    case Some{v0} None{}:
      {==}
    case Some{v0} Some{v1}:
      {==}

law mmc_db_II_3_election_unknown_1:
  {A.observed_mmc_db_II_3_election(None{}) == A.RuleUnknown{} : A.CheckResult}
def mmc_db_II_3_election_unknown_1():
  {==}

law selected_R1_unknown_review:
  for r2: A.CheckResult
  for r3: A.CheckResult
  {A.aggregate(A.RuleUnknown{}, r2, r3) == A.Review{} : A.Verdict}
def selected_R1_unknown_review(r2, r3):
  match r2 r3:
    case A.RulePass{} A.RulePass{}:
      {==}
    case A.RulePass{} A.RuleFail{}:
      {==}
    case A.RulePass{} A.RuleUnknown{}:
      {==}
    case A.RuleFail{} A.RulePass{}:
      {==}
    case A.RuleFail{} A.RuleFail{}:
      {==}
    case A.RuleFail{} A.RuleUnknown{}:
      {==}
    case A.RuleUnknown{} A.RulePass{}:
      {==}
    case A.RuleUnknown{} A.RuleFail{}:
      {==}
    case A.RuleUnknown{} A.RuleUnknown{}:
      {==}

law selected_R2_unknown_review:
  for r1: A.CheckResult
  for r3: A.CheckResult
  {A.aggregate(r1, A.RuleUnknown{}, r3) == A.Review{} : A.Verdict}
def selected_R2_unknown_review(r1, r3):
  match r1 r3:
    case A.RulePass{} A.RulePass{}:
      {==}
    case A.RulePass{} A.RuleFail{}:
      {==}
    case A.RulePass{} A.RuleUnknown{}:
      {==}
    case A.RuleFail{} A.RulePass{}:
      {==}
    case A.RuleFail{} A.RuleFail{}:
      {==}
    case A.RuleFail{} A.RuleUnknown{}:
      {==}
    case A.RuleUnknown{} A.RulePass{}:
      {==}
    case A.RuleUnknown{} A.RuleFail{}:
      {==}
    case A.RuleUnknown{} A.RuleUnknown{}:
      {==}

law selected_R3_unknown_review:
  for r1: A.CheckResult
  for r2: A.CheckResult
  {A.aggregate(r1, r2, A.RuleUnknown{}) == A.Review{} : A.Verdict}
def selected_R3_unknown_review(r1, r2):
  match r1 r2:
    case A.RulePass{} A.RulePass{}:
      {==}
    case A.RulePass{} A.RuleFail{}:
      {==}
    case A.RulePass{} A.RuleUnknown{}:
      {==}
    case A.RuleFail{} A.RulePass{}:
      {==}
    case A.RuleFail{} A.RuleFail{}:
      {==}
    case A.RuleFail{} A.RuleUnknown{}:
      {==}
    case A.RuleUnknown{} A.RulePass{}:
      {==}
    case A.RuleUnknown{} A.RuleFail{}:
      {==}
    case A.RuleUnknown{} A.RuleUnknown{}:
      {==}

# R2 applicability guard; I.8 is unsupported, not an invented legal violation.
law selected_unsupported_profile_review:
  for appeal: Maybe<&2, Bool>
  for r1: A.CheckResult
  for r2: A.CheckResult
  for r3: A.CheckResult
  {A.accepted(A.finish(False{}, appeal, r1, r2, r3)) == False{} : Bool}
def selected_unsupported_profile_review(appeal, r1, r2, r3):
  {==}

# R2 applicability guard; I.8 is unsupported, not an invented legal violation.
law selected_active_appeal_review:
  for r1: A.CheckResult
  for r2: A.CheckResult
  for r3: A.CheckResult
  {A.accepted(A.finish(True{}, Some{True{}}, r1, r2, r3)) == False{} : Bool}
def selected_active_appeal_review(r1, r2, r3):
  {==}

# R2 applicability guard; I.8 is unsupported, not an invented legal violation.
law selected_unknown_appeal_review:
  for r1: A.CheckResult
  for r2: A.CheckResult
  for r3: A.CheckResult
  {A.accepted(A.finish(True{}, None{}, r1, r2, r3)) == False{} : Bool}
def selected_unknown_appeal_review(r1, r2, r3):
  {==}


# Acme payment extension: 29 USC 1056(d)(3)(A), PARTIAL, and fixed profile terms.
# Every amount is exact Nat; source/assumptions in examples/payments/CUSTOM_RULES.md.
def false_type(value: Bool) -> Type:
  match value:
    case False{}:
      Unit
    case True{}:
      Empty

def contradiction(e: {False{} == True{} : Bool}) -> Empty:
  %e : false_type(_)
  Unit{}

def absurd(-T: Type, e: Empty) -> T:
  match e:

def and_left(a: Bool, b: Bool, e: {Bool.and(a, b) == True{} : Bool}) -> {a == True{} : Bool}:
  match a b:
    case True{} True{}:
      {==}
    case True{} False{}:
      {==}
    case False{} True{}:
      absurd({False{} == True{} : Bool}, contradiction(e))
    case False{} False{}:
      absurd({False{} == True{} : Bool}, contradiction(e))

def and_right(a: Bool, b: Bool, e: {Bool.and(a, b) == True{} : Bool}) -> {b == True{} : Bool}:
  match a b:
    case True{} True{}:
      {==}
    case True{} False{}:
      e
    case False{} True{}:
      {==}
    case False{} False{}:
      e

def and_true(a: Bool, b: Bool, ea: {a == True{} : Bool}, eb: {b == True{} : Bool}) -> {Bool.and(a, b) == True{} : Bool}:
  match a b:
    case True{} True{}:
      {==}
    case True{} False{}:
      eb
    case False{} True{}:
      ea
    case False{} False{}:
      ea

def applies_true(applies: Bool, obligation: Bool, e: {obligation == True{} : Bool}) -> {A.applies_or_true(applies, obligation) == True{} : Bool}:
  match applies:
    case True{}:
      e
    case False{}:
      {==}

law usc29_1056_d_3_A_nat_equal_exact:
  for a: Nat
  for b: Nat
  {Nat.is_eq(a, b) == A.spec_nat_equal(a, b) : Bool}
def usc29_1056_d_3_A_nat_equal_exact(a, b):
  match a b:
    case 0n 0n:
      {==}
    case 0n 1n+b:
      {==}
    case 1n+a 0n:
      {==}
    case 1n+a 1n+b:
      usc29_1056_d_3_A_nat_equal_exact(a, b)

law usc29_1056_d_3_A_row_exact:
  for +kind: A.PaymentKind
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  for +row: A.StatePayment
  {A.check_payment_row(kind, pension, prior, new_award, row) == A.spec_payment_row(kind, pension, prior, new_award, row) : Bool}
def usc29_1056_d_3_A_row_exact(kind, pension, prior, new_award, row):
  match kind row:
    case A.PriorPayment{} A.StatePayment{state, m, p, n}:
      usc29_1056_d_3_A_nat_equal_exact(p, A.prior_due(prior, state))
    case A.NewPayment{} A.StatePayment{state, m, p, n}:
      usc29_1056_d_3_A_nat_equal_exact(n, A.new_due(new_award, state))
    case A.TotalPayment{} A.StatePayment{state, m, p, n}:
      usc29_1056_d_3_A_nat_equal_exact(Nat.add(m, Nat.add(p, n)), A.original_due(pension, state))

law usc29_1056_d_3_A_rows_exact:
  for +kind: A.PaymentKind
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  for +rows: List<&2, A.StatePayment>
  {A.check_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rows) == A.spec_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rows) : Bool}
def usc29_1056_d_3_A_rows_exact(kind, pension, prior, new_award, rows):
  match rows:
    case Nil{}:
      {==}
    case row <> rest:
      %usc29_1056_d_3_A_row_exact(kind, pension, prior, new_award, row) : {Bool.and(A.check_payment_row(kind, pension, prior, new_award, row), A.check_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rest)) == Bool.and(_, A.spec_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rest)) : Bool}
      %usc29_1056_d_3_A_rows_exact(kind, pension, prior, new_award, rest) : {Bool.and(A.check_payment_row(kind, pension, prior, new_award, row), A.check_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rest)) == Bool.and(A.check_payment_row(kind, pension, prior, new_award, row), _) : Bool}
      {==}

law usc29_1056_d_3_A_rows_sound:
  for +kind: A.PaymentKind
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  for +rows: List<&2, A.StatePayment>
  for e: {A.check_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rows) == True{} : Bool}
  {A.spec_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rows) == True{} : Bool}
def usc29_1056_d_3_A_rows_sound(kind, pension, prior, new_award, rows, e):
  transport(A.check_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rows), A.spec_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rows), True{}, usc29_1056_d_3_A_rows_exact(kind, pension, prior, new_award, rows), e)

law usc29_1056_d_3_A_rows_complete:
  for +kind: A.PaymentKind
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  for +rows: List<&2, A.StatePayment>
  for e: {A.spec_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rows) == True{} : Bool}
  {A.check_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rows) == True{} : Bool}
def usc29_1056_d_3_A_rows_complete(kind, pension, prior, new_award, rows, e):
  transport(A.spec_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rows), A.check_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rows), True{}, Equal.sym(Bool, A.check_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rows), A.spec_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rows), usc29_1056_d_3_A_rows_exact(kind, pension, prior, new_award, rows)), e)

law usc29_1056_d_3_A_rows_refuted:
  for +kind: A.PaymentKind
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  for +rows: List<&2, A.StatePayment>
  for e: {A.check_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rows) == False{} : Bool}
  {A.spec_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rows) == False{} : Bool}
def usc29_1056_d_3_A_rows_refuted(kind, pension, prior, new_award, rows, e):
  transport(A.check_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rows), A.spec_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rows), False{}, usc29_1056_d_3_A_rows_exact(kind, pension, prior, new_award, rows), e)

law usc29_1056_d_3_A_rows_at_sound:
  for +kind: A.PaymentKind
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  for +rows: List<&2, A.StatePayment>
  for +state: A.LifeState
  for +e: {A.spec_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rows) == True{} : Bool}
  {A.spec_usc29_1056_d_3_A_rows_at(kind, pension, prior, new_award, rows, state) == True{} : Bool}
def usc29_1056_d_3_A_rows_at_sound(kind, pension, prior, new_award, rows, state, e):
  match rows:
    case Nil{}:
      {==}
    case A.StatePayment{+row_state, +m, +p, +n} <> +rest:
      and_true(A.applies_or_true(A.life_equal(row_state, state), A.spec_payment_row(kind, pension, prior, new_award, A.StatePayment{row_state, m, p, n})), A.spec_usc29_1056_d_3_A_rows_at(kind, pension, prior, new_award, rest, state), applies_true(A.life_equal(row_state, state), A.spec_payment_row(kind, pension, prior, new_award, A.StatePayment{row_state, m, p, n}), and_left(A.spec_payment_row(kind, pension, prior, new_award, A.StatePayment{row_state, m, p, n}), A.spec_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rest), e)), usc29_1056_d_3_A_rows_at_sound(kind, pension, prior, new_award, rest, state, and_right(A.spec_payment_row(kind, pension, prior, new_award, A.StatePayment{row_state, m, p, n}), A.spec_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, rest), e)))

law acme_life_enumeration_once:
  for state: A.LifeState
  {A.life_count(A.all_life_states(), state) == 1n : Nat}
def acme_life_enumeration_once(state):
  match state:
    case A.Lives111{}:
      {==}
    case A.Lives110{}:
      {==}
    case A.Lives101{}:
      {==}
    case A.Lives100{}:
      {==}
    case A.Lives011{}:
      {==}
    case A.Lives010{}:
      {==}
    case A.Lives001{}:
      {==}
    case A.Lives000{}:
      {==}

law acme_life_flags_exhaustive:
  for member: Bool
  for prior: Bool
  for new_payee: Bool
  {A.life_count(A.all_life_states(), A.life_state(member, prior, new_payee)) == 1n : Nat}
def acme_life_flags_exhaustive(member, prior, new_payee):
  match member prior new_payee:
    case True{} True{} True{}:
      {==}
    case True{} True{} False{}:
      {==}
    case True{} False{} True{}:
      {==}
    case True{} False{} False{}:
      {==}
    case False{} True{} True{}:
      {==}
    case False{} True{} False{}:
      {==}
    case False{} False{} True{}:
      {==}
    case False{} False{} False{}:
      {==}

law acme_state_table_complete_unique:
  for +rows: List<&2, A.StatePayment>
  for state: A.LifeState
  for e: {A.valid_state_table(rows) == True{} : Bool}
  {Nat.is_eq(A.state_count(rows, state), 1n) == True{} : Bool}
def acme_state_table_complete_unique(rows, state, e):
  match state:
    case A.Lives111{}:
      and_left(Nat.is_eq(A.state_count(rows, A.Lives111{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives110{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))))))), e)
    case A.Lives110{}:
      and_left(Nat.is_eq(A.state_count(rows, A.Lives110{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n)))))), and_right(Nat.is_eq(A.state_count(rows, A.Lives111{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives110{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))))))), e))
    case A.Lives101{}:
      and_left(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))))), and_right(Nat.is_eq(A.state_count(rows, A.Lives110{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n)))))), and_right(Nat.is_eq(A.state_count(rows, A.Lives111{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives110{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))))))), e)))
    case A.Lives100{}:
      and_left(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n)))), and_right(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))))), and_right(Nat.is_eq(A.state_count(rows, A.Lives110{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n)))))), and_right(Nat.is_eq(A.state_count(rows, A.Lives111{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives110{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))))))), e))))
    case A.Lives011{}:
      and_left(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))), and_right(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n)))), and_right(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))))), and_right(Nat.is_eq(A.state_count(rows, A.Lives110{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n)))))), and_right(Nat.is_eq(A.state_count(rows, A.Lives111{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives110{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))))))), e)))))
    case A.Lives010{}:
      and_left(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n)), and_right(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))), and_right(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n)))), and_right(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))))), and_right(Nat.is_eq(A.state_count(rows, A.Lives110{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n)))))), and_right(Nat.is_eq(A.state_count(rows, A.Lives111{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives110{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))))))), e))))))
    case A.Lives001{}:
      and_left(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n), and_right(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n)), and_right(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))), and_right(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n)))), and_right(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))))), and_right(Nat.is_eq(A.state_count(rows, A.Lives110{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n)))))), and_right(Nat.is_eq(A.state_count(rows, A.Lives111{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives110{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))))))), e)))))))
    case A.Lives000{}:
      and_right(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n), and_right(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n)), and_right(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))), and_right(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n)))), and_right(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))))), and_right(Nat.is_eq(A.state_count(rows, A.Lives110{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n)))))), and_right(Nat.is_eq(A.state_count(rows, A.Lives111{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives110{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives101{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives100{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives011{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives010{}), 1n), Bool.and(Nat.is_eq(A.state_count(rows, A.Lives001{}), 1n), Nat.is_eq(A.state_count(rows, A.Lives000{}), 1n))))))), e)))))))

def table_period_count(before_start: Bool, +before: List<&2, A.StatePayment>, +after: List<&2, A.StatePayment>, state: A.LifeState, eb: {A.valid_state_table(before) == True{} : Bool}, ea: {A.valid_state_table(after) == True{} : Bool}) -> {Nat.is_eq(A.state_count(A.period_table(before_start, before, after), state), 1n) == True{} : Bool}:
  match before_start:
    case True{}:
      acme_state_table_complete_unique(before, state, eb)
    case False{}:
      acme_state_table_complete_unique(after, state, ea)

law acme_tables_cover_every_period:
  for -pension: Nat
  for -prior: Nat
  for -new_award: Nat
  for +start: Nat
  for +before: List<&2, A.StatePayment>
  for +after: List<&2, A.StatePayment>
  for +period: Nat
  for +state: A.LifeState
  for eb: {A.valid_state_table(before) == True{} : Bool}
  for ea: {A.valid_state_table(after) == True{} : Bool}
  {Nat.is_eq(A.period_state_count(period, A.PaymentInput{pension, prior, new_award, start, before, after}, state), 1n) == True{} : Bool}
def acme_tables_cover_every_period(pension, prior, new_award, start, before, after, period, state, eb, ea):
  table_period_count(Nat.is_lt(period, start), before, after, state, eb, ea)

def rows_period_sound(before_start: Bool, +kind: A.PaymentKind, +pension: Nat, +prior: Nat, +new_award: Nat, +before: List<&2, A.StatePayment>, +after: List<&2, A.StatePayment>, +state: A.LifeState, eb: {A.check_usc29_1056_d_3_A_rows(kind, pension, prior, 0n, before) == True{} : Bool}, ea: {A.check_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, after) == True{} : Bool}) -> {A.spec_usc29_1056_d_3_A_rows_at(kind, pension, prior, A.period_award(before_start, new_award), A.period_table(before_start, before, after), state) == True{} : Bool}:
  match before_start:
    case True{}:
      usc29_1056_d_3_A_rows_at_sound(kind, pension, prior, 0n, before, state, usc29_1056_d_3_A_rows_sound(kind, pension, prior, 0n, before, eb))
    case False{}:
      usc29_1056_d_3_A_rows_at_sound(kind, pension, prior, new_award, after, state, usc29_1056_d_3_A_rows_sound(kind, pension, prior, new_award, after, ea))

law usc29_1056_d_3_A_every_period:
  for +kind: A.PaymentKind
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  for +start: Nat
  for +before: List<&2, A.StatePayment>
  for +after: List<&2, A.StatePayment>
  for +period: Nat
  for +state: A.LifeState
  for eb: {A.check_usc29_1056_d_3_A_rows(kind, pension, prior, 0n, before) == True{} : Bool}
  for ea: {A.check_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, after) == True{} : Bool}
  {A.spec_usc29_1056_d_3_A_period(kind, period, A.PaymentInput{pension, prior, new_award, start, before, after}, state) == True{} : Bool}
def usc29_1056_d_3_A_every_period(kind, pension, prior, new_award, start, before, after, period, state, eb, ea):
  rows_period_sound(Nat.is_lt(period, start), kind, pension, prior, new_award, before, after, state, eb, ea)

law acme_payment_assemble_iff:
  for capacity: Bool
  for prior: Bool
  for new_payee: Bool
  for total: Bool
  for states: Bool
  {A.payment_accepts(A.payment_assemble(capacity, prior, new_payee, total, states)) == Bool.and(capacity, Bool.and(prior, Bool.and(new_payee, Bool.and(total, states)))) : Bool}
def acme_payment_assemble_iff(capacity, prior, new_payee, total, states):
  match capacity prior new_payee total states:
    case True{} True{} True{} True{} True{}:
      {==}
    case True{} True{} True{} True{} False{}:
      {==}
    case True{} True{} True{} False{} True{}:
      {==}
    case True{} True{} True{} False{} False{}:
      {==}
    case True{} True{} False{} True{} True{}:
      {==}
    case True{} True{} False{} True{} False{}:
      {==}
    case True{} True{} False{} False{} True{}:
      {==}
    case True{} True{} False{} False{} False{}:
      {==}
    case True{} False{} True{} True{} True{}:
      {==}
    case True{} False{} True{} True{} False{}:
      {==}
    case True{} False{} True{} False{} True{}:
      {==}
    case True{} False{} True{} False{} False{}:
      {==}
    case True{} False{} False{} True{} True{}:
      {==}
    case True{} False{} False{} True{} False{}:
      {==}
    case True{} False{} False{} False{} True{}:
      {==}
    case True{} False{} False{} False{} False{}:
      {==}
    case False{} True{} True{} True{} True{}:
      {==}
    case False{} True{} True{} True{} False{}:
      {==}
    case False{} True{} True{} False{} True{}:
      {==}
    case False{} True{} True{} False{} False{}:
      {==}
    case False{} True{} False{} True{} True{}:
      {==}
    case False{} True{} False{} True{} False{}:
      {==}
    case False{} True{} False{} False{} True{}:
      {==}
    case False{} True{} False{} False{} False{}:
      {==}
    case False{} False{} True{} True{} True{}:
      {==}
    case False{} False{} True{} True{} False{}:
      {==}
    case False{} False{} True{} False{} True{}:
      {==}
    case False{} False{} True{} False{} False{}:
      {==}
    case False{} False{} False{} True{} True{}:
      {==}
    case False{} False{} False{} True{} False{}:
      {==}
    case False{} False{} False{} False{} True{}:
      {==}
    case False{} False{} False{} False{} False{}:
      {==}

law acme_payment_validator_iff:
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  for +start: Nat
  for +before: List<&2, A.StatePayment>
  for +after: List<&2, A.StatePayment>
  {A.payment_accepts(A.validate_payments(True{}, Some{A.PaymentInput{pension, prior, new_award, start, before, after}})) == Bool.and(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)))))) : Bool}
def acme_payment_validator_iff(pension, prior, new_award, start, before, after):
  acme_payment_assemble_iff(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)))

def selected_period_from_checks(+pension: Nat, +prior: Nat, +new_award: Nat, +start: Nat, +before: List<&2, A.StatePayment>, +after: List<&2, A.StatePayment>, kind: A.PaymentKind, +period: Nat, +state: A.LifeState, +e: {Bool.and(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)))))) == True{} : Bool}) -> {A.spec_usc29_1056_d_3_A_period(kind, period, A.PaymentInput{pension, prior, new_award, start, before, after}, state) == True{} : Bool}:
  match kind:
    case A.PriorPayment{}:
      usc29_1056_d_3_A_every_period(A.PriorPayment{}, pension, prior, new_award, start, before, after, period, state, and_left(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after), and_left(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)))), and_right(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))))), e))), and_right(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after), and_left(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)))), and_right(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))))), e))))
    case A.NewPayment{}:
      usc29_1056_d_3_A_every_period(A.NewPayment{}, pension, prior, new_award, start, before, after, period, state, and_left(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after), and_left(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))), and_right(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)))), and_right(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))))), e)))), and_right(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after), and_left(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))), and_right(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)))), and_right(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))))), e)))))
    case A.TotalPayment{}:
      usc29_1056_d_3_A_every_period(A.TotalPayment{}, pension, prior, new_award, start, before, after, period, state, and_left(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after), and_left(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)), and_right(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))), and_right(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)))), and_right(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))))), e))))), and_right(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after), and_left(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)), and_right(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))), and_right(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)))), and_right(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))))), e))))))

law usc29_1056_d_3_A_accepted_all_periods:
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  for +start: Nat
  for +before: List<&2, A.StatePayment>
  for +after: List<&2, A.StatePayment>
  for +kind: A.PaymentKind
  for +period: Nat
  for +state: A.LifeState
  for +accepted: {A.payment_accepts(A.validate_payments(True{}, Some{A.PaymentInput{pension, prior, new_award, start, before, after}})) == True{} : Bool}
  {A.spec_usc29_1056_d_3_A_period(kind, period, A.PaymentInput{pension, prior, new_award, start, before, after}, state) == True{} : Bool}
def usc29_1056_d_3_A_accepted_all_periods(pension, prior, new_award, start, before, after, kind, period, state, accepted):
  selected_period_from_checks(pension, prior, new_award, start, before, after, kind, period, state, transport(A.payment_accepts(A.validate_payments(True{}, Some{A.PaymentInput{pension, prior, new_award, start, before, after}})), Bool.and(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)))))), True{}, acme_payment_validator_iff(pension, prior, new_award, start, before, after), accepted))

law acme_accepted_complete_unique_all_periods:
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  for +start: Nat
  for +before: List<&2, A.StatePayment>
  for +after: List<&2, A.StatePayment>
  for +period: Nat
  for +state: A.LifeState
  for +accepted: {A.payment_accepts(A.validate_payments(True{}, Some{A.PaymentInput{pension, prior, new_award, start, before, after}})) == True{} : Bool}
  {Nat.is_eq(A.period_state_count(period, A.PaymentInput{pension, prior, new_award, start, before, after}, state), 1n) == True{} : Bool}
def acme_accepted_complete_unique_all_periods(pension, prior, new_award, start, before, after, period, state, accepted):
  +e = transport(A.payment_accepts(A.validate_payments(True{}, Some{A.PaymentInput{pension, prior, new_award, start, before, after}})), Bool.and(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)))))), True{}, acme_payment_validator_iff(pension, prior, new_award, start, before, after), accepted)
  acme_tables_cover_every_period(pension, prior, new_award, start, before, after, period, state, and_left(A.valid_state_table(before), A.valid_state_table(after), and_right(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)), and_right(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))), and_right(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)))), and_right(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))))), e))))), and_right(A.valid_state_table(before), A.valid_state_table(after), and_right(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)), and_right(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))), and_right(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)))), and_right(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))))), e))))))


# R1 and 29 USC 1056(d)(3)(A): full semantic equivalence for the actual validator.
def and_equal(-a: Bool, -b: Bool, -c: Bool, -d: Bool, ea: {a == c : Bool}, eb: {b == d : Bool}) -> {Bool.and(a, b) == Bool.and(c, d) : Bool}:
  %eb : {Bool.and(a, b) == Bool.and(c, _) : Bool}
  %ea : {Bool.and(a, b) == Bool.and(_, b) : Bool}
  {==}

law usc29_1056_d_3_A_pair_exact:
  for +kind: A.PaymentKind
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  for +before: List<&2, A.StatePayment>
  for +after: List<&2, A.StatePayment>
  {Bool.and(A.check_usc29_1056_d_3_A_rows(kind, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, after)) == Bool.and(A.spec_usc29_1056_d_3_A_rows(kind, pension, prior, 0n, before), A.spec_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, after)) : Bool}
def usc29_1056_d_3_A_pair_exact(kind, pension, prior, new_award, before, after):
  and_equal(A.check_usc29_1056_d_3_A_rows(kind, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, after), A.spec_usc29_1056_d_3_A_rows(kind, pension, prior, 0n, before), A.spec_usc29_1056_d_3_A_rows(kind, pension, prior, new_award, after), usc29_1056_d_3_A_rows_exact(kind, pension, prior, 0n, before), usc29_1056_d_3_A_rows_exact(kind, pension, prior, new_award, after))

law acme_payment_semantic_acceptance_iff:
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  for +start: Nat
  for +before: List<&2, A.StatePayment>
  for +after: List<&2, A.StatePayment>
  {A.payment_accepts(A.validate_payments(True{}, Some{A.PaymentInput{pension, prior, new_award, start, before, after}})) == A.spec_acme_payments(pension, prior, new_award, before, after) : Bool}
def acme_payment_semantic_acceptance_iff(pension, prior, new_award, start, before, after):
  Equal.trans(Bool, A.payment_accepts(A.validate_payments(True{}, Some{A.PaymentInput{pension, prior, new_award, start, before, after}})), Bool.and(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)))))), A.spec_acme_payments(pension, prior, new_award, before, after), acme_payment_validator_iff(pension, prior, new_award, start, before, after), and_equal(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))))), A.spec_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(A.spec_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.spec_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.spec_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.spec_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.spec_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.spec_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))))), usc29_1056_d_3_D_iii_exact(pension, prior, new_award), and_equal(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)))), Bool.and(A.spec_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.spec_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.spec_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.spec_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.spec_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.spec_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)))), usc29_1056_d_3_A_pair_exact(A.PriorPayment{}, pension, prior, new_award, before, after), and_equal(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))), Bool.and(A.spec_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.spec_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.spec_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.spec_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))), usc29_1056_d_3_A_pair_exact(A.NewPayment{}, pension, prior, new_award, before, after), and_equal(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)), Bool.and(A.spec_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.spec_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)), usc29_1056_d_3_A_pair_exact(A.TotalPayment{}, pension, prior, new_award, before, after), {==})))))

law acme_accepted_prior_capacity:
  for +pension: Nat
  for +prior: Nat
  for +new_award: Nat
  for +start: Nat
  for +before: List<&2, A.StatePayment>
  for +after: List<&2, A.StatePayment>
  for accepted: {A.payment_accepts(A.validate_payments(True{}, Some{A.PaymentInput{pension, prior, new_award, start, before, after}})) == True{} : Bool}
  {A.spec_usc29_1056_d_3_D_iii(pension, prior, new_award) == True{} : Bool}
def acme_accepted_prior_capacity(pension, prior, new_award, start, before, after, accepted):
  usc29_1056_d_3_D_iii_sound(pension, prior, new_award, and_left(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after))))), transport(A.payment_accepts(A.validate_payments(True{}, Some{A.PaymentInput{pension, prior, new_award, start, before, after}})), Bool.and(A.check_usc29_1056_d_3_D_iii(pension, prior, new_award), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.PriorPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.NewPayment{}, pension, prior, new_award, after)), Bool.and(Bool.and(A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, 0n, before), A.check_usc29_1056_d_3_A_rows(A.TotalPayment{}, pension, prior, new_award, after)), Bool.and(A.valid_state_table(before), A.valid_state_table(after)))))), True{}, acme_payment_validator_iff(pension, prior, new_award, start, before, after), accepted)))

# Unknown/unsupported input cannot produce acceptance (model boundary, no legal violation).
law acme_unknown_input_no_pass:
  for profile: Bool
  {A.payment_accepts(A.validate_payments(profile, None{})) == False{} : Bool}
def acme_unknown_input_no_pass(profile):
  match profile:
    case True{}:
      {==}
    case False{}:
      {==}

law acme_unsupported_profile_no_pass:
  for input: Maybe<&2, A.PaymentInput>
  {A.payment_accepts(A.validate_payments(False{}, input)) == False{} : Bool}
def acme_unsupported_profile_no_pass(input):
  {==}


# Fixed fictional Acme terms from human/INPUT-OUTPUT.md, not universal legal rules.
law acme_original_entitlement_by_life_flags:
  for +amount: Nat
  for member: Bool
  for prior: Bool
  for new_payee: Bool
  {A.original_due(amount, A.life_state(member, prior, new_payee)) == Bool.pick(Nat, member, amount, 0n) : Nat}
def acme_original_entitlement_by_life_flags(amount, member, prior, new_payee):
  match member prior new_payee:
    case True{} True{} True{}:
      {==}
    case True{} True{} False{}:
      {==}
    case True{} False{} True{}:
      {==}
    case True{} False{} False{}:
      {==}
    case False{} True{} True{}:
      {==}
    case False{} True{} False{}:
      {==}
    case False{} False{} True{}:
      {==}
    case False{} False{} False{}:
      {==}

law acme_prior_entitlement_by_life_flags:
  for +amount: Nat
  for member: Bool
  for prior: Bool
  for new_payee: Bool
  {A.prior_due(amount, A.life_state(member, prior, new_payee)) == Bool.pick(Nat, Bool.and(member, prior), amount, 0n) : Nat}
def acme_prior_entitlement_by_life_flags(amount, member, prior, new_payee):
  match member prior new_payee:
    case True{} True{} True{}:
      {==}
    case True{} True{} False{}:
      {==}
    case True{} False{} True{}:
      {==}
    case True{} False{} False{}:
      {==}
    case False{} True{} True{}:
      {==}
    case False{} True{} False{}:
      {==}
    case False{} False{} True{}:
      {==}
    case False{} False{} False{}:
      {==}

law acme_new_entitlement_by_life_flags:
  for +amount: Nat
  for member: Bool
  for prior: Bool
  for new_payee: Bool
  {A.new_due(amount, A.life_state(member, prior, new_payee)) == Bool.pick(Nat, Bool.and(member, new_payee), amount, 0n) : Nat}
def acme_new_entitlement_by_life_flags(amount, member, prior, new_payee):
  match member prior new_payee:
    case True{} True{} True{}:
      {==}
    case True{} True{} False{}:
      {==}
    case True{} False{} True{}:
      {==}
    case True{} False{} False{}:
      {==}
    case False{} True{} True{}:
      {==}
    case False{} True{} False{}:
      {==}
    case False{} False{} True{}:
      {==}
    case False{} False{} False{}:
      {==}


# OPS category S1: all typed schedules appear exactly once; no candidate is omitted.
law ops_category_cardinality:
  {List.length(&2, A.OpsPlan, A.ops_all_plans()) == 48n : Nat}
def ops_category_cardinality():
  {==}

law ops_category_complete_unique:
  for candidate: A.OpsPlan
  {A.ops_plan_count(A.ops_all_plans(), candidate) == 1n : Nat}
def ops_category_complete_unique(candidate):
  match candidate:
    case A.OpsPlan{A.OpsOrderABC{}, False{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderABC{}, False{}, False{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderABC{}, False{}, True{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderABC{}, False{}, True{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderABC{}, True{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderABC{}, True{}, False{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderABC{}, True{}, True{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderABC{}, True{}, True{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderACB{}, False{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderACB{}, False{}, False{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderACB{}, False{}, True{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderACB{}, False{}, True{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderACB{}, True{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderACB{}, True{}, False{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderACB{}, True{}, True{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderACB{}, True{}, True{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBAC{}, False{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBAC{}, False{}, False{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBAC{}, False{}, True{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBAC{}, False{}, True{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBAC{}, True{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBAC{}, True{}, False{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBAC{}, True{}, True{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBAC{}, True{}, True{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBCA{}, False{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBCA{}, False{}, False{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBCA{}, False{}, True{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBCA{}, False{}, True{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBCA{}, True{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBCA{}, True{}, False{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBCA{}, True{}, True{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderBCA{}, True{}, True{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCAB{}, False{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCAB{}, False{}, False{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCAB{}, False{}, True{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCAB{}, False{}, True{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCAB{}, True{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCAB{}, True{}, False{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCAB{}, True{}, True{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCAB{}, True{}, True{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCBA{}, False{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCBA{}, False{}, False{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCBA{}, False{}, True{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCBA{}, False{}, True{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCBA{}, True{}, False{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCBA{}, True{}, False{}, True{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCBA{}, True{}, True{}, False{}}:
      {==}
    case A.OpsPlan{A.OpsOrderCBA{}, True{}, True{}, True{}}:
      {==}

law ops_unknown_or_failed_common_blocks_solver:
  for +scenario: A.OpsCase
  for e: {A.ops_common_ready(scenario) == False{} : Bool}
  {A.ops_optimize(scenario) == None{} : Maybe<&2, A.OpsPlan>}
def ops_unknown_or_failed_common_blocks_solver(scenario, e):
  %e : {A.ops_optimize(scenario) == A.ops_search_ready(_, scenario) : Maybe<&2, A.OpsPlan>}
  {==}

law ops_profit_requires_funding:
  for +scenario: A.OpsCase
  for +candidate: A.OpsPlan
  for e: {A.ops_funded(scenario, candidate) == False{} : Bool}
  {A.ops_profit(scenario, candidate) == None{} : Maybe<&2, Nat>}
def ops_profit_requires_funding(scenario, candidate, e):
  %e : {A.ops_profit(scenario, candidate) == A.ops_profit_guard(_, A.ops_revenue(scenario), A.ops_cost(scenario, candidate)) : Maybe<&2, Nat>}
  {==}


# Equivalent scalar assertion avoids a large nested-Nat conversion in Bend 2.0.40.
# These reflection laws preserve the original "Some exact amount" meaning.
law ops_nat_equality_sound:
  for +a: Nat
  for +b: Nat
  for e: {Nat.is_eq(a, b) == True{} : Bool}
  {a == b : Nat}
def ops_nat_equality_sound(a, b, e):
  match a b:
    case 0n 0n:
      {==}
    case 0n 1n+bp:
      absurd({0n == 1n+bp : Nat}, contradiction(e))
    case 1n+ap 0n:
      absurd({1n+ap == 0n : Nat}, contradiction(e))
    case 1n+ap 1n+bp:
      %ops_nat_equality_sound(ap, bp, e) : {1n+ap == 1n+_ : Nat}
      {==}

law ops_nat_equality_refl:
  for a: Nat
  {Nat.is_eq(a, a) == True{} : Bool}
def ops_nat_equality_refl(a):
  match a:
    case 0n:
      {==}
    case 1n+p:
      ops_nat_equality_refl(p)

law ops_profit_equals_sound:
  for +value: Maybe<&2, Nat>
  for +expected: Nat
  for e: {A.ops_profit_equals(value, expected) == True{} : Bool}
  {value == Some{expected} : Maybe<&2, Nat>}
def ops_profit_equals_sound(value, expected, e):
  match value:
    case None{}:
      absurd({None{} == Some{expected} : Maybe<&2, Nat>}, contradiction(e))
    case Some{actual}:
      %ops_nat_equality_sound(actual, expected, e) : {Some{actual} == Some{_} : Maybe<&2, Nat>}
      {==}

law ops_profit_equals_complete:
  for +value: Maybe<&2, Nat>
  for +expected: Nat
  for e: {value == Some{expected} : Maybe<&2, Nat>}
  {A.ops_profit_equals(value, expected) == True{} : Bool}
def ops_profit_equals_complete(value, expected, e):
  %Equal.sym(Maybe<&2, Nat>, value, Some{expected}, e) : {A.ops_profit_equals(_, expected) == True{} : Bool}
  ops_nat_equality_refl(expected)
