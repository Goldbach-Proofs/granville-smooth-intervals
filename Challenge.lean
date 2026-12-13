import Mathlib

/-- Granville, Challenge Problem 2000, §4.1 (4.4). -/
def Granville.Challenge : Prop :=
  ∀ α : ℝ, 0 < α → ∃ X : ℝ, 1 ≤ X ∧ ∀ x : ℝ, X ≤ x →
    ∃ n : ℕ, x < (n : ℝ) ∧ (n : ℝ) ≤ x + Real.sqrt x ∧
      ∀ p : ℕ, p.Prime → p ∣ n → (p : ℝ) ≤ x ^ α
