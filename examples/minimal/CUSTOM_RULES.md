# DEMO_MMC_STYLE_V1: selected fragments only

Rule set: `DEMO_THREE_CHECKS_2026_11_30_V1`. Input: `MINIMAL_PROPOSAL_V1`.
This is a demonstration using selected Marsh procedural fragments, **not a
complete Marsh plan profile** or a qualification/payment authorisation.

## Fixed model

One pension, one unchanged qualified prior award, and one proposed new award.
Amounts are exact, nonnegative integer cents per month on the same unchanged
payment basis. Qualification and all other commencement eligibility are supplied
assumptions. Facts and the existing award are reference inputs; only the new
award is a proposed allocation. The validator never alters either input.
No payment-table, life-state or calendar model is included in this slice.

## R1: prior-award protection (legal fragment)

Fixed wording: The unchanged prior monthly award plus the proposed new monthly
award must not exceed the whole monthly pension.

Predicate: `prior_award_cents + new_monthly_award_cents <= monthly_pension_cents`.
Source: [29 USC §1056(d)(3)(D)(iii)](https://uscode.house.gov/us/usc/119-118/t29/s1056/),
also 2024 codified text, printed p.433. Actor: plan administration implementing
an assignment; trigger: a new award against a stream with an earlier qualified
award; protected right: the unchanged earlier allocation.

Interpretation: the stated bound is the selected conflict test under this fixed,
same-basis model, not an interpretation of all possible successive orders.
No subtract-and-clamp calculation is used. A failure witnesses the exact sum,
pension and excess. Whole-paragraph coverage remains **PARTIAL**. Changes to the
prior award, differing payment bases/periods, multiple prior orders, actual
payment implementation, (D)(i) benefit forms and (D)(ii) actuarial value are not
checked. Surrounding (E) early-payment exceptions are not implemented.

## R2: appeal-period gate (commencement procedure)

Fixed wording: Commencement requires either an expired appeal window or receipt
of BOTH parties' signed written waivers.

Predicate: `appeal_window_expired OR (participant_written_waiver_received AND
recipient_written_waiver_received)`.
Source: [Marsh defined-benefit procedures I.7, printed p.3](https://clients.qdros.com/clients/mmc/db-procedures_1.29.2026.pdf#page=3).
Actor: alternate payee applying to commence / administration handling that
application. Trigger: approved QDRO and interpretation letter. Alternative:
receipt by the designated reviewer of a waiver signed by each party. Waivers
mean waiver of appeal rights and no dispute of the interpretation letter, not
merely a document bearing a signature. The Boolean inputs attest to that meaning.

Interpretation: expiry is trusted, without computing 30 days from the letter.
An active appeal is unsupported and makes the overall verdict `NEEDS_REVIEW`,
even if this local Boolean gate is true. I.8's extension, amendments and fallback
are excluded. Other eligibility and qualification are assumptions, not inferred
from an expired window. This is **PARTIAL** coverage of I.7, not I.8 coverage.

## R3: election-paperwork gate (commencement procedure)

Fixed wording: Commencement requires all required election paperwork to be
complete and received.

Predicate: `election_paperwork_complete_and_received`.
Source: [Marsh defined-benefit procedures II.3, printed pp.8–9, Important Note
on p.9](https://clients.qdros.com/clients/mmc/db-procedures_1.29.2026.pdf#page=9).
Actor: alternate payee; trigger: application to commence benefits. The requirement
includes the benefit distribution election form and all required associated
paperwork, even when the order specifies a commencement date.

Interpretation: the source speaks of proper completion and submission; this demo
uses the requested, conservative attestation of completion **and actual receipt**.
Completeness, proper execution, which documents are required and actual receipt
are trusted facts. Benefit-form availability, earliest retirement age, contact
steps, benefit calculations and all remaining II.3 eligibility are excluded.
This is **PARTIAL** coverage of II.3.

## Evidence, unknowns and output

Retrieved bytes, SHA-256 hashes, publisher versions and reconciliation are in
[sources/manifest.json](sources/manifest.json). The Marsh filename supplies a
version label, not evidence that these procedures govern a real submitted case.
This rule set is fixed in code; candidate JSON cannot replace it or select another
profile. An unrecognised profile or unsupported structure requires review.

All named fields are required. Missing/null facts are unknown, not false or zero.
The JSON adapter accepts cents in `0..4294967295`, the local compiler's natural
literal input range. Larger values, negative/fractional values and Booleans in
money fields are unsupported and require review. The formal arithmetic uses
unbounded `Nat`, including sums; this input limit is not a legal constraint.
An interpreter failure or execution timeout also produces review, never a pass.
For audit simplicity each rule requires all of its named inputs, including both
waiver facts even when expiry is known true. An unknown required input makes that
rule `NEEDS_REVIEW`. Missing/unknown active-appeal status also requires review.
Known local failures remain visible when another fact requires review; the overall
verdict gives review precedence. Active appeals/profile support are domain guards,
not additional substantive rules. Local vectors are conditional assessments, not
permission to commence.

`PASS_SELECTED` means exactly R1 AND R2 AND R3 under the stated model with all
required facts known and no active appeal. `FAIL` identifies known failures with
source-linked witnesses. Legal-fragment failures (R1) are reported separately
from commencement-procedure failures (R2/R3). Missing paperwork is not labelled a
federal qualification violation. `NEEDS_REVIEW` never authorises payment/filing.
Document extraction, source fidelity and truth of supplied records are outside
the proof. No compliance beyond these three constraints is claimed.

## Independently labelled cases and isolation

[expected_results.json](expected_results.json) was authored before the validator.
All cases are synthetic; none is an official Marsh decision or regulation example.
The four required cases have vectors PPP, FPP, PFP, PPF respectively.
`violate_R1` changes only the proposed award to 70001. `violate_R2` changes only
the reference expiry fact to false; `violate_R3` changes only the reference
paperwork fact to false. These two are explicit synthetic fact mutations, not
changes a candidate is authorised to make. All other fields remain identical.
Rule input sets are disjoint here, so there is no isolation dependency to relax.
Additional labelled cases cover exact equality, both/single waivers, unknowns,
active appeals and simultaneous unknown/failure.
