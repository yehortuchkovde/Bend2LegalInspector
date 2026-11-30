# Optimization coverage and limits

This slice reuses the selected R1/R2/R3 legal/procedure checks unchanged. It adds
three synthetic company cases, each with its own immutable budget, service
deadlines and business instructions. No additional statutory paragraph is covered.

The supported category contains exactly 48 schedules: three mandatory jobs, one
team, six orders, two modes per job, no interruption or idle time. Exact cents
and explicit UTC slots determine variable costs, completion times and contribution
margin. The candidate controls only job order and modes.

The first two case certificates establish an admitted proposed schedule, agreement
with the executed Bend optimizer, a strict improvement over the initial schedule,
and minimum cost / maximum contribution over **every typed schedule**. The third
establishes that every schedule fails its fixed policy, and proves an attained
$800 minimum timely cost against a $750 ceiling. Its acceptance implications are
vacuous, so the separate infeasibility and attained-bound proofs matter.

The root laws also check that the search enumeration contains each typed schedule
exactly once and that unavailable common-check evidence blocks the solver.
Case certificates live beside their own [ad hoc laws](README.md), rather than
becoming global employer or legal rules.

Isolation limits are explicit: month-close's $1,300 budget is nonbinding at these
rates; early-close includes budget-only failures, and tight-budget has timely
plans that fail only its budget. Funding cannot fail in any of these fixed cases:
even the $1,200 maximum cost is below $2,700 fees. No rates are changed to invent
that counterexample. Staffing/completeness is enforced by the candidate type and
input rejection; all legal facts remain fixed and their existing fixtures remain
the legal-check tests.

**Metrics:** complete-plan agreement compares every constraint, admission result,
cost, guarded margin and completion time against the independently labelled
enumeration: 144 plans across three cases. Optimality gap is candidate cost minus
minimum feasible cost, measured in cents; it is defined only for admitted plans.
The proposed optimal plans have zero gap; initial gaps are 40000 and 10000 cents.
An infeasible case has no optimality-gap score. These are synthetic model metrics,
not estimates of legal accuracy or actual company profitability.

**Verification, 30 November 2026:** `make prove` and `make test` passed with local
Bend 2.0.40. The proof entry point contains/imports 91 laws (53 retained, 38 added);
the test entry point has 30 complete-report assertions (24 retained, six added).
The 263-case validation benchmark retained 100% balanced exact validation and
zero false passes; public regulatory-example coverage remains 0/9. Optimization
runtime agreement was 144/144, including 10, four and zero feasible schedules in
the respective cases. Default CLI runs returned `PASS_SELECTED`, `PASS_SELECTED`
and `NEEDS_REVIEW`; explicit initial candidates were feasible but suboptimal.
Saved reports include source/model/policy hashes and the exact completion times.
The actual failed initial-optimality claims are retained in `ai_trace.json`.

These are built-in `--check-only` results. `bend tests.bend --verdict`, retried
with cache-write permission, reached BendTT's infrastructure error because Lean
was absent; the diagnostic requires Lean 4.34.0 or a compatible prebuilt kernel.
The root `LAWS.bend --verdict` attempt initially hit the sandbox's read-only cache;
its permitted rerun was stopped after the missing dependency was established.
Neither kernel command passed. No kernel-verified result is claimed.

**Next iterations:** obtain company-approved costs, productivity, fee conditions
and independently reviewed cases; model quality differences and uncertain durations;
then extend to more jobs, staffing, release times and permitted interruptions.
Each larger category needs a new completeness/optimality argument. Document
extraction, actual records and the remaining legal collection stay separate work.
Kernel verification remains a separate verification step.

**Key insight:** an AI may propose or revise a plan, while the checker establishes
feasibility and the exact scope of optimality. A failed budget must remain a failed
budget; changing policy requires a new case/version. The present demonstration
establishes this workflow within a small finite model. It does not establish a
unique commercial capability or superiority to existing optimization software.
