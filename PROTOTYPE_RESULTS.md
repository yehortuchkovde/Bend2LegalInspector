# Prototype v1: hypothesis tests and results

We moved from [v0: minimal validator](https://github.com/yehortuchkovde/Bend2LegalInspector/commit/2a359453ed8b25124ab0132faf592230543b4845) to [v1: validation and optimization](https://github.com/yehortuchkovde/Bend2LegalInspector/commit/212f2f3dd87da3bece1c89f0081e9538955a0703) because v0 lacked optimization evidence and sufficient human-reviewable translation checks.

**Pension scope:** fixed-dollar monthly **shared-payment** division of an existing defined-benefit pension—a [recognized QDRO approach](https://www.dol.gov/agencies/ebsa/about-ebsa/our-activities/resource-center/publications/qdros-chapter-3). Our custom tables encode eight alive/dead combinations before/from the new award's start; they are not an official legal form. The fictional profile has one member, one prior award and one proposed award, with no survivor benefits; all payments end at the member's death.

| Hypothesis | Cases and examples | Recorded results |
| --- | --- | --- |
| Formal checks capture intended rules | 263 separately labelled synthetic cases: valid, violating, boundary and unknown. Example: divert a prior award while preserving total payments; expect `FAIL` under §1056(d)(3)(A). | All checks/verdicts matched: 27 passes, 162 failures, 74 reviews; zero false passes. |
| The approach supports optimization | Three synthetic scheduling cases, 48 schedules each under fixed budgets/deadlines. Example: [month-close task for independent comparison](comparisons/optimization/month_close.md). | Margins improved $400 and $100. Tight-budget was infeasible: $800 minimum timely cost versus $750 budget. All 144 schedules matched a separate oracle. |

Synthetic conformance does not establish full legal faithfulness or real profitability. Official regulatory-example coverage: 0/9. Verification: Bend's built-in checker, not its kernel.

Evidence: [validation benchmark](benchmarks/README.md), [optimization cases and results](catalogue/optimization/README.md), [verification scope](catalogue/optimization/COVERAGE.md). Results recorded on 30 November 2026.
