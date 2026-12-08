#!/usr/bin/env python3
"""Check the supplied JSON candidate against this fixed case using Bend."""

import argparse
import os
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[3]
sys.path.insert(0, str(ROOT))
import optimize


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('candidate', nargs='?', type=Path, default=HERE / 'answer.json')
    args = parser.parse_args()
    case = optimize.read_json(HERE / 'case.json')
    candidate = optimize.read_json(args.candidate)
    source = optimize.render_binding(case, candidate, candidate).replace(
        '../../../main.bend', '../../main.bend')
    source = source.replace(
        '# Immutable case/policy binding; checked against case.json by optimize.py.',
        '# Generated from the current case.json and supplied candidate JSON.')
    source += '''
law candidate_is_feasible:
  {A.ops_admitted(scenario(), proposed()) == True{} : Bool}
def candidate_is_feasible():
  {==}

# Compare cost, permitting any equally optimal candidate.
def has_optimal_cost(best: Maybe<&2, A.OpsPlan>) -> Bool:
  match best:
    case None{}:
      False{}
    case Some{plan}:
      Nat.is_eq(A.ops_cost(scenario(), proposed()), A.ops_cost(scenario(), plan))

law candidate_has_optimal_cost:
  {has_optimal_cost(A.ops_optimize(scenario())) == True{} : Bool}
def candidate_has_optimal_cost():
  {==}
'''
    with tempfile.TemporaryDirectory(prefix='verify_answer_', dir=ROOT / '.tools') as folder:
        path = Path(folder) / 'candidate.bend'
        path.write_text(source)
        result = subprocess.run(
            [str(optimize.BEND), str(path), '--check-only'], cwd=ROOT,
            text=True, capture_output=True, timeout=300,
            env={**os.environ, 'BEND_NO_TELEMETRY': '1'})
    print(result.stdout, end='')
    print(result.stderr, end='', file=sys.stderr)
    if result.returncode or 'ALL PROOFS CHECK' not in result.stdout:
        return result.returncode or 1
    print('VERIFIED: supplied JSON is feasible and has optimal cost for case.json.')
    print('Scope: Bend built-in checker; not kernel verification or full legal compliance.')
    return 0


if __name__ == '__main__':
    try:
        sys.exit(main())
    except (ValueError, KeyError, OSError, subprocess.TimeoutExpired) as exc:
        print(f'NOT VERIFIED: {exc}', file=sys.stderr)
        sys.exit(2)
