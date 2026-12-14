module

public import LPP.Profile.GradientInterpolation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Choice of thresholds for the gradient comparison on p. 57 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile

private theorem gradient_scales {n A B K : ℝ}
    (hn : 1 ≤ n) (hB : 0 ≤ B) (hK : 0 ≤ K) :
    n^(1/36:ℝ) * (2 * n^(-1/12:ℝ)) + A / (n^(1/36:ℝ))^2 +
      B * n^2 / n^(3:ℝ) + K * n^(-4:ℝ) * ((n^(1/36:ℝ))^2 + n^(3:ℝ)) ≤
    (2 + A + B + 2*K) * (n^(-1/36:ℝ))^2 := by
  have hn' : 0 < n := zero_lt_one.trans_le hn
  have h (x : ℝ) : (n^x)^2 = n^(x*2) := by
    rw [← Real.rpow_mul_natCast hn'.le, Nat.cast_ofNat]
  rw [h, h, mul_left_comm _ (2:ℝ), ← Real.rpow_add hn',
    div_eq_mul_inv A, ← Real.rpow_neg hn'.le, mul_div_assoc,
    ← Real.rpow_two n, ← Real.rpow_sub hn', mul_add (K * _), mul_assoc K,
    mul_assoc K, ← Real.rpow_add hn', ← Real.rpow_add hn']
  have h₁ := Real.rpow_le_rpow_of_exponent_le hn
    (show (2:ℝ)-3 ≤ -1/36*2 by norm_num)
  have h₂ := Real.rpow_le_rpow_of_exponent_le hn
    (show (-4:ℝ)+1/36*2 ≤ -1/36*2 by norm_num)
  have h₃ := Real.rpow_le_rpow_of_exponent_le hn
    (show (-4:ℝ)+3 ≤ -1/36*2 by norm_num)
  rw [show (1:ℝ)/36 + -1/12 = -1/36*2 by norm_num,
      show -((1:ℝ)/36*2) = -1/36*2 by norm_num]
  linarith only [mul_le_mul_of_nonneg_left h₁ hB, mul_le_mul_of_nonneg_left h₂ hK,
    mul_le_mul_of_nonneg_left h₃ hK]

theorem gradient_interpolation {Ω : Type*} [MeasurableSpace Ω]
    {P : Measure Ω} [IsProbabilityMeasure P]
    {G : Set Ω} {X Y Z : Ω → ℝ} {n A B K : ℝ}
    (hn : 1 ≤ n) (hB : 0 ≤ B) (hK : 0 ≤ K) (hG : MeasurableSet G)
    (hbad : P.real Gᶜ ≤ K * n^(-4:ℝ))
    (hm : Measurable X) (hi : Integrable Y P) (he : (∫ ω, Y ω ∂P) = 2 * n^(-1/12:ℝ))
    (hy : Integrable (fun ω => (Y ω)^4) P) (hy' : (∫ ω, (Y ω)^4 ∂P) ≤ A)
    (hz : Integrable (fun ω => (Z ω)^4) P) (hz' : (∫ ω, (Z ω)^4 ∂P) ≤ B * n^2)
    (hc : ∀ᵐ ω ∂P, (ω ∈ G → |X ω| ≤ Y ω) ∧ (ω ∉ G → |X ω| ≤ Z ω)) :
    Integrable (fun ω => (X ω)^2) P ∧
    (∫ ω, (X ω)^2 ∂P) ≤ (2 + A + B + 2*K) * (n^(-1/36:ℝ))^2 := by
  have hn' := zero_lt_one.trans_le hn
  obtain ⟨hi',h⟩ := interpolate_event (t := n^(1/36:ℝ)) (b := n^(3:ℝ))
    (by positivity) (by positivity) hG hm hi hy hz hc
  rw [he] at h
  refine ⟨hi',h.trans (le_trans ?_ (gradient_scales hn hB hK))⟩
  exact add_le_add (add_le_add (add_le_add le_rfl (div_le_div_of_nonneg_right hy'
    (by positivity))) (div_le_div_of_nonneg_right hz' (by positivity)))
    (mul_le_mul_of_nonneg_right hbad (by positivity))

end LPP.Profile
