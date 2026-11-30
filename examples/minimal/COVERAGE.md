# Three-check slice: coverage and verification

This records the original three-check profile. The later fictional Acme payment
extension is documented separately in [../payments/COVERAGE.md](../payments/COVERAGE.md).
Its payment-table coverage does not expand this demonstration's Marsh coverage.

Rule set `DEMO_THREE_CHECKS_2026_11_30_V1`; profile `DEMO_MMC_STYLE_V1`;
input schema `MINIMAL_PROPOSAL_V1`. Source bytes, retrieval timestamps, publisher
versions and SHA-256 are in [sources/manifest.json](sources/manifest.json).
The fixed wording, actor/trigger, alternatives, assumptions, interpretation
choices and exclusions are in [CUSTOM_RULES.md](CUSTOM_RULES.md).

| Rule / source unit | Predicate and executable check in `main.bend` | Universal laws in `LAWS.bend` | Passing / isolated failing fixture | Coverage |
| --- | --- | --- | --- | --- |
| R1: 29 USC §1056(d)(3)(D)(iii) | `spec_usc29_1056_d_3_D_iii`; `check_usc29_1056_d_3_D_iii` | `usc29_1056_d_3_D_iii_sound`, `_complete`, `_refuted`, `_exact`; recursive order lemma | `baseline` / `violate_R1`; equality boundary `R1_boundary` | Selected fixed-stream predicate checked; whole paragraph **PARTIAL** |
| R2: Marsh I.7, p.3 | `spec_mmc_db_I_7`; `check_mmc_db_I_7` | `mmc_db_I_7_sound`, `_complete`, `_refuted`, `_exact` | `baseline` / `violate_R2`; both/single waivers | Selected gate checked with trusted expiry/waiver facts; I.7 **PARTIAL**, I.8 not implemented |
| R3: Marsh II.3, pp.8–9, p.9 paperwork note | `spec_mmc_db_II_3_election`; `check_mmc_db_II_3_election` | `mmc_db_II_3_election_sound`, `_complete`, `_refuted`, `_exact` | `baseline` / `violate_R3` | Selected completion/receipt attestation checked; II.3 **PARTIAL** |

For each known-input check, `_exact` equates its result to a separately stated
predicate, `_sound` transports success to the predicate, `_complete` transports
predicate truth to success, and `_refuted` transports failure to predicate
falsity. R1's comparator proof is structural induction over arbitrary `Nat`, not
a finite test of money values. R2 covers all eight known Boolean combinations.
R3's single Boolean attestation is expressly a trusted fact, not a document proof.

`selected_acceptance_iff` proves that acceptance by **the actual `validate`
function** is equivalent to the conjunction of the three predicates for known
inputs, the supported profile, and `active_appeal = false`. It does not assert
that the conjunction authorises commencement. `selected_aggregate_iff` covers
every combination of pass/fail/unknown results. The seven source-named
`_unknown_*` laws preserve every missing rule input; the three
`selected_R*_unknown_review` laws force review. Other guard laws prevent
acceptance for an unsupported profile, an active appeal, or unknown appeal status.

## Verification on 30 November 2026

- Compiler: local `bend 2.0.40`; not updated during this slice.
- `make prove`: **PASS**, all 29 universal law declarations and their proof
  definitions accepted with `--check-only`.
- `make test`: **PASS**, all 14 Bend full-report fixture assertions and the same
  14 actual JSON cases checked against independently authored full vectors and
  overall verdicts. Isolation is checked against the baseline and declared
  mutation, preserving every other reference/candidate field.
- JSON boundary tests cover every missing required field, unsupported profiles
  and rule injection, invalid money types/ranges, duplicate keys, source hashes,
  and separate legal-fragment/procedure failure categories.
- Deliberate mutations to the R1 bound, R2 two-waiver requirement and R3 paperwork
  requirement were each rejected by `LAWS.bend --check-only` in temporary copies.
- Kernel `--verdict`: **not run; no kernel-verified coverage claimed**. Environment
  recheck found no `lean` executable and no configured `BENDTT`. The installed
  version's recorded kernel requirement is Lean 4.34.0 or a compatible built kernel.

[actual_results.json](actual_results.json) records observed vectors, witnesses,
input hashes and source/model versions. [expected_results.json](expected_results.json)
remains the independently authored oracle; tests do not rewrite it. Every named
fixture is synthetic. No official worked example or actual employer decision is
claimed as a fixture in this slice.

## Limits and stop point

Only these three constraints are claimed under the declared assumptions. There
is no general federal qualification test, full Marsh profile, calendar proof,
appeal-processing model, actuarial valuation, payment implementation proof,
eight-life-state validation, or court filing check. The input does not contain
the four-sheet contract or life-state tables; the user-requested minimal JSON
slice deliberately does not implement that broader specification.

The Python adapter parses JSON and emits literal Bend input; it does not
reimplement the three checks. It is tested but is **outside** the universal
Bend proof. Reports include the source input hash, encoded expression/hash,
implementation/law/adapter hashes, rule/profile/schema versions, source
versions, assumptions and exclusions. These aid audit; they do not prove source
records, signatures, receipt, extraction accuracy or legal translation fidelity.
Draft review never authorises payment or filing. Stop here for human inspection.
