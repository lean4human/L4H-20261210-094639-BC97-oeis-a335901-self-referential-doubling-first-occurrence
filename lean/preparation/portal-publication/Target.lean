import Mathlib

/-- A335901 starts at index one. The value at zero totalizes the recursion. -/
def a335901Term : ℕ → ℕ
  | 0 => 1
  | 1 => 1
  | n + 2 => 2 * a335901Term ((n + 1) / a335901Term (n + 1))
termination_by n => n
decreasing_by
  · omega
  · exact lt_of_le_of_lt (Nat.div_le_self _ _) (by omega)

def a117261Term : ℕ → ℕ
  | 0 => 1
  | r + 1 => 2 ^ r * a117261Term r + 1

def wishpool_target_prop : Prop :=
  ∀ r : ℕ,
    a335901Term (a117261Term r) = 2 ^ r ∧
      ∀ k : ℕ, 1 ≤ k → a335901Term k = 2 ^ r → a117261Term r ≤ k
