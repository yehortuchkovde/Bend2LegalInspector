# Independent optimization task: 20-job pension processing close

Use this task and [case.json](case.json) only; our answer and formal certificates are kept separately in `results/`. This is a new synthetic business case, not a held-out benchmark or a real employer profile.

Find a feasible schedule with **maximum contribution margin**: total fixed service fees minus total processing costs. Complete all 20 jobs; do not change facts or policies. No reward is paid for finishing early. Fees are company revenue, not pension deductions. Overhead, taxes, uncertain quality and verification of source records are outside this model.

## Fixed rules

- **L1 — Intake:** preserve prior pension rights; the appeal window must have expired or both written waivers must be received; election paperwork must be complete and received. These reuse selected fragments of 29 USC §1056(d)(3)(D)(iii) and the 29 January 2026 Marsh procedures I.7 and II.3. All 20 supplied proposals pass those selected checks, with no active appeals; other qualification and commencement eligibility are assumptions. This is company intake policy, not complete legal coverage or a prohibition on preliminary review.
- **S1 — Staffing:** two identical teams, T1 and T2. Assign every job to exactly one team, exactly once. Each team works sequentially; no interruption, migration or overlap is allowed. Idle time is allowed.
- **R1 — Releases:** each job has a release slot. Its setup cannot start before release.
- **D1 — Deadlines:** each job must finish at or before its deadline and the common horizon, slot 59.
- **P1 — Dependencies:** each predecessor must finish before or at the successor's **setup start**, even across teams. The 28 edges in `case.json` all apply.
- **T1 — Setup:** before the first job on each team, setup takes one slot. For later jobs, use the matrix below, based on the immediately preceding job on that same team. Setup occupies the team, cannot overlap processing, and is followed immediately by that job's processing. It cannot be done in advance during a gap. Setup has no separate monetary charge.
- **W1 — Labor quota:** combined **processing** time across both teams must be at most **90 slots**. Setup and idle time are excluded from this quota but included in elapsed time and deadlines. This is a separate business limit, not a statutory rule.
- **B1/F1 — Money:** processing costs must total at most **16,815 cents**; fees must cover costs. Use exact integer cents. All jobs must finish on time to earn the assumed fees.

Every scheduling choice is in 15-minute slots. Slot 0 is **08:00 UTC on 1 December 2026**; all times use that same date. A queue item's `start_slot` means **setup start**. Its finish is `start_slot + setup_slots + selected_processing_duration`. Processing mode changes duration and cost, with equal assumed quality.

## Setup matrix

Rows are the preceding family, columns the next family. Families are 0–3.

| From / to | 0 | 1 | 2 | 3 |
| --- | ---: | ---: | ---: | ---: |
| 0 | 2 | 1 | 4 | 2 |
| 1 | 2 | 3 | 1 | 2 |
| 2 | 2 | 3 | 4 | 1 |
| 3 | 1 | 3 | 4 | 2 |

## Jobs

Durations, release and deadline are in slots. All money columns are integer cents. Every job earns 2,000 cents on timely completion.

| Job | Family | Release | Deadline | Standard time | Fast time | Standard cost | Fast cost |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| J01 | 1 | 3 | 14 | 7 | 4 | 855 | 1129 |
| J02 | 1 | 34 | 43 | 6 | 2 | 510 | 915 |
| J03 | 0 | 0 | 7 | 6 | 3 | 535 | 863 |
| J04 | 3 | 6 | 11 | 6 | 2 | 455 | 823 |
| J05 | 3 | 37 | 44 | 6 | 2 | 660 | 1047 |
| J06 | 2 | 41 | 48 | 6 | 2 | 570 | 995 |
| J07 | 0 | 27 | 32 | 7 | 3 | 605 | 991 |
| J08 | 0 | 8 | 17 | 8 | 2 | 640 | 1227 |
| J09 | 1 | 47 | 57 | 5 | 4 | 410 | 538 |
| J10 | 1 | 12 | 23 | 7 | 3 | 530 | 937 |
| J11 | 3 | 22 | 29 | 6 | 3 | 570 | 861 |
| J12 | 0 | 28 | 35 | 8 | 4 | 870 | 1258 |
| J13 | 2 | 32 | 40 | 6 | 4 | 705 | 889 |
| J14 | 2 | 0 | 9 | 7 | 2 | 660 | 1179 |
| J15 | 2 | 10 | 21 | 8 | 4 | 715 | 1138 |
| J16 | 0 | 42 | 53 | 7 | 2 | 730 | 1262 |
| J17 | 3 | 47 | 53 | 6 | 4 | 485 | 676 |
| J18 | 2 | 18 | 26 | 6 | 2 | 400 | 769 |
| J19 | 3 | 18 | 28 | 5 | 3 | 605 | 811 |
| J20 | 1 | 30 | 37 | 8 | 3 | 410 | 880 |

Dependencies (`before → after`): J18 → J11, J01 → J12, J04 → J05, J04 → J13, J03 → J01, J04 → J06, J13 → J06, J12 → J05, J11 → J20, J03 → J12, J11 → J12, J08 → J20, J10 → J18, J20 → J05, J11 → J17, J19 → J12, J06 → J09, J14 → J10, J01 → J17, J11 → J05, J04 → J12, J19 → J02, J01 → J18, J07 → J06, J18 → J09, J07 → J13, J03 → J17, J10 → J05.

## Output

Return **only JSON**, with exactly this structure:

```json
{
  "teams": {
    "T1": [
      {"job_id": "J01", "mode": "STANDARD", "start_slot": 0}
    ],
    "T2": []
  }
}
```

This shows the schema only; it is incomplete and is not a proposed schedule. Include all J01–J20 exactly once across the two arrays. Each array lists execution order. Use only `STANDARD` or `EXPEDITED`, and nonnegative integer `start_slot` values. Include no costs, policy edits, explanation or extra fields. Any feasible schedule attaining the optimum is acceptable.
