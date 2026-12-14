module

public import LPP.Growth.PositiveWidth
public import LPP.Growth.Subadd
import Mathlib.Tactic.Linarith

/-!
# A lower bound for the width at a fixed fraction of the height

If m is a multiple of h, subadditivity of the loss scale implies
Aₘ ≤ 2(m/h) Aₕ. The width comparison then costs the same factor
up to a constant uniform on the compact interval of labels.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p : ℝ}

theorem costScale_multiple (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    {h m : ℤ} (hh : 0 < h) (hm : 0 < m) {k : ℕ} (hk : 0 < k) (he : k * h = m) :
    costScale μ p hm ≤ (2*k) * costScale μ p hh := by
  subst m
  have hs := (lossScale_mul hμ hp hh hk).trans
    (mul_le_mul_of_nonneg_left (lossScale_le_costScale hμ hp hh) (Nat.cast_nonneg _))
  linarith only [hs,costScale_half_le_lossScale hμ hp hm]

theorem width_multiple (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {h m : ℤ} (hh : 0 < h) (hm : 0 < m)
      {k : ℕ}, 0 < k → k * h = m →
        (C*k)⁻¹ * width μ p hm ≤ (width μ p hh : ℝ) := by
  obtain ⟨B,hB,h⟩ := width_comparison hμ hp₀ hI
  refine ⟨B*2,by positivity,?_⟩
  intro p hp r m hr hm k hk he
  rw [inv_mul_le_iff₀ (by positivity),mul_assoc B]
  refine h p hp hm hr ?_ (costScale_multiple hμ (hp₀.trans_le hp.1) hr hm hk he)
  have he' : (k : ℝ) * r = m := by exact_mod_cast he
  rw [mul_assoc,he']
  exact le_mul_of_one_le_left (Int.cast_pos.mpr hm).le one_le_two

end LPP.Growth
