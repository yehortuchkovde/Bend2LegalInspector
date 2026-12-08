import Base
import ../../../../scheduling/main.bend as S
import ../case.bend as C
import ../LAWS.bend as Certificate

def submitted() -> List<&2, S.Placement>:
  [S.Placement{False{}, 7n, True{}, Some{2n}}, S.Placement{True{}, 34n, False{}, Some{11n}}, S.Placement{False{}, 0n, False{}, None{}}, S.Placement{True{}, 8n, True{}, Some{13n}}, S.Placement{False{}, 40n, True{}, Some{12n}}, S.Placement{True{}, 41n, False{}, Some{1n}}, S.Placement{False{}, 27n, True{}, Some{18n}}, S.Placement{True{}, 11n, True{}, Some{3n}}, S.Placement{False{}, 51n, False{}, Some{15n}}, S.Placement{True{}, 14n, False{}, Some{7n}}, S.Placement{True{}, 25n, True{}, Some{17n}}, S.Placement{True{}, 29n, True{}, Some{10n}}, S.Placement{False{}, 35n, True{}, Some{19n}}, S.Placement{True{}, 0n, False{}, None{}}, S.Placement{False{}, 12n, False{}, Some{0n}}, S.Placement{False{}, 43n, False{}, Some{4n}}, S.Placement{True{}, 48n, True{}, Some{5n}}, S.Placement{True{}, 22n, True{}, Some{9n}}, S.Placement{False{}, 21n, False{}, Some{14n}}, S.Placement{False{}, 31n, True{}, Some{6n}}]

law submitted_is_admitted:
  {S.all(C.checks(submitted())) == True{} : Bool}
def submitted_is_admitted(): {==}

law submitted_attains_global_lower_bound:
  {Nat.is_eq(S.expense(C.jobs(), submitted()), 15815n) == True{} : Bool}
def submitted_attains_global_lower_bound(): {==}
