import Challenge
import Conjectures.Goldbach.GranvilleUniformLogarithmicallyShortenedSmoothIntervalCount

open Filter

namespace Granville

/-- The count in (x, x + c √x] with cutoff x^α evaluated at the left endpoint. -/
noncomputable def count (α x c : ℝ) : ℕ :=
  ((Finset.Icc (⌊x⌋₊ + 1) ⌊x + c * Real.sqrt x⌋₊).filter
    (fun n : ℕ => n ∈ Nat.smoothNumbers (⌊x ^ α⌋₊ + 1))).card

/-- The uniform shrinking-window estimate from the community development. -/
theorem uniform :
    ∃ δ : ℝ, 0 < δ ∧ ∀ α ε : ℝ, 0 < α → 0 < ε →
      ∃ b X : ℝ, 0 < b ∧ 2 ≤ X ∧ ∀ x c : ℝ, X ≤ x →
        (Real.log x) ^ (-δ) ≤ c → c ≤ 1 →
        b * c * Real.sqrt x / (Real.log x) ^ (Real.log 2 + ε) ≤ (count α x c : ℝ) :=
  Conjectures.Goldbach.GranvilleUniformLogarithmicallyShortenedSmoothIntervalCount

/-- The counting supplement, including fixed c greater than one. -/
theorem fixedWindow (α c ε : ℝ) (ha : 0 < α) (hc : 0 < c) (he : 0 < ε) :
    ∃ B X : ℝ, 0 < B ∧ 2 ≤ X ∧ ∀ x : ℝ, X ≤ x →
      B * Real.sqrt x / (Real.log x) ^ (Real.log 2 + ε) ≤ (count α x c : ℝ) := by
  obtain ⟨δ, hd, H⟩ := uniform
  obtain ⟨b, X, hb, hX, h⟩ := H α ε ha he
  let d := min c 1
  have hd' : 0 < d := lt_min hc one_pos
  have ht : Tendsto (fun x : ℝ => Real.log x ^ (-δ)) atTop (nhds 0) :=
    (tendsto_rpow_neg_atTop hd).comp Real.tendsto_log_atTop
  obtain ⟨Y, hY⟩ := eventually_atTop.1 (ht.eventually (gt_mem_nhds hd'))
  refine ⟨b * d, max X Y, mul_pos hb hd', hX.trans (le_max_left _ _), ?_⟩
  intro x hx
  obtain ⟨hxX, hxY⟩ := max_le_iff.mp hx
  refine (h x d hxX (hY x hxY).le (min_le_right _ _)).trans ?_
  apply Nat.cast_le.mpr
  apply Finset.card_le_card
  intro n hn
  obtain ⟨hi, hs⟩ := Finset.mem_filter.mp hn
  obtain ⟨hl, hu⟩ := Finset.mem_Icc.mp hi
  exact Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨hl, hu.trans (Nat.floor_mono
    (add_le_add_right (mul_le_mul_of_nonneg_right (min_le_left c 1) (Real.sqrt_nonneg x)) x))⟩, hs⟩

/-- Granville's original existence conclusion, with the real endpoints and prime cutoff. -/
theorem challenge : Challenge := by
  intro α ha
  obtain ⟨B, X, hb, hX, h⟩ := fixedWindow α 1 1 ha one_pos one_pos
  refine ⟨X, by linarith, ?_⟩
  intro x hx
  have hx1 : 1 < x := by linarith
  have hx0 : 0 < x := by linarith
  have hp : 0 < (count α x 1 : ℝ) :=
    lt_of_lt_of_le (div_pos (mul_pos hb (Real.sqrt_pos.2 hx0))
      (Real.rpow_pos_of_pos (Real.log_pos hx1) _)) (h x hx)
  have hn : 0 < count α x 1 := by exact_mod_cast hp
  obtain ⟨n, hn⟩ := Finset.card_pos.mp hn
  obtain ⟨hi, hs⟩ := Finset.mem_filter.mp hn
  obtain ⟨hl, hu⟩ := Finset.mem_Icc.mp hi
  rw [one_mul] at hu
  refine ⟨n, (Nat.floor_lt hx0.le).mp hl, (Nat.le_floor_iff (by positivity)).mp hu, ?_⟩
  intro p hp hpn
  have hm := Nat.mem_smoothNumbers.mp hs
  have hp' := hm.2 p (Nat.mem_primeFactorsList'.mpr ⟨hp, hpn, hm.1⟩)
  exact (Nat.le_floor_iff (by positivity)).mp (Nat.le_of_lt_succ hp')

end Granville
