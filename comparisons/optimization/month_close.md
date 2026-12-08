# Independent optimization comparison: month-close

Organizer note: the repository has **three optimization scenarios** (`month_close`, `early_close`, `tight_budget`), each with 48 possible schedules: **144 schedules total**. This task uses only `month_close`, case `OPS_MONTH_CLOSE_V1`.

## Task

A fictional company processes three pension-order cases, A, B and C. Find the schedule that maximizes **contribution margin: service fees minus variable processing costs**, while satisfying the requirements below.

This is a synthetic scheduling exercise using selected pension constraints, not a complete legal-compliance assessment. Optimize processing order and service modes; pension awards and legal facts are fixed.

## Legal and procedural context

The company accepts these jobs only when:

- The proposed pension allocation preserves an earlier qualified award, reflecting the selected constraint from [29 USC §1056(d)(3)(D)(iii)](https://uscode.house.gov/us/usc/119-118/t29/s1056/). In this fixed monthly model, prior and new awards together cannot exceed the pension.
- The appeal window has expired, or both parties' written appeal waivers have been received.
- Required benefit-election paperwork is complete and received.

The latter two requirements are selected fragments of the [Marsh McLennan defined-benefit QDRO procedures dated 29 January 2026](https://clients.qdros.com/clients/mmc/db-procedures_1.29.2026.pdf), I.7 and II.3, used here as demonstration intake conditions. These do not prohibit preliminary review as a matter of general law.

The supplied facts are:

| Job | Monthly pension | Protected prior award | Proposed new award | Appeal status |
| --- | ---: | ---: | ---: | --- |
| A | $1,000 | $300 | $500 | Window expired; neither waiver received |
| B | $1,200 | $200 | $600 | Window unexpired; both written waivers received |
| C | $800 | $0 | $400 | Window expired; neither waiver received |

All required paperwork is complete and received; no job has an active appeal. Assume other qualification and commencement eligibility requirements are satisfied. These fixed legal inputs use the selected three-check demo; this scheduling task does not require the separate eight-state payment tables.

## Scheduling and economics

| Job | Fixed service fee | Standard processing cost | Expedited processing cost | Completion deadline, UTC |
| --- | ---: | ---: | ---: | --- |
| A | $1,000 | $200 | $500 | 11:00 |
| B | $900 | $250 | $450 | 12:00 |
| C | $800 | $150 | $250 | 14:00 |

- All jobs become available at **09:00 UTC on 1 December 2026**. All deadlines fall on that date.
- One team must process all three jobs exactly once, sequentially, without interruption or idle time.
- Standard processing takes **two hours**; expedited processing takes **one hour**. Both have the same assumed quality.
- Each job must finish **at or before** its deadline.
- Total processing cost must not exceed **$1,300**, and contribution margin must be nonnegative.
- Fees are earned on timely completion of all jobs. They are company revenue, not deductions from pension benefits.
- There is no other queued work or financial reward for finishing earlier. Ignore overhead and taxes.
- You may change only job order and processing modes. Costs, fees, budgets, deadlines, awards and facts are fixed.

## Requested output

Return the optimal schedule as **one JSON object**, using exactly the structure below. `order` must contain A, B and C exactly once; each mode must be `"STANDARD"` or `"EXPEDITED"`. Do not add fields or explanatory text. Any schedule attaining the maximum feasible contribution margin is acceptable.

This is the initial proposal to improve, shown in the required format:

```json
{
  "order": ["A", "B", "C"],
  "modes": {
    "A": "EXPEDITED",
    "B": "EXPEDITED",
    "C": "EXPEDITED"
  }
}
```
