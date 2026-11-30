"""Build frozen synthetic conformance cases. Never imports/runs the validator.

Labels follow declared source predicates/profile terms and explicit mutation tags.
This oracle was written separately from Bend; shared interpretation errors remain possible.
"""

import copy
import hashlib
import itertools
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
HERE = Path(__file__).resolve().parent
DATASET_VERSION = 'QDRO_CONFORMANCE_V2'
P, F, U = 'PASS', 'FAIL', 'NEEDS_REVIEW'
records = []
seen = {}


def emit(name, family, document, vector, verdict, sources, note=''):
    raw = json.dumps(document, sort_keys=True, separators=(',', ':'))
    fingerprint = hashlib.sha256(raw.encode()).hexdigest()
    gold = {'vector': vector, 'verdict': verdict}
    if fingerprint in seen:
        assert seen[fingerprint] == gold, ('conflicting independent labels', name)
        return
    seen[fingerprint] = gold
    records.append({'id': name, 'kind': 'synthetic', 'family': family, 'input': document,
                    'input_canonical_sha256': fingerprint, 'expected': gold,
                    'source_units': sources, 'label_note': note})


def conclusion(vector):
    if U in vector.values():
        return U
    return 'FAIL' if F in vector.values() else 'PASS_SELECTED'


# Previously fixed examples retain their original labels, unchanged.
for subdir in ('minimal', 'payments'):
    directory = ROOT / 'examples' / subdir
    expected = json.loads((directory / 'expected_results.json').read_text())
    for name, label in expected['cases'].items():
        emit(subdir + '_' + name, subdir + '_hand_labelled',
             json.loads((directory / 'cases' / f'{name}.json').read_text()),
             label['vector'], label['verdict'], list(expected['citations'].values()),
             'Previously authored full-vector fixture; not a specialist-labelled real decision.')

# All 8 appeal-evidence combinations x 2 paperwork values x 3 capacity boundaries.
# The explicit truth table is independent of main.bend/check_mmc_db_I_7.
appeal_labels = {(False, False, False): F, (False, False, True): F,
                 (False, True, False): F, (False, True, True): P,
                 (True, False, False): P, (True, False, True): P,
                 (True, True, False): P, (True, True, True): P}
base = json.loads((ROOT / 'examples/minimal/proposal.json').read_text())
for capacity, award in [('fits', 500), ('equal', 700), ('exceeds', 701)]:
    for bits in itertools.product((False, True), repeat=4):
        expired, participant, recipient, paperwork = bits
        doc = copy.deepcopy(base)
        doc['facts'].update(monthly_pension_cents=1000, prior_award_cents=300,
                            appeal_window_expired=expired, participant_written_waiver_received=participant,
                            recipient_written_waiver_received=recipient,
                            election_paperwork_complete_and_received=paperwork)
        doc['proposal']['new_monthly_award_cents'] = award
        vector = {'R1': F if capacity == 'exceeds' else P,
                  'R2': appeal_labels[(expired, participant, recipient)], 'R3': P if paperwork else F}
        emit('gates_' + capacity + '_' + ''.join(str(int(b)) for b in bits), 'gate_combinations',
             doc, vector, conclusion(vector), ['29 USC 1056(d)(3)(D)(iii)', 'Marsh I.7', 'Marsh II.3'])

# Small exact cents keep the benchmark cheap; supplied table values remain actual candidates.
states = list(itertools.product((True, False), repeat=3))


def payment_document(pension=1000, prior=300, award=500, start=3):
    def rows(new):
        out = []
        for member, old, recipient in states:
            q = prior if member and old else 0
            n = new if member and recipient else 0
            out.append({'member_alive': member, 'prior_alive': old, 'new_alive': recipient,
                        'member_cents': pension - q - n if member else 0, 'prior_cents': q, 'new_cents': n})
        return out
    return {'profile_id': 'ACME_SHARED_V1', 'facts': {'monthly_pension_cents': pension, 'prior_award_cents': prior},
            'proposal': {'new_monthly_award_cents': award, 'new_start_period': start,
                         'before_start_payments': rows(0), 'from_start_payments': rows(award)}}


payment_keys = ('R1', 'A_PRIOR', 'A_NEW', 'A_TOTAL', 'STATES')
payment_sources = ['29 USC 1056(d)(3)(A)', '29 USC 1056(d)(3)(D)(iii)', 'ACME_SHARED_V1 fixed terms']
for table in ('before_start_payments', 'from_start_payments'):
    for index, state in enumerate(states):
        for corrupt_prior, corrupt_new, corrupt_total in itertools.product((False, True), repeat=3):
            doc = payment_document()
            row = doc['proposal'][table][index]
            coupled_total = False
            for corrupt, column in ((corrupt_prior, 'prior_cents'), (corrupt_new, 'new_cents')):
                if not corrupt:
                    continue
                if row[column] > 0:
                    row[column] -= 1
                    row['member_cents'] += 1
                else:
                    row[column] += 1
                    if state[0]:
                        row['member_cents'] -= 1
                    else:
                        coupled_total = True
            if corrupt_total:
                row['member_cents'] += 1
            vector = dict(zip(payment_keys, (P, F if corrupt_prior else P, F if corrupt_new else P,
                                            F if corrupt_total or coupled_total else P, P)))
            emit(f'payments_{table}_{index}_{int(corrupt_prior)}{int(corrupt_new)}{int(corrupt_total)}',
                 'payment_mutations', doc, vector, conclusion(vector), payment_sources,
                 'Dead-member payee mutations necessarily also violate conservation.' if coupled_total else
                 'Transfers preserve the total unless the total is explicitly mutated.')
        # Missing and duplicate states are review conditions, not legal failures.
        for defect in ('missing', 'duplicate'):
            doc = payment_document()
            rows = doc['proposal'][table]
            if defect == 'missing':
                del rows[index]
            else:
                rows.append(copy.deepcopy(rows[index]))
            vector = dict.fromkeys(payment_keys, P)
            vector['STATES'] = U
            emit(f'states_{table}_{index}_{defect}', 'state_completeness', doc, vector, U, payment_sources)

# Boundary and metamorphic cases (exact capacity, zero, all residual, row order, periods).
for pension, prior, award in [(0, 0, 0), (1, 0, 1), (1, 1, 0), (1000, 300, 700), (1000, 0, 0), (1000, 1000, 0)]:
    doc = payment_document(pension, prior, award, start=1)
    emit(f'boundary_{pension}_{prior}_{award}', 'payment_boundaries', doc,
         dict.fromkeys(payment_keys, P), 'PASS_SELECTED', payment_sources)
for start in (1, 2, 12, 120):
    doc = payment_document(start=start)
    emit(f'period_index_{start}', 'period_selection', doc, dict.fromkeys(payment_keys, P), 'PASS_SELECTED', payment_sources)
for table in ('before_start_payments', 'from_start_payments'):
    doc = payment_document()
    doc['proposal'][table].reverse()
    emit('permuted_' + table, 'state_permutation', doc, dict.fromkeys(payment_keys, P), 'PASS_SELECTED', payment_sources)

# Capacity cannot fail alone while both recipients and conservation remain correct.
doc = payment_document()
doc['proposal']['new_monthly_award_cents'] = 701
for row in doc['proposal']['from_start_payments']:
    if row['member_alive'] and row['new_alive']:
        row['new_cents'] = 701
        row['member_cents'] = max(0, 1000 - row['prior_cents'] - 701)
emit('overallocated_preserve_payees', 'coupled_capacity', doc,
     dict(zip(payment_keys, (F, P, P, F, P))), 'FAIL', payment_sources,
     'Nonnegative residuals cannot conserve the pension when prior + new exceeds it; coupled failure is intentional.')

# Missing/unsupported input cases use explicit review labels without an inferred violation.
for path in ('facts.monthly_pension_cents', 'facts.prior_award_cents',
             'proposal.new_monthly_award_cents', 'proposal.new_start_period'):
    for value in (None, -1, True, 1.5, 4294967296):
        doc = payment_document()
        parent, key = path.split('.')
        doc[parent][key] = value
        emit(f'unknown_{path}_{str(value)}', 'unknown_inputs', doc, dict.fromkeys(payment_keys, U), U,
             payment_sources, 'Outside the known-input model; no legal failure is labelled.')
for table in ('before_start_payments', 'from_start_payments'):
    for key in ('member_cents', 'prior_cents', 'new_cents', 'member_alive', 'prior_alive', 'new_alive'):
        doc = payment_document()
        doc['proposal'][table][0][key] = None
        emit(f'unknown_{table}_{key}', 'unknown_inputs', doc, dict.fromkeys(payment_keys, U), U, payment_sources)
doc = payment_document(start=0)
emit('unsupported_zero_start_index', 'unknown_inputs', doc, dict.fromkeys(payment_keys, U), U, payment_sources,
     'This schema requires a positive start index, so a pre-start period exists.')

records.sort(key=lambda r: r['id'])
raw = ''.join(json.dumps(r, sort_keys=True, separators=(',', ':')) + '\n' for r in records).encode()
official_sha = hashlib.sha256((HERE / 'official_examples.jsonl').read_bytes()).hexdigest()
manifest_path = HERE / 'dataset_manifest.json'
if manifest_path.exists():
    previous = json.loads(manifest_path.read_text())
    changed = previous['sha256'] != hashlib.sha256(raw).hexdigest() or previous['official_examples_sha256'] != official_sha
    if previous['dataset_version'] == DATASET_VERSION and changed:
        raise SystemExit('Labels/data changed: review the delta and increment DATASET_VERSION before rebuilding.')
(HERE / 'synthetic.jsonl').write_bytes(raw)
counts = {label: sum(r['expected']['verdict'] == label for r in records) for label in ('PASS_SELECTED', 'FAIL', U)}
manifest = {'dataset_version': DATASET_VERSION, 'kind': 'synthetic_conformance_not_real_world_accuracy',
            'version_delta': 'V2 preserves the same synthetic inputs and labels. It also records the explicit primary-scenario FAIL conclusions in official (d)(2) Examples 1, 3 and 4; V1 retained these only as predicate assertions. Other official conclusions remain partial.',
            'case_count': len(records), 'class_counts': counts, 'sha256': hashlib.sha256(raw).hexdigest(),
            'generator_sha256': hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
            'label_provenance': 'Separate Python oracle and explicit mutation tags; no validator outputs used as labels; not independently expert-reviewed.',
            'source_manifest': 'sources_manifest.json', 'official_examples': 'official_examples.jsonl',
            'official_examples_sha256': official_sha,
            'limitations': ['Synthetic templates are not a representative sample of actual QDROs.',
                            'Development conformance suite; no held-out customer or empirical accuracy claim.',
                            'Valid monetary examples use small amounts up to 100000 cents; runtime behaviour across the full supported literal range is not benchmarked.',
                            'Official examples have partial source conclusions and are excluded from synthetic decision accuracy.']}
manifest_path.write_text(json.dumps(manifest, indent=2) + '\n')
print('Frozen', len(records), 'synthetic cases;', counts)
