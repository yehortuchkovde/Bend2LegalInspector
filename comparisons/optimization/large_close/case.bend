import Base
import ../../../scheduling/main.bend as S
import ../../../main.bend as Legal

def jobs() -> List<&2, S.Job>:
  [S.Job{1n, 3n, 14n, 7n, 4n, 855n, 1129n, 2000n, Legal.Facts{Some{100000n}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{50000n}}},
   S.Job{1n, 34n, 43n, 6n, 2n, 510n, 915n, 2000n, Legal.Facts{Some{120000n}, Some{20000n}, Some{False{}}, Some{True{}}, Some{True{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{60000n}}},
   S.Job{0n, 0n, 7n, 6n, 3n, 535n, 863n, 2000n, Legal.Facts{Some{80000n}, Some{0n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{40000n}}},
   S.Job{3n, 6n, 11n, 6n, 2n, 455n, 823n, 2000n, Legal.Facts{Some{100000n}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{50000n}}},
   S.Job{3n, 37n, 44n, 6n, 2n, 660n, 1047n, 2000n, Legal.Facts{Some{120000n}, Some{20000n}, Some{False{}}, Some{True{}}, Some{True{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{60000n}}},
   S.Job{2n, 41n, 48n, 6n, 2n, 570n, 995n, 2000n, Legal.Facts{Some{80000n}, Some{0n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{40000n}}},
   S.Job{0n, 27n, 32n, 7n, 3n, 605n, 991n, 2000n, Legal.Facts{Some{100000n}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{50000n}}},
   S.Job{0n, 8n, 17n, 8n, 2n, 640n, 1227n, 2000n, Legal.Facts{Some{120000n}, Some{20000n}, Some{False{}}, Some{True{}}, Some{True{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{60000n}}},
   S.Job{1n, 47n, 57n, 5n, 4n, 410n, 538n, 2000n, Legal.Facts{Some{80000n}, Some{0n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{40000n}}},
   S.Job{1n, 12n, 23n, 7n, 3n, 530n, 937n, 2000n, Legal.Facts{Some{100000n}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{50000n}}},
   S.Job{3n, 22n, 29n, 6n, 3n, 570n, 861n, 2000n, Legal.Facts{Some{120000n}, Some{20000n}, Some{False{}}, Some{True{}}, Some{True{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{60000n}}},
   S.Job{0n, 28n, 35n, 8n, 4n, 870n, 1258n, 2000n, Legal.Facts{Some{80000n}, Some{0n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{40000n}}},
   S.Job{2n, 32n, 40n, 6n, 4n, 705n, 889n, 2000n, Legal.Facts{Some{100000n}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{50000n}}},
   S.Job{2n, 0n, 9n, 7n, 2n, 660n, 1179n, 2000n, Legal.Facts{Some{120000n}, Some{20000n}, Some{False{}}, Some{True{}}, Some{True{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{60000n}}},
   S.Job{2n, 10n, 21n, 8n, 4n, 715n, 1138n, 2000n, Legal.Facts{Some{80000n}, Some{0n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{40000n}}},
   S.Job{0n, 42n, 53n, 7n, 2n, 730n, 1262n, 2000n, Legal.Facts{Some{100000n}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{50000n}}},
   S.Job{3n, 47n, 53n, 6n, 4n, 485n, 676n, 2000n, Legal.Facts{Some{120000n}, Some{20000n}, Some{False{}}, Some{True{}}, Some{True{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{60000n}}},
   S.Job{2n, 18n, 26n, 6n, 2n, 400n, 769n, 2000n, Legal.Facts{Some{80000n}, Some{0n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{40000n}}},
   S.Job{3n, 18n, 28n, 5n, 3n, 605n, 811n, 2000n, Legal.Facts{Some{100000n}, Some{30000n}, Some{True{}}, Some{False{}}, Some{False{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{50000n}}},
   S.Job{1n, 30n, 37n, 8n, 3n, 410n, 880n, 2000n, Legal.Facts{Some{120000n}, Some{20000n}, Some{False{}}, Some{True{}}, Some{True{}}, Some{True{}}, Some{False{}}}, Legal.Candidate{Some{60000n}}}]

def matrix() -> List<&2, List<&2, Nat>>:
  [[2n, 1n, 4n, 2n], [2n, 3n, 1n, 2n], [2n, 3n, 4n, 1n], [1n, 3n, 4n, 2n]]

def edges() -> List<&2, S.Edge>:
  [S.Edge{17n, 10n}, S.Edge{0n, 11n}, S.Edge{3n, 4n}, S.Edge{3n, 12n}, S.Edge{2n, 0n}, S.Edge{3n, 5n}, S.Edge{12n, 5n}, S.Edge{11n, 4n}, S.Edge{10n, 19n}, S.Edge{2n, 11n}, S.Edge{10n, 11n}, S.Edge{7n, 19n}, S.Edge{9n, 17n}, S.Edge{19n, 4n}, S.Edge{10n, 16n}, S.Edge{18n, 11n}, S.Edge{5n, 8n}, S.Edge{13n, 9n}, S.Edge{0n, 16n}, S.Edge{10n, 4n}, S.Edge{3n, 11n}, S.Edge{18n, 1n}, S.Edge{0n, 17n}, S.Edge{6n, 5n}, S.Edge{17n, 8n}, S.Edge{6n, 12n}, S.Edge{2n, 16n}, S.Edge{9n, 4n}]

def horizon() -> Nat:
  59n

def quota() -> Nat:
  90n

def budget() -> Nat:
  16815n

def answer() -> List<&2, S.Placement>:
  [S.Placement{False{}, 7n, True{}, Some{2n}}, S.Placement{True{}, 34n, False{}, Some{11n}}, S.Placement{False{}, 0n, False{}, None{}}, S.Placement{True{}, 8n, True{}, Some{13n}}, S.Placement{False{}, 40n, True{}, Some{12n}}, S.Placement{True{}, 41n, False{}, Some{1n}}, S.Placement{False{}, 27n, True{}, Some{18n}}, S.Placement{True{}, 11n, True{}, Some{3n}}, S.Placement{False{}, 51n, False{}, Some{15n}}, S.Placement{True{}, 14n, False{}, Some{7n}}, S.Placement{True{}, 25n, True{}, Some{17n}}, S.Placement{True{}, 29n, True{}, Some{10n}}, S.Placement{False{}, 35n, True{}, Some{19n}}, S.Placement{True{}, 0n, False{}, None{}}, S.Placement{False{}, 12n, False{}, Some{0n}}, S.Placement{False{}, 43n, False{}, Some{4n}}, S.Placement{True{}, 48n, True{}, Some{5n}}, S.Placement{True{}, 22n, True{}, Some{9n}}, S.Placement{False{}, 21n, False{}, Some{14n}}, S.Placement{False{}, 31n, True{}, Some{6n}}]

def checks(entries: List<&2, S.Placement>) -> List<&2, Bool>:
  S.checks(jobs(), matrix(), edges(), entries, horizon(), quota(), budget())
