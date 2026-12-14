module

public import LPP.Contact.Dyadic
public import LPP.Density.Scales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-! # Sublinear width and cost bounds, (6.22), p. 84 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Contact
open Frequency Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

/-- Round an arbitrary height down to the preceding dyadic height. -/
theorem width_sublinear (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hrec : RecordLower μ p₀ p₁) :
    ∃ ω K : ℝ, ω ∈ Ioo (0:ℝ) (1/4) ∧ 0 < K ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
      (width μ p hm:ℝ) ≤ K * (m:ℝ)^(1-ω) := by
  obtain ⟨ω,D,hω,hD,h⟩ := width_dyadic hμ hp₀ hI hrec
  obtain ⟨C,hC,hu⟩ := Growth.width_linear_growth hμ hp₀ hI
  refine ⟨ω,C*2*D,hω,by positivity,?_⟩
  intro p hp m hm
  obtain ⟨j,hj,hj'⟩ := exists_nat_pow_near (show (1:ℤ) ≤ m from hm)
    (by norm_num : (1:ℤ) < 2)
  have hq : (m:ℝ) / (((2:ℤ)^j:ℤ):ℝ) ≤ 2 := by
    rw [div_le_iff₀ (by positivity)]
    rw [pow_succ'] at hj'
    exact_mod_cast hj'.le
  have hpow : ((2:ℝ)^j)^(1-ω) ≤ (m:ℝ)^(1-ω) :=
    Real.rpow_le_rpow (by positivity) (by exact_mod_cast hj) (by linarith only [hω.2])
  have hf := (h p hp j).trans (mul_le_mul_of_nonneg_left hpow hD.le)
  rw [mul_assoc (C*2)]
  exact (hu p hp (dyadic_pos j) hm hj).trans
    (mul_le_mul (mul_le_mul_of_nonneg_left hq hC.le) hf (Nat.cast_nonneg _) (by positivity))

/-- Both estimates of (6.22), with a common constant over the label interval. -/
theorem sublinear_of_lower (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hrec : RecordLower μ p₀ p₁) :
    ∃ ω C : ℝ, ω ∈ Ioo (0:ℝ) (1/4) ∧ 0 < C ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
      (width μ p hm:ℝ) ≤ C * (m:ℝ)^(1-ω) ∧ costScale μ p hm ≤ C * (m:ℝ)^((1-ω)/2) := by
  obtain ⟨ω,K,hω,hK,h⟩ := width_sublinear hμ hp₀ hI hrec
  obtain ⟨_,C,_,hC,hs⟩ := Density.width_scale_bounds hμ hp₀ hI
  refine ⟨ω,max K (C*Real.sqrt K),hω,hK.trans_le (le_max_left ..),?_⟩
  intro p hp m hm
  have hm' : 0 < (m:ℝ) := Int.cast_pos.mpr hm
  have hw := h p hp hm
  refine ⟨hw.trans (mul_le_mul_of_nonneg_right (le_max_left ..) (by positivity)),?_⟩
  refine ((hs p hp hm).2.trans
    (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hw) hC.le)).trans ?_
  rw [Real.sqrt_mul hK.le,← mul_assoc, Real.sqrt_eq_rpow ((m:ℝ)^(1-ω)),
    ← Real.rpow_mul hm'.le, mul_one_div]
  exact mul_le_mul_of_nonneg_right (le_max_right ..) (by positivity)

end LPP.Contact
