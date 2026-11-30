# Company processing optimization

Fictional Acme sells three commencement-ready processing packages. Fees, costs
and review durations are synthetic assumptions, not market observations. The
company may choose job order and standard/expedited service; it cannot change
awards, prior rights, legal facts, service fees, budgets or deadlines.

The category is exactly three mandatory jobs, one nonpreemptive team, no idle
time, standard duration two one-hour slots and expedited duration one slot.
Six orders times eight mode assignments give **48 schedules**. All cases share
this category; their ad hoc laws are separate, versioned case inputs.

| Case | Its own budget/deadlines | Initially proposed cost → optimal cost | Contribution margin |
| --- | --- | --- | --- |
| [month_close](month_close/AD_HOC_LAWS.md) | $1,300; A/B/C by slots 2/3/5 | $1,200 → $800 | $1,500 → $1,900 |
| [early_close](early_close/AD_HOC_LAWS.md) | $1,100; A/B/C by slots 2/3/4 | $1,000 → $900 | $1,700 → $1,800 |
| [tight_budget](tight_budget/AD_HOC_LAWS.md) | $750; A/B/C by slots 2/3/5 | No feasible schedule | Minimum timely cost $800; $50 shortfall |

In month-close, standard service for all jobs would cost $600 but miss B's and
C's deadlines. Expediting only B meets every deadline for $800. Early-close needs
two expedited jobs; B and C are the cheapest pair that works. The proofs establish
these conclusions across every order/mode combination, not just these examples.

All three jobs must pass the **existing selected** R1/R2/R3 checks, as an intake
policy for this category. Those legal fragments do not themselves prohibit doing
preliminary review earlier. Qualification, other eligibility, accurate records,
and equal output quality in both service modes are external assumptions.

Contribution margin is fixed service fees minus variable processing cost, with
funds established before subtraction. It excludes overhead, taxes and risk costs.
Fees are external company revenue, not deductions from pension awards. The
category has no other queued work or opportunity value for hours freed by rushing.
Every job must finish by its stated service deadline to earn the assumed fees.
These are company SLAs, not statutory deadlines. An explicit six-hour UTC calendar
is supplied; no general legal calendar calculation is added.

Optimality is restricted to this category and these fixed case policies. It is
not a claim about arbitrary staffing, outsourcing, continuous-time schedules or
real-world profit. Any policy revision creates a new case/version. Tight-budget
infeasibility must be reported, not silently repaired.

## AI and Bend workflow

The AI agent authored a feasible initial proposal, the case-specific business
rules and a cheaper revised proposal. It then used Bend's finite search and
checker to verify the result. `ai_trace.json` in each case records the actual
rejected claim that the initial plan was already optimal, its feasible cheaper
counterexample, and the final candidate. No external AI invocation is claimed.

Each case keeps its formal B1/T1 laws and global optimality proof in its own
`LAWS.bend`, imported by the root proof gate. The type `OpsPlan` covers six orders
and eight mode combinations; the generic completeness/uniqueness law checks all
48 occur exactly once. For every admitted schedule, the case certificate proves
the proposed plan has no greater cost and no smaller contribution margin.
It also proves feasibility and agreement with the executed search result.

`oracle_enumeration.json` is a separate arithmetic enumeration of all 48 plans;
its labels never use Bend output. Runtime tests compare the complete constraint,
cost, margin and finish-time records for all 144 schedules across the catalogue.
`guarded_margin_cents` in the oracle is arithmetic margin when funded; the CLI
reports earned contribution only for admitted schedules.

Inspect the [observed results](results.json), each case's `initial_result.json`
and `result.json`, and the [coverage, metrics and next iterations](COVERAGE.md).
The optimum has zero cost gap; the feasible initial proposals have $400 and $100
gaps. No optimum or gap is reported for the infeasible case.

```sh
python3 optimize.py month_close
python3 optimize.py early_close --candidate catalogue/optimization/early_close/initial_plan.json
python3 optimize.py tight_budget
```

The CLI checks the case's proof certificate before claiming optimality. Cases,
ad hoc wording, native bindings and expected data are hash-bound; candidates can
edit only order/modes. `make prove` and `make test` remain the project commands.
Proof scope is Bend's built-in `--check-only`, not kernel verification.

Technical limit: Bend 2.0.40 can overflow its stack comparing/printing large nested
unary naturals. Prices and constraints were kept unchanged. Reports use a lossless
scalar wire representation; exact profit/cost claims use `Nat.is_eq`, with proved
reflection back to ordinary equality. This does not relax a business constraint.
