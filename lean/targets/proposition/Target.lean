import Mathlib

/-- Each fixed positive window width admits arbitrarily large barrier endpoints. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 0 < k → ∀ N : ℕ, ∃ n : ℕ, N < n ∧
    ∀ m : ℕ, 0 < m → n < m + k → m < n →
      m + m.divisors.card ≤ n + 2
