import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Order.Lattice.Nat

def angeliniConcat (x y : ℕ) : ℕ :=
  x * 10 ^ (Nat.digits 10 y).length + y

noncomputable def angeliniNext (xs : List ℕ) : ℕ :=
  let x := xs.headD 0
  sInf {m : ℕ | 1 ≤ m ∧ m ∉ xs ∧
    (Nat.Prime (angeliniConcat x m) ∨ Nat.Prime (angeliniConcat m x))}

noncomputable def angeliniPrefix : ℕ → List ℕ
  | 0 => []
  | 1 => [1]
  | n + 2 =>
    let xs := angeliniPrefix (n + 1)
    angeliniNext xs :: xs

noncomputable def angeliniTerm (n : ℕ) : ℕ :=
  (angeliniPrefix n).headD 0

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 1 ≤ k → ∃ n : ℕ, 1 ≤ n ∧ angeliniTerm n = k
