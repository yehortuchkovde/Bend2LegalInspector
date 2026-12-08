# Our answer and verification: reordered close

For the [second independent task](../../reordered_close.md), our answer is [answer.json](answer.json): C expedited, A standard, B expedited, in that order. Completion times are 10:00, 12:00 and 13:00 UTC on 1 December 2026. Cost is **$1,074.35**; fees are $2,700; contribution margin is **$1,625.65**.

The fixed inputs are saved in [case.json](case.json). The original check used a temporary query; these files preserve a fresh verification using the existing `main.bend` checks and optimizer, with no rule changes.

- [verification.bend](verification.bend) checks admission, agreement with Bend's optimizer, exact cost and margin.
- [verification.json](verification.json) records the observed result and input/implementation hashes.
- [enumeration.json](enumeration.json) records all 48 independently computed expected reports alongside Bend's reports. All match; exactly one schedule is feasible, so that schedule is optimal in this model.

The comparison uses a separate Python arithmetic enumeration, not validator-derived labels. Pension facts, legal translation and equal processing quality remain supplied assumptions.

To check the **current contents of answer.json**, run from the repository root:

```sh
python3 comparisons/optimization/results/reordered_close/verify_answer.py
```

An optional argument selects another candidate JSON file. The adapter reads the fixed `case.json` and the supplied candidate, translates them to Bend, and invokes the local executable with `--check-only`. It checks feasibility and equality of candidate cost to the existing optimizer's result. It exits nonzero for a failed check; infrastructure errors do not establish nonoptimality. The JSON adapter remains outside the proof. Edits to `case.json` change the task being checked.

To check the saved embedded candidate snapshot directly in Bend:

```sh
./.tools/bend/bin/bend comparisons/optimization/results/reordered_close/verification.bend --check-only
./.tools/bend/bin/bend comparisons/optimization/results/reordered_close/verification.bend
```

The second command prints the 48 reports as a compact wire string. Verification uses Bend's built-in checker, **not kernel verification**. This standalone comparison is not registered in the optimization catalogue or imported by the root proof gate; the registered scenario count remains three.
