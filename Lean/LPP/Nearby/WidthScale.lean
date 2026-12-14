module

public import LPP.Frequency.ScaleRatios
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Sublevel height at a dyadic multiple of the reference height, p. 86 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Nearby
open Growth LowerTail Slab Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ S : ℝ}

/-- Apply (6.16) at z, then return to the two scales R and Δ at p.
Only the upper cost comparison at the initial height is needed. -/
theorem slope_dyadic_multiple (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hS : 1 ≤ S) :
    ∃ η A : ℝ, 0 < η ∧ 0 < A ∧ ∀ p ∈ Icc p₀ p₁, ∀ z ∈ Icc p₀ p₁,
      ∀ {H : ℤ} (hH : 0 < H), costScale μ z hH ≤ S * costScale μ p hH →
        ∀ l : ℕ, scaleSlope μ z (mul_pos (dyadic_pos l) hH) ≤
          A*(2:ℝ)^(-η*l)*((width μ p hH:ℝ)/H)*costPerWidth μ p hH := by
  obtain ⟨C,_,η,_,hC,_,hη,_,h⟩ := scale_ratios hμ hp₀ hI
  have hS' := zero_lt_one.trans_le hS
  refine ⟨η,C*S,hη.1,by positivity,?_⟩
  intro p hp z hz H hH ha l
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hW : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr
    (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hU : H ≤ (2:ℤ)^l * H := le_mul_of_one_le_left hH.le (one_le_pow₀ (by norm_num))
  have hs := (h z hz hH (mul_pos (dyadic_pos l) hH) hU).1
  rw [Int.cast_mul,Int.cast_pow,Int.cast_ofNat,
    show (H:ℝ)/((2:ℝ)^l*H) = ((2:ℝ)^l)⁻¹ by field_simp,
    Real.inv_rpow (by positivity), ← Real.rpow_natCast_mul (by norm_num),
    mul_comm (l:ℝ) η, ← Real.rpow_neg (by norm_num : (0:ℝ) ≤ 2),
    ← neg_mul, div_le_iff₀ (scaleSlope_pos hμ (hp₀.trans_le hz.1) hH)] at hs
  have hb : scaleSlope μ z hH ≤ S * costScale μ p hH / H :=
    div_le_div_of_nonneg_right ha hH'.le
  refine hs.trans ((mul_le_mul_of_nonneg_left hb (by positivity)).trans_eq ?_)
  unfold costPerWidth
  field_simp

end LPP.Nearby
