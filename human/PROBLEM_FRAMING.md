# B2B QDRO: the problem and responsibilities

A **defined-benefit pension** promises monthly retirement payments. A **domestic relations order (DRO)** can allocate part to someone else after divorce or for support. The plan administrator determines whether it qualifies as a **QDRO** for implementation by the plan.

**Our problem:** given the actual pension entitlement, prior awards and a new proposed arrangement, may the plan implement those instructions without violating the selected law and plan rules?

## Who does what?

| Actor | Responsibility |
| --- | --- |
| Employee, recipient and lawyers | Seek the pension division; draft/revise the order; obtain court entry; submit it to the plan. The recipient supplies benefit-election paperwork. |
| State or Tribal court | Issues the domestic relations order. This does not replace the plan's qualification determination. |
| Legally designated plan administrator | Provides procedures; determines qualification; notifies parties; protects affected benefits during review; ensures qualified orders are followed. |
| Hired specialist/TPA | Reviews and, if authorised, makes the delegated determination. [Marsh McLennan example](CUSTOM_RULES.md). Authority depends on the appointment. |
| Recordkeeper, actuary, payment provider | Maintain records, calculate benefits and execute approved instructions, according to their assigned roles. |

**The pension-side duties sit with the plan's administration; divorce drafting and court proceedings sit with the parties and court.** An administrator generally need not adjudicate whether the court correctly applied state domestic-relations law. [29 USC §1056(d)(3)(G)–(H)](https://uscode.house.gov/us/usc/119-118/t29/s1056/); [DOL guidance, Q2-8](https://www.dol.gov/agencies/ebsa/about-ebsa/our-activities/resource-center/publications/qdros-chapter-2).

## What our service receives and returns

**Input:** legal/plan rules, benefit/election records, prior orders, the new order, and candidate payment tables. The analyst submits the four sheets specified in [INPUT-OUTPUT.md](INPUT-OUTPUT.md); our importer encodes them in Bend2. The analyst confirms that structured facts match documents.

**Output:** selected checks pass, a failed constraint with a concrete witness, or missing-information/specialist-review status. Proofs check the encoding; extraction and formalisation accuracy need separate testing.

Example: Sam's pension is $1,000/month; Pat already owns $300 under an earlier order. **Pat $300 + Alex $500 + Sam $200** preserves the stream. **Pat $0 + Alex $800 + Sam $200** totals the same but infringes Pat's award.

See [INPUT-OUTPUT.md](INPUT-OUTPUT.md) for the full inputs, death cases and example reports; [RULES.md](RULES.md) for exact legal citations.

## Actual documents and scope

There is no universal form. The [PBGC specimen, printed pp.10–13](https://www.pbgc.gov/sites/default/files/qdro.pdf#page=12), illustrates document structure. Its rules apply to PBGC-trusteed plans, not automatically to an ongoing employer plan.

Start with shared payments from an existing pension. A draft-review pass assesses proposed terms. Payment release additionally requires qualification, elections and applicable procedures; our review result does not replace those steps.
