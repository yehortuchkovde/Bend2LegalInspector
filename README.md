# Bend2LegalInspector

Validator for selected pension-order/payment constraints, with two explicit demo profiles.
Scope: [three-check demo](examples/minimal/CUSTOM_RULES.md) and
[fictional Acme payment tables](examples/payments/CUSTOM_RULES.md).

**Covered:** The original prior-award/appeal/paperwork checks, plus actual prior/new
payments and total allocation in all eight life states, before and from the new
start. Universal proofs connect accepted tables to every supported monthly period.
Missing/duplicate states and unknown facts require review. Legal coverage is partial.

**Benchmark:** [Balanced Exact Validation](benchmarks/README.md) measures complete
vectors and verdicts across 263 frozen synthetic cases. Current score: 100%, zero
false passes. Public regulatory-example coverage is **0/9**; this is synthetic
conformance, not real-world legal accuracy or evidence of superiority to other software.

**Future iterations:** Calendar calculations and active appeals; remaining
qualification, benefit-form and actuarial rules; faithfully encoded public examples
and independently reviewed real cases; a complete employer profile and jurisdiction-specific filing checks.
Also strengthen document-to-JSON fidelity and evidence validation, and run kernel verification.

**Key insights:** Keep reference facts separate from proposals and legal failures
separate from procedural blocks. Label expected results independently and check
the whole vector. Unknown means review. Proofs establish named predicates under
assumptions; they do not establish true records, all-law compliance or payment authority.

**Optimization:** The [use-case catalogue](catalogue/README.md) adds company
budget/SLA constraints case by case, without adding statutory coverage. Two
48-schedule examples increase contribution margin by $400 and $100; another is
proved infeasible under its fixed budget. These are synthetic economics, not
measured customer profit. See the [optimization model and proof scope](catalogue/optimization/README.md).

The [independent comparison tasks](comparisons/optimization/README.md) include a
new 20-job/two-team scheduling model, a saved answer and a Bend-checkable cost
bound. It adds business constraints without expanding legal coverage; greater
specification complexity does not establish solver difficulty or superiority.

- `main.bend` — implementation.
- `LAWS.bend` — properties and their formal proofs.
- `tests.bend` — complete expected result vectors for labelled examples.
- `validate.py` — a Python 3 standard-library JSON adapter; rule evaluation is in Bend.

```sh
make setup   # install Bend locally; inspect before running, since it can update Bend
make prove   # check the implementation and all declared proofs
make test    # check Bend examples and the actual JSON fixtures
python3 validate.py examples/minimal/proposal.json
python3 validate.py examples/payments/proposal.json
python3 optimize.py month_close
```

`prove` uses Bend's built-in checker with `--check-only`. It checks types,
termination, and proofs without executing `main` or building a native executable.
No kernel-verification claim is made. JSON parsing/encoding and source fidelity
remain outside the formal proof. CLI exit codes: 0 `PASS_SELECTED`, 1 `FAIL`,
2 `NEEDS_REVIEW`. No result authorises payment or filing.

Inspect [the proposal](examples/minimal/proposal.json), [labelled cases](examples/minimal/cases/),
[independently authored expectations](examples/minimal/expected_results.json),
and [coverage/verification](examples/minimal/COVERAGE.md). The demonstration is
not a complete Marsh plan profile or a check of all law.
The [payment extension](examples/payments/COVERAGE.md) uses fictional Acme terms;
its broader payment checks do not expand Marsh coverage. Benchmark data, independent
label provenance, observed predictions and remaining public-example gaps are in
[benchmarks/](benchmarks/README.md).

Setup uses the [official Bend installer](https://bend-lang.com/install.sh), which
requires Linux or macOS, `curl`, `tar`, and `sha256sum` or `shasum`.
