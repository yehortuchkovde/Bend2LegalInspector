# Exactly what the pension administrator submits

**Submit one workbook with four sheets: `case`, `people`, `orders`, `proposed_payments`.** Exact columns and a complete fictional example follow. The administrator fills/approves the tables; our importer encodes them in Bend2. No customer code or proofs required.

**First prototype:** one member, one earlier qualified order, one new draft order; all three people alive at assessment; fixed gross monthly USD payments from an existing pension. These are interface/data examples, not statutory form fields.

## Supplied once during employer setup

Our service supplies [legal rules](RULES.md) and formalises an employer-approved plan profile from its documents. Example: `ACME_SHARED_V1` identifies `ACME_PENSION` (Acme Pension Plan) and fixes these rules:

- Pension ends at member's death; no survivor pension or conversion to another person's lifetime.
- A deceased recipient's share returns to the living member.
- Pay the whole pension on each month's first day; unassigned amounts remain payable to the member. No cost-of-living changes.
- Applicable qualification and election paperwork requirements.

Select this approved profile per case. Other benefit structures require another supported profile or specialist review.

## Sheet 1: `case` — one case's existing facts

**Exact columns: `field`, `value`. One row for every key shown.**

| field | value |
| --- | --- |
| case_id | C001 |
| candidate_id | CAND_A |
| assessment_date | 2026-11-30 |
| review_mode | DRAFT_TERMS |
| plan_profile_id | ACME_SHARED_V1 |
| member_id | M1 |
| current_monthly_usd | 1000.00 |
| current_benefit_form | MEMBER_LIFE |
| pension_start_date | 2026-01-01 |
| benefit_source_ref | B0:section2 |
| survivor_waiver_verified | 1 |
| survivor_waiver_source_ref | B0:section3 |
| prior_orders_complete | 1 |

`current_monthly_usd` is the **whole pension before allocations**. The two confirmation flags record the analyst's verification of the waiver and complete award list. Either flag being `0` requires review.

## Sheet 2: `people` — identities and relationships

**Exact columns are the headers. One row per person; exactly one of each role.** These names/addresses are fictitious.

| person_id | role | full_name | mailing_address | relationship_to_member | alive_at_assessment |
| --- | --- | --- | --- | --- | ---: |
| M1 | MEMBER | Sam Carter | 10 Example Street, Cambridge, MA 02139 | SELF | 1 |
| P1 | PRIOR_PAYEE | Pat Carter | 20 Example Street, Cambridge, MA 02139 | FORMER_SPOUSE | 1 |
| A1 | NEW_PAYEE | Alex Carter | 30 Example Street, Cambridge, MA 02139 | FORMER_SPOUSE | 1 |

Recipient relationship: `SPOUSE`, `FORMER_SPOUSE`, `CHILD` or `DEPENDENT`; member: `SELF`. An existing death requires broader review. Resolve identifying details from the records; missing literal order fields are not automatically invalid ([RULES.md](RULES.md)).

## Sheet 3: `orders` — existing entitlement and proposed new terms

**One row per order, using exactly these columns.** Both orders concern the member in `case`.

| order_id | status | plan_id | payee_id | purpose | monthly_usd | start_date | stop_rule | source_ref |
| --- | --- | --- | --- | --- | ---: | --- | --- | --- |
| Q0 | QUALIFIED | ACME_PENSION | P1 | PROPERTY | 300.00 | 2026-01-01 | BOTH_ALIVE | Q0:section4 |
| D1 | DRAFT | ACME_PENSION | A1 | PROPERTY | 500.00 | 2027-01-01 | BOTH_ALIVE | D1:section6 |

- `status`: require one `QUALIFIED` prior award and one `DRAFT` proposal. Incompatible existing rights require review; never overwrite Q0.
- `monthly_usd`: fixed gross monthly award. Percentages/free-text formulas require another encoding.
- `purpose`: `PROPERTY` (marital property), `ALIMONY` or `CHILD_SUPPORT`.
- `stop_rule`: `BOTH_ALIVE` means member **and that row's recipient** alive. `PAYEE_ALIVE` means recipient alive even after member dies. Q0 must use `BOTH_ALIVE`; a new proposal using `PAYEE_ALIVE` fails this profile's benefit-form constraint.
- `start_date`: first requested monthly due date, not payment authorisation.

Attach B0 (benefit/election record), Q0 (prior order and qualification decision), and D1 (draft). References identify their sections. The analyst confirms extraction; proofs do not establish document authenticity or faithful interpretation.

## Sheet 4: `proposed_payments` — the actual candidate to validate

**Supply every proposed amount.** Existing tools or an LLM may prepare them; our validator does not choose them.

Rows specify gross monthly payments **from D1's start**, for every alive/dead combination. Column roles match `people`. Apply each row to every payment while its condition holds. Before D1 starts, existing entitlements continue unchanged.

**Exact columns; all eight rows required:**

| member_alive | prior_alive | new_alive | member_usd | prior_usd | new_usd |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 1 | 1 | 200.00 | 300.00 | 500.00 |
| 1 | 1 | 0 | 700.00 | 300.00 | 0.00 |
| 1 | 0 | 1 | 500.00 | 0.00 | 500.00 |
| 1 | 0 | 0 | 1000.00 | 0.00 | 0.00 |
| 0 | 1 | 1 | 0.00 | 0.00 | 0.00 |
| 0 | 1 | 0 | 0.00 | 0.00 | 0.00 |
| 0 | 0 | 1 | 0.00 | 0.00 | 0.00 |
| 0 | 0 | 0 | 0.00 | 0.00 | 0.00 |

Row 1: Sam $200, Pat $300, Alex $500. Row 2 returns Alex's share to Sam after Alex dies.

## Input conventions

- Every cell required. `0.00` means zero; blank means missing. Missing/unsupported values, invalid references or duplicate/missing state rows produce `NEEDS_REVIEW` with an input-error explanation.
- Money: nonnegative USD/month, exactly two decimals, no currency symbols or thousands separators. Parse as integer cents, not floating point. Dates: `YYYY-MM-DD`; flags: `0` or `1`.
- IDs must resolve: `member_id` identifies `MEMBER`; qualified/draft payees identify `PRIOR_PAYEE`/`NEW_PAYEE`; order plan IDs match the selected profile. Mode: `DRAFT_TERMS`; existing form: `MEMBER_LIFE`. Q0 already applies; D1 starts after assessment on a scheduled payment date.
- Facts/Q0 are fixed. D1 and `proposed_payments` are the proposal: check D1's legality and faithful implementation. Changing D1 creates a new candidate version.

## Output

Report: `case_id`, `candidate_id`, `verdict`, `failed_checks`, `witness`, `rule_citations`, checked rule/profile/input versions; machine-checked certificates for passing implemented checks.

| Submission | verdict | Explanation/witness |
| --- | --- | --- |
| Four tables above | PASS_SELECTED | Eight states preserve the $1,000 pension and Q0, and implement D1; selected checks pass on these facts. |
| Change D1 to $800 and propose member $200, prior $0, new $800 while all live | FAIL | O12: Q0 protects $300, leaving at most $700 for the new award. Witness: first applicable payment with all alive. [29 USC §1056(d)(3)(D)(iii)](https://uscode.house.gov/us/usc/119-118/t29/s1056/). |
| Prior-order list incomplete | NEEDS_REVIEW | Cannot establish preservation of earlier awards. Request the complete record. |

A draft pass is not payment authorisation. Workflow checks and optimisation are outside this template. The administrator/payment provider retain qualification and payment-release duties.
