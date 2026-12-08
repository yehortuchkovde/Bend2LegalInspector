import Base

# LARGE_CLOSE_V1 / W1 and objective certificate: exact Nat arithmetic.
def le(a: Nat, b: Nat) -> Bool:
  match a b:
    case 0n _: True{}
    case 1n+a 0n: False{}
    case 1n+a 1n+b: le(a, b)

def native_exact(a: Nat, b: Nat) -> {Nat.is_le(a, b) == le(a, b) : Bool}:
  match a b:
    case 0n 0n: {==}
    case 0n 1n+b: {==}
    case 1n+a 0n: {==}
    case 1n+a 1n+b: native_exact(a, b)

def from_native(a: Nat, b: Nat, e: {Nat.is_le(a, b) == True{} : Bool}) -> {le(a, b) == True{} : Bool}:
  %native_exact(a, b) : {_ == True{} : Bool}
  e

def false_type(b: Bool) -> Type:
  match b:
    case False{}: Unit
    case True{}: Empty

def impossible(e: {False{} == True{} : Bool}) -> Empty:
  %e : false_type(_)
  Unit{}

def absurd(-T: Type, e: Empty) -> T:
  match e:

def left(a: Bool, b: Bool, e: {Bool.and(a, b) == True{} : Bool}) -> {a == True{} : Bool}:
  match a:
    case False{}: absurd({False{} == True{} : Bool}, impossible(e))
    case True{}: {==}

def right(a: Bool, b: Bool, e: {Bool.and(a, b) == True{} : Bool}) -> {b == True{} : Bool}:
  match a:
    case False{}: absurd({b == True{} : Bool}, impossible(e))
    case True{}: e

def refl(n: Nat) -> {le(n, n) == True{} : Bool}:
  match n:
    case 0n: {==}
    case 1n+p: refl(p)

def trans(a: Nat, b: Nat, c: Nat, ab: {le(a, b) == True{} : Bool}, bc: {le(b, c) == True{} : Bool}) -> {le(a, c) == True{} : Bool}:
  match a b c:
    case 0n _ _: {==}
    case 1n+a 0n _: absurd({le(1n+a, c) == True{} : Bool}, impossible(ab))
    case 1n+a 1n+b 0n: absurd({False{} == True{} : Bool}, impossible(bc))
    case 1n+a 1n+b 1n+c: trans(a, b, c, ab, bc)

def add_zero(a: Nat) -> {Nat.add(a, 0n) == a : Nat}:
  match a:
    case 0n: {==}
    case 1n+p:
      %add_zero(p) : {1n+Nat.add(p, 0n) == 1n+_ : Nat}
      {==}

def add_succ(a: Nat, b: Nat) -> {Nat.add(a, 1n+b) == 1n+Nat.add(a, b) : Nat}:
  match a:
    case 0n: {==}
    case 1n+p:
      %add_succ(p, b) : {1n+Nat.add(p, 1n+b) == 1n+_ : Nat}
      {==}

def commute(+a: Nat, +b: Nat) -> {Nat.add(a, b) == Nat.add(b, a) : Nat}:
  match a:
    case 0n:
      Equal.sym(Nat, Nat.add(b, 0n), b, add_zero(b))
    case 1n+p:
      Equal.trans(Nat, 1n+Nat.add(p, b), 1n+Nat.add(b, p), Nat.add(b, 1n+p),
        Equal.cong(Nat, Nat, x => 1n+x, Nat.add(p, b), Nat.add(b, p), commute(p, b)),
        Equal.sym(Nat, Nat.add(b, 1n+p), 1n+Nat.add(b, p), add_succ(b, p)))

def assoc(a: Nat, b: Nat, c: Nat) -> {Nat.add(Nat.add(a, b), c) == Nat.add(a, Nat.add(b, c)) : Nat}:
  match a:
    case 0n: {==}
    case 1n+p:
      %assoc(p, b, c) : {1n+Nat.add(Nat.add(p, b), c) == 1n+_ : Nat}
      {==}

def shift(k: Nat, a: Nat, b: Nat, e: {le(a, b) == True{} : Bool}) -> {le(Nat.add(k, a), Nat.add(k, b)) == True{} : Bool}:
  match k:
    case 0n: e
    case 1n+p: shift(p, a, b, e)

def cancel(k: Nat, a: Nat, b: Nat, e: {le(Nat.add(k, a), Nat.add(k, b)) == True{} : Bool}) -> {le(a, b) == True{} : Bool}:
  match k:
    case 0n: e
    case 1n+p: cancel(p, a, b, e)

def shift_right(+k: Nat, +a: Nat, +b: Nat, e: {le(a, b) == True{} : Bool}) -> {le(Nat.add(a, k), Nat.add(b, k)) == True{} : Bool}:
  %commute(k, a) : {le(_, Nat.add(b, k)) == True{} : Bool}
  %commute(k, b) : {le(Nat.add(k, a), _) == True{} : Bool}
  shift(k, a, b, e)

def add_le(+a: Nat, +b: Nat, +c: Nat, +d: Nat, ab: {le(a, b) == True{} : Bool}, cd: {le(c, d) == True{} : Bool}) -> {le(Nat.add(a, c), Nat.add(b, d)) == True{} : Bool}:
  trans(Nat.add(a, c), Nat.add(b, c), Nat.add(b, d), shift_right(c, a, b, ab), shift(b, c, d, cd))

def multiply(+rate: Nat, +a: Nat, +b: Nat, e: {le(a, b) == True{} : Bool}) -> {le(Nat.mul(a, rate), Nat.mul(b, rate)) == True{} : Bool}:
  match a b:
    case 0n _: {==}
    case 1n+a 0n: absurd({le(Nat.mul(1n+a, rate), 0n) == True{} : Bool}, impossible(e))
    case 1n+a 1n+b: shift(rate, Nat.mul(a, rate), Nat.mul(b, rate), multiply(rate, a, b, e))

def distribute(+a: Nat, +b: Nat, +r: Nat) -> {Nat.mul(Nat.add(a, b), r) == Nat.add(Nat.mul(a, r), Nat.mul(b, r)) : Nat}:
  match a:
    case 0n: {==}
    case 1n+p:
      Equal.trans(Nat, Nat.add(r, Nat.mul(Nat.add(p, b), r)), Nat.add(r, Nat.add(Nat.mul(p, r), Nat.mul(b, r))), Nat.add(Nat.add(r, Nat.mul(p, r)), Nat.mul(b, r)),
        Equal.cong(Nat, Nat, x => Nat.add(r, x), Nat.mul(Nat.add(p, b), r), Nat.add(Nat.mul(p, r), Nat.mul(b, r)), distribute(p, b, r)),
        Equal.sym(Nat, Nat.add(Nat.add(r, Nat.mul(p, r)), Nat.mul(b, r)), Nat.add(r, Nat.add(Nat.mul(p, r), Nat.mul(b, r))), assoc(r, Nat.mul(p, r), Nat.mul(b, r))))

# Rearrange four summands; needed when combining per-job dual inequalities.
def inner_swap(+b: Nat, +c: Nat, +d: Nat) -> {Nat.add(b, Nat.add(c, d)) == Nat.add(c, Nat.add(b, d)) : Nat}:
  Equal.trans(Nat, Nat.add(b, Nat.add(c, d)), Nat.add(Nat.add(b, c), d), Nat.add(c, Nat.add(b, d)),
    Equal.sym(Nat, Nat.add(Nat.add(b, c), d), Nat.add(b, Nat.add(c, d)), assoc(b, c, d)),
    Equal.trans(Nat, Nat.add(Nat.add(b, c), d), Nat.add(Nat.add(c, b), d), Nat.add(c, Nat.add(b, d)),
      Equal.cong(Nat, Nat, x => Nat.add(x, d), Nat.add(b, c), Nat.add(c, b), commute(b, c)),
      assoc(c, b, d)))

def shuffle(+a: Nat, +b: Nat, +c: Nat, +d: Nat) -> {Nat.add(Nat.add(a, b), Nat.add(c, d)) == Nat.add(Nat.add(a, c), Nat.add(b, d)) : Nat}:
  Equal.trans(Nat, Nat.add(Nat.add(a, b), Nat.add(c, d)), Nat.add(a, Nat.add(b, Nat.add(c, d))), Nat.add(Nat.add(a, c), Nat.add(b, d)),
    assoc(a, b, Nat.add(c, d)),
    Equal.trans(Nat, Nat.add(a, Nat.add(b, Nat.add(c, d))), Nat.add(a, Nat.add(c, Nat.add(b, d))), Nat.add(Nat.add(a, c), Nat.add(b, d)),
      Equal.cong(Nat, Nat, x => Nat.add(a, x), Nat.add(b, Nat.add(c, d)), Nat.add(c, Nat.add(b, d)), inner_swap(b, c, d)),
      Equal.sym(Nat, Nat.add(Nat.add(a, c), Nat.add(b, d)), Nat.add(a, Nat.add(c, Nat.add(b, d))), assoc(a, c, Nat.add(b, d)))))
