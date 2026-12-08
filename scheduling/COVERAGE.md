# Scheduling extension: LARGE_CLOSE_POLICY_V1

Source: [fixed synthetic policy](../comparisons/optimization/large_close/task.md), with retrieved/local bytes pinned in its [manifest](../comparisons/optimization/large_close/manifest.json). This is an authored business specification, not legislation or a real employer procedure. The legal L1 inputs reuse the original `DEMO_MMC_STYLE_V1` profile and its saved source manifest unchanged.

| Source unit | Check / model | Evidence | Limits |
| --- | --- | --- | --- |
| L1 | `common` calls the original pension validator for all jobs | Original source-specific proofs/tests retained; new positive 20-job check | Three selected fragments only; facts, eligibility and extraction assumed |
| S1 | Positional canonical entries, length equality, `previous_ok`, `pairs` | Small boundary and false-first-job tests; 20-job mutations; schema omissions/duplicates rejected | Two identical teams; nonpreemptive jobs; adapter translation trusted |
| R1/D1 | `timeline` enforces release before setup, deadline/horizon after setup+work | Exact-boundary and one-slot mutations | Integer UTC slots only; no statutory calendar claim |
| P1 | `dependencies` compares predecessor finish with successor setup start | Independent arithmetic and one-slot mutations | Fixed acyclic edges; no partial completion |
| T1 | `setup` uses fixed matrix and immediate predecessor, checked by `pairs` | Wrong predecessor/first claim, overlap and boundary fixtures | One-slot first setup, contiguous setup then processing; no anticipatory setup |
| W1 | `work` and first report gate | Universal `admission_requires_resource_limit`; quota boundary | Explicit processing quota, not an inferred statutory limit |
| B1/F1 | Exact `expense`, budget and fee comparisons | One-cent boundary and infeasible/suboptimal mutations | No overhead, quality, risk or opportunity cost |
| Objective | Per-job minima, `all_modes_dual_bound`, `resource_lower_bound` | Universal proofs, fixed-data credit, admitted candidate attaining bound | Sufficient resource relaxation; future instances can have a gap |

The scheduling checks are executable constraints with synthetic conformance tests; no new universal soundness/completeness equivalence is claimed for the full team timeline checker. The universal mathematical result is the cost lower bound for all mode lists satisfying W1, linked to admission by a generic theorem. The concrete submitted schedule is separately checked for all timeline/dependency constraints.

Proof and example entry points remain root `LAWS.bend` and `tests.bend`; both import this extension. No `PROOF.bend` or foreign/unsafe proof implementation is introduced. Built-in checker scope only; no kernel claim. Root `make test` additionally checks the adapter/native reports against a separate oracle. The adapter, source-to-policy fidelity and truth of supplied records remain trust boundaries.

Verification on 8 December 2026: `make prove` and `make test` passed with local Bend 2.0.40. The new suite matched all 24 full reports against independent arithmetic, rejected three malformed/override input forms, and passed six small Bend boundary/mutation assertions. The existing 263-case validation benchmark and all 144 legacy optimization schedules still matched. A separate CLI check of a feasible 16,143-cent candidate returned `SUBOPTIMAL` against the 15,815-cent attained bound. No kernel-verification run or claim was added.
