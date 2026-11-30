# B2B QDRO: rules expressed as checks

**Reviewed: 30 November 2026. Scope: US private-sector, ERISA-covered defined-benefit pensions.** Government, military, church and PBGC-trusteed plans need separate rules.

## How many checks?

**Conservative engineering inventory: at least 21 separable check families—13 for an order and its proposed implementation, eight for administration.** This is a proposed decomposition, not a statutory count or a mathematical claim of logical independence.

Count each distinct failure condition once, regardless of recipient/date/scenario count. Seven order checks concern information; three concern benefit entitlements; one checks faithful implementation. The remaining two are eligibility gates. Intermediate calculations add no checks.

The first-hour prototype targets the 13 order/implementation checks in a fixed shared-payment model. The eight workflow checks are additional scope. Legal interpretation and “reasonable” timing still require judgment.

## The 13 order/implementation checks

References in this table are to [29 USC §1056(d)(3), ERISA §206(d)(3)](https://uscode.house.gov/us/usc/119-118/t29/s1056/).

| IDs | Count | Distinct conditions | Exact provision |
| --- | ---: | --- | --- |
| O1–O4 | 4 | Participant name; participant address as required; recipient name; recipient address are resolved. | (C)(i) |
| O5–O7 | 3 | Allocation amount/percentage/method is specified; payment count/period is specified; affected plan is identifiable. | (C)(ii), (iii), (iv), respectively |
| O8 | 1 | Recipient is a spouse, former spouse, child or other dependent. | (K) |
| O9 | 1 | Order concerns child support, alimony or marital property rights. | (B)(ii)(I) |
| O10 | 1 | Requested benefit form/options are available, allowing for statutory exceptions. | (D)(i), with (E) |
| O11 | 1 | Benefits do not increase on an actuarial-value basis. | (D)(ii) |
| O12 | 1 | New assignment does not invade another recipient's unchanged earlier QDRO entitlement. | (D)(iii) |
| O13 | 1 | Candidate payments implement the new order's allocation, period and event conditions. For a draft, test this conditionally on qualification. | (A): payment must follow applicable qualified orders. |

**Missing information is not automatically a legal failure.** Supplement readily obtainable identifying details from records/parties; unresolved facts need information/review. Administrators generally need not investigate state-law jurisdiction or a named recipient's stated relationship. [DOL, Q2-8–Q2-9](https://www.dol.gov/agencies/ebsa/about-ebsa/our-activities/resource-center/publications/qdros-chapter-2).

## Concrete atomic examples

Assume the fictional plan and facts in [INPUT-OUTPUT.md](INPUT-OUTPUT.md).

| Predicate being checked | Concrete failure | Exact citation |
| --- | --- | --- |
| `allocation_method_is_defined` | “A fair share” specifies no determinable allocation. | §1056(d)(3)(C)(ii) |
| `requested_form ∈ permitted_forms` | Pension ends at Sam's death; order demands payments for Alex's life, through a conversion the plan disallows. | §1056(d)(3)(D)(i); [29 CFR §2530.206(c)(2), Example 3](https://www.ecfr.gov/current/title-29/section-2530.206) |
| `total_allocated ≤ original_payment` on the same dates/life basis | $1,100/month assigned from an unchanged $1,000/month stream. | §1056(d)(3)(D)(ii) |
| `new_assignment ∩ prior_protected_assignment = ∅` | Pat owns $300 of each $1,000 payment; Alex's new $800 award cannot preserve it. | §1056(d)(3)(D)(iii); [§2530.206(d)(2), Example 3](https://www.ecfr.gov/current/title-29/section-2530.206) |
| `late_qualification ⇒ prospective_application_only` | Qualification after the 18-month period is applied retrospectively. | §1056(d)(3)(H)(iv); clock definition in (H)(v) |

Quantify these predicates over relevant payments/events. The simple amount comparison applies to fixed shared payments; general annuity conversions require actuarial valuation.

## Eight administration checks

All references below are within §1056(d)(3).

| ID | Check | Exact provision |
| --- | --- | --- |
| W1 | Receipt and qualification procedures notified to required parties. | (G)(i)(I), (G)(ii)(II) |
| W2 | Qualification determined and decision notified within a reasonable period. | (G)(i)(II) |
| W3 | Procedures are written. | (G)(ii)(I) |
| W4 | Recipient may designate a representative for notices. | (G)(ii)(III) |
| W5 | Affected payments separately accounted for during review. | (H)(i) |
| W6 | Timely qualification: held amounts and interest go to those entitled under the order. | (H)(ii) |
| W7 | Rejection/unresolved outcome: held amounts and interest go to those entitled without the order, subject to the applicable protection period. | (H)(iii) |
| W8 | Qualification after that period applies prospectively. | (H)(iv) |

The 18-month period starts with the first payment required **after receipt**: [DOL Q2-11–Q2-13](https://www.dol.gov/agencies/ebsa/about-ebsa/our-activities/resource-center/publications/qdros-chapter-2). It is not a review deadline; configured deadlines do not prove statutory reasonableness.

## Further law and independent tests

Early payment and survivor cases add conditions under §1056(d)(3)(E)–(F) and [§1055](https://uscode.house.gov/us/usc/119-118/t29/s1055/). [26 USC §414(p)](https://uscode.house.gov/us/usc/119-118/t26/s414/) largely parallels these rules; avoid duplicate counting. [29 CFR §2530.206(b)(1), (c)(1)](https://www.ecfr.gov/current/title-29/section-2530.206) prevents automatic rejection merely because an order is later or revises an earlier one.

The regulation has **nine worked examples**, including 401(k) cases and findings that one circumstance is not itself disqualifying. Preserve those partial labels. Test matching examples and specialist-labelled historical decisions. A pass covers selected checks and supplied facts only.
