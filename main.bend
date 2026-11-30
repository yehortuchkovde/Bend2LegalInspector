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
