# Formalise the fixed federal QDRO subset

## Deliverable and fixed sources

Implement paragraph-named executable checks **and universal Bend2 laws about those checks**. Concrete example tests alone are insufficient. These are instructions; the repository's existing illustrative proofs implement none of this legal specification.

Rule-set ID: **`US_ERISA_QDRO_2026_11_30_V1`**. Its inventory is:

1. **29 USC §1056(d)(3)(A)–(N)**, including every nested clause. [Current OLRC text](https://uscode.house.gov/us/usc/119-118/t29/s1056/) retrieved 30 November 2026 displayed text through Public Law 119-120, 7 October 2026. [Fixed 2024 codified PDF](https://www.govinfo.gov/content/pkg/USCODE-2024-title29/pdf/USCODE-2024-title29-chap18-subchapI-subtitleB-part2-sec1056.pdf), printed pp.432–434, supplies an archived comparison. Reconcile any difference before coding; do not silently substitute another edition.
2. **29 CFR §2530.206(a)–(d)**: [eCFR](https://www.ecfr.gov/current/title-29/section-2530.206), retrieved 30 November 2026; page displayed currency through 24 November 2026. Include (b)(1), (c)(1), (d)(1) and the nine examples in (b)(2), (c)(2), (d)(2).
3. Interpretation reference: [DOL Chapter 2](https://www.dol.gov/agencies/ebsa/about-ebsa/our-activities/resource-center/publications/qdros-chapter-2), especially Q2-8–Q2-14. Treat guidance as guidance, separately from statutory text.

At implementation start, save source copies plus retrieval date, publisher version and SHA-256 in a source manifest. The identifier above fixes this specification's selected provisions and reviewed versions; it is **not** evidence that later-fetched bytes are identical. Flag source changes, effective-date uncertainty and new interpretations before reusing a previous certificate.

[26 USC §414(p)](https://uscode.house.gov/us/usc/119-118/t26/s414/) is a parallel cross-check, not an automatically certified second body of law. §1055, tax treatment, other ERISA duties and State/Tribal domestic-relations law are dependencies or exclusions until separately inventoried and implemented.

## Model and universal claims

Start with the exact four-sheet contract in [human/INPUT-OUTPUT.md](../human/INPUT-OUTPUT.md). Use immutable reference facts and a separately supplied draft/payment table. The supported model has fixed monthly cents, one member, one unchanged prior award and one new award. Model all eight life states and both periods before/from the new start. Calendar/format restrictions in the template are **product boundaries**, not additional federal law.

For every source check `check_<citation>`:

- Define an independently understandable `spec_<citation>` from the source, not as “the checker returns true”. Distinguish model applicability, unresolved evidence and a proved violation.
- Prove, universally over model inputs/candidates, that support implies the source predicate and refutation implies a real counterexample within the stated domain. Prove completeness within the fully decidable supported domain where possible; an always-unknown validator must not count as success.
- Prove the aggregator cannot produce `PASS_SELECTED` with an unresolved required check. Prove its certificate concerns the actual parsed tables, selected profile and rule-set versions, not a reconstructed or corrected candidate.
- Prove state enumeration is exhaustive and the constant-payment representation covers every supported future payment, rather than proving only the displayed example amounts.

Use `Nat` cents with checked conversion and bounded-machine arithmetic only when range/overflow safety is proved. Do not hide overspending with saturating subtraction. Date arithmetic must specify calendar, receipt event, boundary convention and units; an arbitrary configured deadline cannot prove “reasonable” or “prompt”.

## Citation-to-function contract

Prefix names with `check_usc29_1056_d_3_`. The suffixes below identify exact source units. Write paired laws named `usc29_1056_d_3_<suffix>_sound` and fixtures `test_usc29_1056_d_3_<suffix>_<scenario>`. Split atomic helpers with descriptive suffixes; retain a paragraph-level check/coverage record.

**Initial status: all executable targets below are `UNIMPLEMENTED`.** Context rows are not client compliance checks. The target column describes required semantics, not accomplished coverage.

| Suffix/source unit | Formal target or explicit limitation |
| --- | --- |
| `A` | Actual payments implement every applicable qualified order and the remaining supplied entitlement. For a draft, prove conditional implementability, not that it is already qualified. |
| `B_i_I`, `B_i_II` | Recognised/assigned right and composition of the content/prohibition requirements. Do not define complete legal qualification as this prototype's reduced checklist. |
| `B_ii_I`, `B_ii_II` | Purpose/recipient categories; source order under State/Tribal domestic-relations law. Input classification is assumed evidence, not proof of court jurisdiction or correct application of that law. |
| `C_i` | Participant/each recipient identity and required address information resolved, including obtainable supplementation. Nonempty strings alone do not prove clear identification. |
| `C_ii` | Determinable allocation. Initially fixed monthly amounts only; percentage, coverture and other formulas remain uncovered until modelled. |
| `C_iii` | Specified payment count/period; initially start plus explicit life conditions. Other durations require extension. |
| `C_iv` | Every affected plan identifiable and reconciled with the selected profile, not merely an exact string comparison. |
| `D_i` | Requested form/options permitted by the actual profile, considering statutory exceptions. A ban on every independent recipient lifetime is not a universal legal rule. |
| `D_ii` | No increased actuarial value. For unchanged payment dates/life basis, prove the fixed-stream bound. This is a restricted sufficient argument, not a general annuity valuation engine. |
| `D_iii` | New assignment fits outside unchanged prior protected assignments for every relevant state/period. In the fixed model: `new_entitlement + prior_entitlement <= original_entitlement`; check actual prior payments separately under `A`. Lawful revision of a prior order needs another model. |
| `E_i_I`–`E_i_III`, `E_ii_I`–`E_ii_II` | Future extension: earliest-age calculation, accrued value, subsidy exclusion, permitted form and subsequent-spouse restriction. Include the interest-rate sentence after (E)(i)(III). No blanket rejection of legally permitted early payment. |
| `F_i`, `F_ii` | Future extension: former-spouse survivor treatment and marriage-duration condition, with §1055 dependencies. Waiver validity is not proved by an entered confirmation flag. |
| `G_i_I`, `G_i_II` | Receipt/procedure notices and determination/decision notices. Prove recorded events; prudence and reasonable/prompt timing require sourced interpretation. |
| `G_ii_I`–`G_ii_III` | Written procedures, their notification and representative designation. The surrounding reasonableness duty also needs a coverage entry. |
| `H_i`–`H_v` | Workflow extension: separate accounting; conditional release with interest; rejection/unresolved branch; prospective late qualification; 18-month clock. Implement each clause, not one “18-month deadline” Boolean. |
| `I` | Context: conditional fiduciary discharge. Arithmetic does not establish fiduciary compliance or immunity. |
| `J` | Beneficiary status and premium treatment: record applicable consequences; no invented payment constraint. |
| `K` | Recipient category, as declared/resolved. The administrator generally need not independently adjudicate the relationship under state law (DOL Q2-8). |
| `L` | Applicability boundary linked to (d)(1); verify the assumed plan class. |
| `M`, `N` | Context: garnishment classification and regulator consultation. Do not turn these into fictitious administrator duties. |

Regulation names use `check_cfr29_2530_206_b_1`, `_c_1`, `_d_1`. Prove that a timing-only or successive-order-only ground is not manufactured; (d)(1) preserves the remaining substantive requirements. This does not imply the complete validator must pass every later order.

For `H`, distinguish a final determination from preliminary deficiency/correction correspondence. Follow DOL Q2-11–Q2-13 on the first required payment following receipt; do not start a hold retroactively from a pre-receipt due date. Treat 18 months as calendar months, not 540 days, and document unresolved endpoint conventions. Add the regulation's **(d)(2), Example 2** as a mandatory test: its second order triggers a new segregation period after the first expires. A single global “already used 18 months” flag would be wrong.

### Required universal theorem contracts

After defining `ModelFacts`, `Candidate`, `LifeState` and the semantic functions in `main.bend`, implement laws of this shape in `LAWS.bend` (with the existing import alias `A`). These are **contracts awaiting their model and proof bodies**, not standalone completed code:

```bend
law usc29_1056_d_3_D_iii_sound:
  for +facts: A.ModelFacts
  for +candidate: A.Candidate
  for accepted: {A.check_usc29_1056_d_3_D_iii(facts, candidate) == A.Supported{} : A.Assessment}
  for period: Nat
  for state: A.LifeState
  {A.prior_assignment_conflict(facts, candidate, period, state) == False{} : Bool}

law usc29_1056_d_3_D_ii_fixed_stream_bound:
  for +facts: A.ModelFacts
  for +candidate: A.Candidate
  for accepted: {A.check_usc29_1056_d_3_D_ii(facts, candidate) == A.Supported{} : A.Assessment}
  for +period: Nat
  for +state: A.LifeState
  {Nat.is_le(A.total_paid(candidate, period, state), A.original_due(facts, period, state)) == True{} : Bool}

law usc29_1056_d_3_A_implementation:
  for +facts: A.ModelFacts
  for +candidate: A.Candidate
  for accepted: {A.check_usc29_1056_d_3_A(facts, candidate) == A.Supported{} : A.Assessment}
  for period: Nat
  for state: A.LifeState
  {A.implements_orders_and_residual(facts, candidate, period, state) == True{} : Bool}
```

Make domain evidence explicit in the types or theorem hypotheses. `period` denotes any supported scheduled payment, not a row number in the sample. Define semantic functions from the order/profile, independently of the checker. The fixed-stream theorem's remaining link to actuarial value must be documented/proved before enlarging the claimed (D)(ii) coverage. Add analogous source-specific soundness/completeness contracts for the other checks; do not submit only English descriptions or fixture functions.

## Bend2 naming/proof pattern

This narrow teaching example concerns **one assumed profile** disallowing reannuitisation. It is not complete coverage of (D)(i). The snippet quick-checks with Bend 2.0.40; kernel verification was unavailable because Lean was absent. Use the actual profile in production and route unrepresented forms to review.

```bend
import Base

type RequestedForm is Data:
  ExistingShared{}
  NewPayeeLife{}

def check_usc29_1056_d_3_D_i(form: RequestedForm) -> Bool:
  match form:
    case ExistingShared{}:
      True{}
    case NewPayeeLife{}:
      False{}

def spec_usc29_1056_d_3_D_i(form: RequestedForm) -> Type:
  match form:
    case ExistingShared{}:
      Unit
    case NewPayeeLife{}:
      Empty

def false_to_unit(value: Bool) -> Type:
  match value:
    case False{}:
      Unit
    case True{}:
      Empty

law usc29_1056_d_3_D_i_sound:
  for +form: RequestedForm
  for accepted: {check_usc29_1056_d_3_D_i(form) == True{} : Bool}
  spec_usc29_1056_d_3_D_i(form)

def usc29_1056_d_3_D_i_sound(form, accepted):
  match form:
    case ExistingShared{}:
      Unit{}
    case NewPayeeLife{}:
      %accepted : false_to_unit(_)
      Unit{}
```

The real checks use the repository's three outcomes, preserving unknown facts. A law asserting that every candidate is compliant would be false; prove the implications/equivalences above instead.

## Ground truth, coverage and stopping criteria

Fixtures must include the Acme input; overspending; invasion of a prior award despite a correct total; an implementation inconsistent with the order; missing/duplicate states; unresolved identities; unknown ledger; and nonvacuous accepted cases.

Use all nine regulatory examples as source-specific tests: (b)(2) Examples 1–2, (c)(2) Examples 1–3, (d)(2) Examples 1–4. Preserve their actual conclusion. For example, (c)(2) Example 3 permits the shared-payment timing circumstance but rejects a new recipient-lifetime annuity unless the plan permits it. The “not disqualified solely because” examples are not whole-order positive labels. Distinguish these official cases from our synthetic mutations; no labelled corpus of filed orders has been established.

For **every nested source unit**, maintain a coverage record alongside this instruction file or in a linked coverage manifest:

`citation | source version/hash | actor/trigger | predicate/check/law names | model assumptions | exceptions/cross-references | status | fixtures | checker/kernel command and result | blind spots`.

Statuses: `UNIMPLEMENTED`, `PARTIAL`, `COVERED_IN_MODEL`, `CONTEXT_ONLY`, `NEEDS_INTERPRETATION`. Document every claimed fully covered paragraph individually: all alternatives/exceptions accounted for, exact domain, theorem, tests and verification evidence. A narrow or externally interpreted fragment stays `PARTIAL` at whole-paragraph level. Coverage inside a declared model must never be reported as coverage of every real-world application.

Try to expand every substantive paragraph; record the exact missing data, interpretation or mathematical model for each remaining gap. Updating a coverage label does not prove that natural-language law was translated faithfully. Give humans the source mapping, assumptions and independently labelled examples needed to assess that remaining trust boundary. Follow root [AGENTS.md](../AGENTS.md) for verification commands; the existing starter proves no legal predicates.
