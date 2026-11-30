# Validation benchmark

**Balanced Exact Validation (BEV)** is this project's name for macro-averaged
exact match over the three reference classes:

`BEV = (exact_PASS / N_PASS + exact_FAIL / N_FAIL + exact_REVIEW / N_REVIEW) / 3`

A case is exact only when **every named check and the overall verdict** match
the frozen reference, with no execution/infrastructure error. JSON scores are
0–1; display as percentages. Missing reference classes make BEV undefined.
Returning review for everything cannot score above one third. This is a
conformance metric, not a validated estimate of real-world legal accuracy.

## Data and results

- [synthetic.jsonl](synthetic.jsonl): **263 unique inputs**; 27 expected passes,
  162 failures, 74 reviews. Labels combine the original manually authored cases
  with a separate Python oracle and explicit mutation tags. The generator never
  imports/runs the validator. Labels are not specialist-reviewed ground truth.
- [official_examples.jsonl](official_examples.jsonl): all **nine** examples in
  [29 CFR §2530.206](https://www.ecfr.gov/current/title-29/section-2530.206), with
  their actual, sometimes conditional conclusions. Three primary scenarios
  explicitly fail qualification; six give only partial conclusions. Alternative
  branches are retained, and no whole-order positive label is inferred.
  No faithful encoding exists in the current models:
  **coverage 0/9; accuracy unavailable**. They are excluded from synthetic BEV.
- [sources_manifest.json](sources_manifest.json): primary-source snapshots/hashes
  and the limited dataset search. No usable labelled full-order/payment dataset
  was identified. The Hugging Face search found two unrelated Q-Drone robotics
  datasets. This does not establish that no suitable corpus exists anywhere.
- [results.json](results.json), [predictions.jsonl](predictions.jsonl): observed
  scores, confusion matrix, per-family results, hashes, full vectors and witnesses.

Current synthetic result: **BEV 100%; zero false passes; 100% decidable-case
coverage**. Constant pass/review/fail baselines are reported to expose trivial
strategies. These baselines are not competing commercial products.

Additional metrics: false passes among reference non-passes; false rejections
of passing cases; unnecessary reviews on decidable cases; and the fraction of
cases containing expected failures for which every failure has a sourced witness.
Infrastructure failures count as errors even if they happen to return review.

## Reproduce and extend

Run `python3 benchmark.py --check` or `make test`. Evaluation reads frozen labels;
it never rewrites them. Data, generator, sources and implementation are hashed.
The metric has regression checks for constant strategies and incorrect failure
attribution despite a correct overall `FAIL`.

`python3 benchmarks/build_dataset.py` is an explicit authoring operation. It
refuses changed data under the same dataset version. Review label/coverage deltas
and increment the version before changing cases; never derive labels from output.

The cases cover Boolean gate combinations, one-cent boundaries, isolated and
coupled payment errors, every life state in both periods, state permutations,
missing/duplicate states and unknown/unsupported inputs. Valid amounts are small
(up to 100000 cents); the whole literal range and extraction accuracy are not tested.
There is no held-out or representative customer sample and no competitor comparison.

Dataset V2 preserves the synthetic cases/labels. It explicitly records the three
official primary-scenario failures that V1 retained only as predicate assertions;
this evidence correction does not change the synthetic score.

Next evidence priorities: independently reviewed real records; faithful encodings
of the nine official examples; timing/segregation and benefit-form models needed
for them. A perfect synthetic score does not close these gaps.
