module

public import LPP.Slab.Scale
public import LPP.Slab.NearbyLambda
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A uniform bound on auxiliary scales in Lemma 6.2

Widths are real, so the comparison from Lemma 6.1 can be applied directly
at width `n/u`.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a b : ℝ}

/-- At any label within the allowed total offset the score scales
are controlled simultaneously for all dyadic length classes. -/
theorem class_scale_bound (hμ : ConditionB μ) (ha : (∫ x, x ∂μ) < a) (hab : a ≤ b) :
    ∃ C β : ℝ, 0 < C ∧ β ∈ Ioo (1/2:ℝ) 1 ∧ ∀ p ∈ Icc a b, ∀ v ∈ Icc a b,
      ∀ {n u : ℝ}, 1 ≤ u → u ≤ n → |p-v| ≤ u * Λ μ p n / n → ∀ j : ℕ,
        Λ μ v (16*((2:ℝ)^j*n)) ≤ C * ((2:ℝ)^j*u)^β * Λ μ p n := by
  obtain ⟨c,D,β,hc,hD,hβ,h⟩ := Λ_power hμ ha hab
  obtain ⟨B,hB,hb⟩ := Λ_nearby hμ ha hab
  have hD' := zero_lt_one.trans_le hD
  have hB' := zero_lt_one.trans_le hB
  refine ⟨D * (16:ℝ)^β * (B * (c⁻¹+1)),β,by positivity,hβ,?_⟩
  intro p hp v hv n u hu hun hdist j
  have hu' := zero_lt_one.trans_le hu
  have hn := hu'.trans_le hun
  have h₁ := (one_le_div hu').mpr hun
  have h₂ : n/u ≤ n := div_le_self hn.le hu
  have h₃ : n/u ≤ 16*((2:ℝ)^j*n) := h₂.trans (by
    have ht := le_mul_of_one_le_left hn.le
      (one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2) (n := j))
    linarith only [ht,hn])
  have hsmall : Λ μ v (n/u) ≤ B*(c⁻¹+1)*Λ μ p n := by
    have hleft := (le_inv_mul_iff₀ hc).mpr (h p hp h₁ h₂).1
    have hright := mul_le_mul_of_nonneg_right hdist (div_nonneg hn.le hu'.le)
    rw [show u * Λ μ p n / n * (n/u) = Λ μ p n by field_simp] at hright
    refine (hb v hv p hp h₁).trans ?_
    rw [mul_assoc B,add_mul,one_mul]
    exact mul_le_mul_of_nonneg_left (add_le_add hleft hright) hB'.le
  refine (h v hv h₁ h₃).2.trans ?_
  rw [show 16*((2:ℝ)^j*n)/(n/u) = 16*((2:ℝ)^j*u) by field_simp,
    Real.mul_rpow (by norm_num : (0:ℝ) ≤ 16) (by positivity)]
  exact (mul_le_mul_of_nonneg_left hsmall (by positivity)).trans_eq (by ring)

end LPP.Slab
