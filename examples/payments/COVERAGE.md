# Payment-table extension

Profile `ACME_SHARED_V1` is fictional. Rule set
`ACME_FIXED_PAYMENT_2026_11_30_V1`, schema `STATE_PAYMENTS_V1`.
Fixed meanings/exclusions: [CUSTOM_RULES.md](CUSTOM_RULES.md).
Legal/profile source hashes and coverage delta: [sources_manifest.json](sources_manifest.json).

| Check | Source and claim | Proof / fixture |
| --- | --- | --- |
| R1 | §1056(d)(3)(D)(iii), unchanged-prior fixed-stream bound, **PARTIAL** | Existing soundness/completeness; `acme_accepted_prior_capacity`; boundary/coupled-capacity benchmark cases |
| A_PRIOR | §1056(d)(3)(A), conditional implementation of unchanged prior rights, **PARTIAL** | `usc29_1056_d_3_A_rows_sound`, `_complete`, `_refuted`, with `PriorPayment`; `prior_diverted_correct_total` |
| A_NEW | Same source, conditional implementation of the proposed new order, **PARTIAL** | Same universal contracts with `NewPayment`; `new_underpaid_correct_total`, `new_paid_before_start`, `recipient_dead_still_paid` |
| A_TOTAL | Same source plus the fictional whole-stream/residual term, **PARTIAL** | Same universal contracts with `TotalPayment`; `total_excess`, `member_dead_still_paid` |
| STATES | Input completeness/uniqueness, not a legal prohibition | `acme_state_table_complete_unique`; `missing_state`, `duplicate_state` return review |

`A_TOTAL` failures are reported in `plan_profile_failures`, separately from
legal-fragment and commencement-procedure failures. The implementation context
does not convert this fictional plan term into a federal qualification rule.

The three `acme_*_entitlement_by_life_flags` laws fix the profile's member/prior/new
entitlements directly from the Boolean life conditions, independently of the
checking functions. The source-specific comparator and row/list equivalence proofs use structural
induction over arbitrary naturals and lists. `acme_life_flags_exhaustive` and
`acme_life_enumeration_once` cover the eight Boolean life states exactly once.
`acme_payment_semantic_acceptance_iff` equates acceptance of the actual validator
to the independent predicates and complete state tables.

Crucially, `usc29_1056_d_3_A_accepted_all_periods` derives the prior/new/total
equations for **any scheduled period and life state** from acceptance.
`acme_accepted_complete_unique_all_periods` establishes exactly one applicable
row per state for every period, before or from the proposed start. This is more
than checking the displayed baseline row or a finite selection of month indices.
The calendar itself and its mapping from dates remain supplied assumptions.

## Verification

Local Bend 2.0.40, built-in `--check-only`: `make prove` and `make test` pass.
This slice retains 53 legal/model laws and 24 full-report assertions across the
two manually labelled example sets. The later [optimization catalogue](../../catalogue/optimization/COVERAGE.md)
adds 38 laws and six report assertions without expanding statutory coverage.
The benchmark separately executes
263 frozen synthetic JSON cases, preserving complete expected result vectors.
Mutations that ignore prior/new payees, swap the period tables, or ignore invalid
state coverage were each rejected by the universal proof gate.
No kernel verification is claimed; JSON translation and witness rendering are
outside the formal proof.

The benchmark covers boundary, unknown and combined failures in addition to
isolated counterexamples. Capacity and conservation have an unavoidable
dependency when an award exceeds the pension; the oracle records coupled failures.
No requirement was relaxed to create an isolated case.

## Remaining gaps

This does not qualify orders, verify records or authorise payments. Real employer
profiles, survivor benefits, alternative benefit forms, actuarial valuation,
calendar calculations, appeal/segregation workflows, identity/relationship
resolution, extraction and filing remain unimplemented. Marsh R2/R3 are confined
to the separate original demo. None of the nine official regulatory examples is
yet faithfully encoded as a supported case; see [the benchmark](../../benchmarks/README.md).
