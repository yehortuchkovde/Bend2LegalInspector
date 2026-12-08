# Independent optimization comparison: reordered close

This is a new synthetic comparison task using the existing three-job scheduling model. It is not yet a registered fourth catalogue case.

## Task

A fictional pension-order processing company must complete jobs A, B and C. Maximize contribution margin: fixed service fees minus variable processing costs. Choose only the job order and each job's processing mode.

All jobs are available at **09:00 UTC on 1 December 2026**. One team processes them sequentially, exactly once each, without interruption or idle time. Standard processing takes two hours; expedited processing takes one hour, with the same assumed quality. Completion at the deadline is allowed.

| Job | Service fee | Standard cost | Expedited cost | Completion deadline, UTC |
| --- | ---: | ---: | ---: | --- |
| A | $1,000.00 | $237.40 | $409.65 | 12:00 |
| B | $900.00 | $264.10 | $389.85 | 13:00 |
| C | $800.00 | $178.50 | $447.10 | 10:00 |

All deadlines are on 1 December 2026. Total processing cost must be at most **$1,100.00**, and contribution margin must be nonnegative. Fees are earned on timely completion of all jobs. There is no other queued work or financial reward for finishing earlier. Ignore overhead and taxes. Fees are company revenue, not pension deductions. Use exact cents.

## Fixed legal and procedural context

The company requires preservation of the unchanged prior pension award, an expired appeal window or receipt of both parties' written appeal waivers, and complete/received election paperwork. These are selected fragments of [29 USC §1056(d)(3)(D)(iii)](https://uscode.house.gov/us/usc/119-118/t29/s1056/) and the [29 January 2026 Marsh procedures, I.7 and II.3](https://clients.qdros.com/clients/mmc/db-procedures_1.29.2026.pdf), adopted as synthetic intake policy.

| Job | Monthly pension | Prior award | Proposed new award | Appeal status |
| --- | ---: | ---: | ---: | --- |
| A | $1,000 | $300 | $500 | Expired; neither waiver received |
| B | $1,200 | $200 | $600 | Unexpired; both written waivers received |
| C | $800 | $0 | $400 | Expired; neither waiver received |

All paperwork is complete and received; no active appeals or unknown facts exist. Other qualification/commencement requirements are assumed satisfied. No pension payment tables need to be constructed. These are partial checks, not a complete legal assessment. Every fact, fee, cost, deadline and budget is fixed.

## Output

Return only one JSON object with exactly two fields: `order` and `modes`. `order` must contain `"A"`, `"B"` and `"C"` exactly once. `modes` must map each of those job IDs to either `"STANDARD"` or `"EXPEDITED"`. Use the same candidate schema as the [first comparison task](month_close.md); do not include costs, explanations or additional fields. Return a feasible schedule with maximum contribution margin.
