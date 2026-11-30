# Working on Bend2LegalInspector

Build a **validator** for a supplied pension-order/payment proposal. A successful proof establishes the named formal predicates for the named input and model. It does not establish compliance with all law, accurate document extraction or true source records.

## Start here

1. Read [human/PROBLEM_FRAMING.md](human/PROBLEM_FRAMING.md) and [human/INPUT-OUTPUT.md](human/INPUT-OUTPUT.md). Preserve their distinction between fixed facts, the draft order and candidate payments.
2. Read [antihuman/FORMALIZE_RULES.md](antihuman/FORMALIZE_RULES.md), [FILING.md](antihuman/FILING.md) and, for the real employer example, [FORMALIZE_CUSTOM_RULES.md](antihuman/FORMALIZE_CUSTOM_RULES.md).
3. Run `./.tools/bend/bin/bend version` and `./.tools/bend/bin/bend guide`. Read relevant definitions with `bend base Nat`, `bend base Bool`, etc., using that local executable. If missing, inspect `make setup` before running it. Do not silently update the compiler.
4. Inspect existing code and checks. Selected coverage is documented in `examples/minimal/COVERAGE.md` and `examples/payments/COVERAGE.md`; neither demonstration is a complete legal or real-employer profile. Benchmark results in `benchmarks/` measure synthetic conformance, not real-world legal accuracy.

## Files and iteration

- `main.bend`: pure model, paragraph-named checks and validator. `LAWS.bend`: universal statements and paired proof definitions. `tests.bend`: independently labelled examples. Keep this existing layout unless deliberately migrating it and its build targets together.
- Work one source paragraph at a time: retrieve primary text; list actor, trigger, duty, alternatives, exceptions and cross-references; state the predicate; implement the check; prove its relation to the predicate; test positive, negative, boundary and unknown cases; update coverage and human-facing limits.
- Every check, theorem and fixture must identify its source paragraph. Do not weaken a statement, omit a counterexample or change an expected result merely to make a proof pass.
- Keep legal rules, employer rules and submitted facts separate. Candidates cannot edit the rule set or profile. Acme is fictional; it is not a Marsh McLennan profile.
- Use exact cents and explicit calendars. Avoid wrapping arithmetic. `Nat.sub` saturates: establish available funds before subtraction. Validate uniqueness/completeness of the eight states and prove their connection to all payment periods in the supported constant-payment model.

## Evidence and claims

Primary statutes/regulations control legal meaning; employer documents supply plan facts/procedures. Agency guidance explains interpretation. Human summaries and LLM output are navigation aids, not legal ground truth. Read linked paragraphs, surrounding exceptions and commencement/version notes directly. Record source URL, edition/date, retrieved bytes' hash and interpretation choices before implementing. Changed source text requires an explicit rule-set version and coverage delta.

Use the regulation's worked examples with their actual, sometimes partial, conclusions. Separate official examples, synthetic mutations and specialist-labelled historical decisions. Never use the validator's own output as a fixture label.

Report `PASS_SELECTED`, `FAIL` with a sourced witness, or `NEEDS_REVIEW`. List checked constraints, exclusions, source/profile/input versions and external assumptions. A missing fact, unsupported structure or unresolved interpretation must not become a pass or an invented legal violation. Draft review does not authorise payment or filing. Do not submit documents or contact anyone without explicit authorisation.

## Verification

Run `make prove` and `make test` after changes. They currently use `--check-only`; report that scope accurately. Before claiming kernel-verified coverage, also run:

```sh
./.tools/bend/bin/bend LAWS.bend --verdict
./.tools/bend/bin/bend tests.bend --verdict
```

For Bend **2.0.40**, the attempted kernel check required **Lean 4.34.0** (`leanprover/lean4:v4.34.0`) or a compatible prebuilt kernel via `BENDTT`; Lean was absent on 30 November 2026. Recheck the environment rather than treating this note as permanent. Follow the executable's diagnostic for installation; do not claim the stronger check passed when infrastructure failed. If introducing `PROOF.bend`, import all statements and update the commands to check that entry point.

No proof holes, unsafe recursion, fabricated axioms, foreign implementations in the proof path, or unchecked legal assumptions disguised as proofs. Truth of records and fidelity of legal/document translation remain explicit trust boundaries even after kernel verification.
