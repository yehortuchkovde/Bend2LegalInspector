import Base
import ./main.bend as A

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

