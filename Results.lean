import Conjectures.Goldbach.DeBruijn1951DickmanSmoothAsymptotic
import Conjectures.Erdos.EpsMrtShortExponential
import Conjectures.Erdos.EpsOai007WitnessCover
import Conjectures.Erdos.EpsOai007RandomPrimeRank
import Conjectures.Erdos.EpsOai007ForestCoding

/-!
This file imports community proofs used as inputs to the preprint.
The main theorem and the counting supplement remain unformalized.
-/
#check Conjectures.Goldbach.DeBruijn1951DickmanSmoothAsymptotic
#check Conjectures.Erdos.EpsMrtShortExponential
#check Conjectures.Erdos.EpsOai007WitnessCover
#check Conjectures.Erdos.EpsOai007RandomPrimeRank
#check Conjectures.Erdos.EpsOai007ForestCoding

/-- Granville's Challenge Problem 2000, equation (4.4). This is the goal only. -/
def Granville.Challenge : Prop :=
  ∀ α : ℝ, 0 < α → ∃ X : ℝ, 1 ≤ X ∧ ∀ x : ℝ, X ≤ x →
    ∃ n : ℕ, x < (n : ℝ) ∧ (n : ℝ) ≤ x + Real.sqrt x ∧
      ∀ p : ℕ, p.Prime → p ∣ n → (p : ℝ) ≤ x ^ α
