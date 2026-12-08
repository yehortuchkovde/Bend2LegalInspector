# Our answer and verification: 20-job close

The [answer](answer.json) costs **15,815 cents ($158.15)**, earns 40,000 cents in fixed fees, and yields **24,185 cents ($241.85)** contribution margin. It uses exactly 90 processing slots. The [verification report](verification.json) records the current candidate, policy and implementation hashes.

From the repository root, check the actual JSON file:

```sh
python3 comparisons/optimization/large_close/verify.py comparisons/optimization/large_close/results/answer.json
```

Replace the final path to check an external answer. The candidate may change team assignment, ordering, mode and setup start times only. The driver validates the schema, checks fixed-case hashes and its JSON/Bend binding, calls Bend, and compares the complete report with separate Python arithmetic. Infrastructure errors and unknown inputs return `NEEDS_REVIEW`, never an optimality claim. A valid but more expensive schedule returns `PASS_SELECTED` with `SUBOPTIMAL`; an infeasible schedule reports failed business constraints with concrete witnesses.

The default output is a short human-readable verdict and list of what was validated. Add `--json` for the full audit JSON with hashes, or `--save-report` to save it to `results/verification.json`.

To check the saved proof directly:

```sh
./.tools/bend/bin/bend comparisons/optimization/large_close/results/candidate_certificate.bend --check-only
```

That file embeds the saved candidate. Use the Python command to check edits to `answer.json`. The adapter is outside the proof. Neither command establishes all-law compliance, true source records, or permission to pay/file.

## Why the answer is optimal

For each fixed job, take the smaller of `standard_cost + 100 × standard_duration` and `expedited_cost + 100 × expedited_duration`. Those 20 minimum adjusted costs sum to **24,815 cents**. A universal Bend theorem proves, for every assignment of modes, that:

`cost + 100 × processing_slots >= 24,815`.

Every admitted schedule must satisfy the separate 90-slot processing quota. Therefore every feasible schedule costs at least **24,815 − 100 × 90 = 15,815 cents**. Our feasible answer attains that bound. The proof covers other team assignments, orderings, starts and modes; it does not enumerate those schedules or assume that a search found the optimum. The resource relaxation is a sufficient certificate for this case; it is not guaranteed to be tight for arbitrary future cases.

The universal arithmetic and mode proofs are in [scheduling/LAWS.bend](../../../../scheduling/LAWS.bend); the fixed-data certificate and stronger resource-feasible lower bound are in [the case laws](../LAWS.bend). Root `make prove` imports them. Root `make test` includes six small Bend boundary/mutation fixtures and full-report comparisons against [a separate arithmetic oracle](../oracle.py), including infeasible and feasible-but-suboptimal candidates.

## Evidence and limits

This uses Bend 2.0.40's built-in `--check-only`, **not kernel verification**. A concrete symbolic specialization of the complete timeline implication hit the compiler's stack limit. The retained proof uses the stronger all-mode resource theorem, plus a generic proved admission-to-resource implication and a closed feasible-candidate check. No candidate space or business rule was reduced to work around that limit.

The case is intentionally synthetic. [generate.py](../generate.py) authored fixed facts, constraints and a planted feasible schedule without consulting validator outputs. The planted schedule predates the formal implementation and is not specialist-labelled legal ground truth. [solve.py](../solve.py) separately implemented a conventional relaxation and backtracking search without importing Bend or its model; it recovered the same schedule. The generator and solver were co-authored for this prototype, and the solver uses the author-selected resource price of 100 cents/slot: this is not a blind independent baseline. [solver_trace.json](solver_trace.json) records **21 search nodes and about 0.0008 seconds** for the initial run. This instance is considerably more involved to specify and validate than the 48-schedule examples, but **computational hardness and superiority over conventional AI/optimization are not demonstrated**. No external AI has yet been evaluated on it.

Case/profile/source versions and hashes are in [manifest.json](../manifest.json). Setup costs, fees, productivity, quota, equal quality, qualification and record truth are external assumptions. The task adds business scheduling constraints and no legal paragraphs. Faithful legal translation, extraction and representative real-world performance remain separate evidence requirements.
