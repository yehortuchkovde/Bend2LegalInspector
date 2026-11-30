# ACME_SHARED_V1: fixed payment-table extension

Rule set `ACME_FIXED_PAYMENT_2026_11_30_V1`, schema `STATE_PAYMENTS_V1`.
Acme is fictional. These are the supplied Acme terms from
[the human input contract](../../human/INPUT-OUTPUT.md), not a Marsh plan profile.

The legal anchor is [29 USC §1056(d)(3)(A)](https://uscode.house.gov/us/usc/119-118/t29/s1056/):
administration implements applicable qualified orders. This extension checks
conditional implementation of the supplied draft if it becomes qualified;
qualification itself is assumed, not decided. R1 retains partial coverage of
§1056(d)(3)(D)(iii). The original source snapshots and hashes are in
[the existing manifest](../minimal/sources/manifest.json); the source text is
unchanged. This is a new coverage/rule-set version, not expanded Marsh coverage.

Fixed terms: one member-life pension, one unchanged qualified prior fixed award,
one proposed fixed award; each recipient is paid only while that recipient and
the member are alive. The entire pension is allocated; a deceased recipient's
share remains with the living member. All payments stop at the member's death.
No survivor annuity, reannuitization, COLA, actuarial change or multiple prior
orders are represented. Those structures require review/another profile.

The candidate supplies **two** tables, before and from the new start, each with
exactly one row for each of the eight Boolean life states. Missing/duplicate
states are input incompleteness and produce `NEEDS_REVIEW`, not a legal violation.
Amounts are exact nonnegative cents. Missing/invalid amounts or missing reference
facts require review; they are never replaced with an asserted zero.

Checks: `R1` bounds the two awards; `A_PRIOR` preserves the prior entitlement in
both tables; `A_NEW` pays zero before commencement and the proposed entitlement
afterwards; `A_TOTAL` allocates exactly the available member-life pension, including
the member's residual; `STATES` establishes unique complete state tables.
These are fragments of §1056(d)(3)(A), not full-paragraph compliance.
Reports classify `A_TOTAL` as a fictional plan-profile failure, with the legal
implementation context stated separately; it is not labelled a federal
qualification violation. Legal-fragment and commencement-procedure failures
retain separate categories.

`new_start_period` is a positive index in an externally supplied scheduled monthly
calendar. Periods less than it select the first table; all later periods select
the second. The proof quantifies over every `Nat` period and life state; it does
not establish real calendar dates, entitlement evidence or payment release.
No subtraction is needed: the residual is checked by the exact allocation equation.

JSON keeps reference facts separate from the proposed award, start and actual
payment tables. The adapter is outside the proof. Baseline labels and mutations
were authored before implementation in `expected_results.json`. In particular,
diverting the prior payee's share while preserving the total must fail
`A_PRIOR`; a correct total alone is insufficient. The original three-check demo
does not inspect these tables and cannot establish this property.

Isolation dependency: with an all-alive row, an over-budget combined award cannot
coexist with preservation of both awards and a conserved pension using nonnegative
payments. An R1 failure must therefore accompany at least one payment failure;
the benchmark records that coupling instead of weakening a check. Payments to a
dead member's payee also necessarily break total conservation in this profile.
