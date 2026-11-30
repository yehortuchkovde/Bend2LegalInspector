# Bend2LegalInspector

Minimal validator for three selected pension-order/payment constraints.
Scope and fixed wording: [examples/minimal/CUSTOM_RULES.md](examples/minimal/CUSTOM_RULES.md).

**Covered:** Prior-award protection (R1), appeal expiry or both waivers (R2), and
completed/received election paperwork (R3). Universal soundness/completeness,
acceptance as their conjunction, unknown-input handling, and 14 full-vector
fixtures pass Bend's built-in checker. Each source paragraph remains partially covered.

**Future iterations:** Calendar calculations and active appeals; remaining
qualification, benefit-form and actuarial rules; actual payments across all eight
life states; a complete employer profile and jurisdiction-specific filing checks.
Also strengthen document-to-JSON fidelity and evidence validation, and run kernel verification.

**Key insights:** Keep reference facts separate from proposals and legal failures
separate from procedural blocks. Label expected results independently and check
the whole vector. Unknown means review. Proofs establish named predicates under
assumptions; they do not establish true records, all-law compliance or payment authority.

- `main.bend` — implementation.
- `LAWS.bend` — properties and their formal proofs.
- `tests.bend` — complete expected result vectors for labelled examples.
- `validate.py` — a Python 3 standard-library JSON adapter; rule evaluation is in Bend.

```sh
make setup   # install Bend locally; inspect before running, since it can update Bend
make prove   # check the implementation and all declared proofs
make test    # check Bend examples and the actual JSON fixtures
python3 validate.py examples/minimal/proposal.json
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

Setup uses the [official Bend installer](https://bend-lang.com/install.sh), which
requires Linux or macOS, `curl`, `tar`, and `sha256sum` or `shasum`.
