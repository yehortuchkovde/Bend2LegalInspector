# Formalise the Marsh McLennan example

## Fixed source and scope

Source: [Marsh & McLennan Companies Retirement Plan defined-benefit QDRO procedures](https://clients.qdros.com/clients/mmc/db-procedures_1.29.2026.pdf), file labelled **29 January 2026**, **9 printed pages**. Rule-set/profile namespace: `MMC_DB_2026_01_29_V1`. Capture the PDF's hash and confirm the applicable plan/version; the filename alone does not establish effective dates.

The initial executable targets are the source units below. **All are currently UNIMPLEMENTED.** Federal constraints still apply. The fictional Acme profile is not evidence that these requirements have been implemented for Marsh.

## Paragraph-named targets

Implement `check_mmc_db_<suffix>`, paired universal laws `mmc_db_<suffix>_sound`, and fixtures `test_mmc_db_<suffix>_<scenario>`. The compact expressions below are modelling targets; consult each cited source paragraph for its full wording and qualifications.

| Suffix / source | Target |
| --- | --- |
| `I_2`, p.1 | `review_completed <= receipt + 45 days` |
| `I_7`, p.3 | Commencement blocked during 30-day appeal window, unless both written waivers received. |
| `I_8`, p.3 | Timely appeal: 90-day amendment window; no commencement during extension. |
| `II_1_cola`, p.8 | Recipient COLA allocation requires express provision; otherwise zero. |
| `II_1_early_factor`, p.8 | Apply supplied plan reduction factor to early commencement. |
| `II_2`, p.8 | Recipient dies before commencement: reversion; no estate/beneficiary payment. |
| `II_3_forms`, pp.8–9 | Elected benefit form belongs to available forms at commencement. |
| `II_3_election`, p.9 | Commencement requires completed election/associated paperwork. |
| `II_4`, p.9 | No automatic successor before commencement; a new eligible claimant's order is distinct. |

## Engineering obligations for these targets

For each target, define applicability and its factual inputs before arithmetic. Prove `supported -> predicate` for all applicable cases and `refuted -> sourced violation`; prove decidable-domain completeness where possible. Unknown or inapplicable evidence cannot silently satisfy a mandatory check. Use the coverage record format from [FORMALIZE_RULES.md](FORMALIZE_RULES.md).

- **Timing:** add received/issued/completed timestamps, objections, amendments, waiver evidence and commencement events. I.7 uses the letter's date; I.8 uses receipt of the written appeal. Confirm I.2's applicability to the particular review stage rather than silently extending a certified-order heading to drafts. Document calendar-day counting, receipt event, timezone, inclusivity and any holiday convention. Where the source leaves a boundary unresolved, record the interpretation gap. Compose I.7/I.8 and test objections, waivers, amendments, boundaries and I.8's original-order fallback.
- **Money:** use exact rational factors/cents with an explicit supplied rounding policy. A correct multiplication proves neither the supplied factor nor its applicability. Record the plan table/version, relevant dates/ages and source evidence. If factors/rounding are unknown, refer for review. Do not substitute an assumed discount rate or a guessed actuarial formula.
- **Events:** distinguish death before commencement from death after commencement. Do not generalise the `II_2` target into a ban on all post-death benefits. Model participant and recipient lives separately, and test competing events on the same recorded date.
- **Benefit choices:** use versioned offerings at the relevant effective date, not just today's catalogue. Required-document completeness checks do not prove authenticity, valid signatures, actual receipt or correct benefit calculations.
- **Verdicts:** identify whether failure concerns a federal predicate, a plan benefit term or an employer procedure. Missing commencement paperwork does not by itself prove a court order violates federal qualification law. Conflicting authority requires interpretation; employer guidance cannot override statute.

## Remaining source inventory: do not imply full coverage

Inventory **I.1–I.15** and **II.1–II.4** in the coverage manifest even when a unit has no executable target yet. Beyond the targets above, these remain open:

- `I_1`, `I_3`–`I_6`, `I_9`–`I_15`.
- Other **II.1** fields, commencement, valuation, duration and survivor provisions. Label unnumbered bullets using stable suffixes plus page and bullet heading; do not invent statutory-style paragraph numbers.
- Other **II.3** eligibility/application provisions and dependencies.

For each, read the source, identify actor/trigger/exception, then choose a predicate or document why it is contextual, judgment-dependent or outside the current model. In particular inspect **I.10** before implementing draft-stage holds; do not conflate an employer draft arrangement with the federal entered-order protection workflow.

Review I.1/I.12/I.15 as possible authority/scope/context records rather than manufacturing applicant duties. The remaining provisions are not deemed satisfied by omitting them. Aim to model all applicable source requirements over successive versions; every deferral needs a specific gap and next required evidence/model.

## Input and evidence work required

The current [human input contract](../human/INPUT-OUTPUT.md) lacks the full temporal, identity, actuarial and application data needed here. Before claiming any applicable Marsh paragraph covered, version and extend that contract, parser and tests together. Do not infer new fields from absent columns or treat the Acme example's assumptions as real employer facts.

Keep a field-to-source mapping for actual plan documents, election records, procedure events and authoritative benefit factors. Use synthetic identities in repository fixtures. The plan administrator confirms extracted facts; the proof establishes only their formal consequences.

Create positive/negative/unknown fixtures for every target, boundary cases for every time rule, and cases where federal checks pass but commencement is blocked by a procedure. Obtain independently labelled reviewer examples; our fictional tables are not empirical evidence of Marsh's acceptance decisions.

An initial profile may claim only named predicates and their explicit assumptions. Whole-paragraph `COVERED_IN_MODEL` requires all applicable branches/exceptions/dependencies, universal proofs, fixtures and recorded kernel results. A proved fragment remains `PARTIAL` at the source-paragraph level. No such legal/plan coverage is currently implemented.
