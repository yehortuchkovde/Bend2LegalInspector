# Independent optimization comparisons

| Task | Model | Our saved answer / evidence |
| --- | --- | --- |
| [Month-close](month_close.md) | Three jobs, one team, two modes | [Registered catalogue result](../../catalogue/optimization/month_close/result.json) |
| [Reordered close](reordered_close.md) | Three jobs, tighter budget and different deadlines | [Answer and verification](results/reordered_close/README.md) |
| [20-job close](large_close/task.md) | Two teams, releases, 28 dependencies, sequence-dependent setup, labor quota | [Answer and verification](large_close/results/README.md) |

Send the task and its linked input JSON to the independent solver. Keep our results and formal model separate from the solver-facing packet. No new external comparison result is implied by listing these tasks.

The legacy optimization catalogue still contains three registered scenarios and 144 enumerated schedules. These comparison tasks are separate; the 20-job task has a new scheduling model and does not expand legal coverage. Complexity of the specification does not establish computational difficulty or an advantage over conventional solvers.
