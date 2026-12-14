module

public import LPP.Slab.TiltCostBasic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The power bound at a comparison height, pp. 76–77 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Slab
open LowerTail

variable {α β C K D x y r L : ℝ}

/-- This constant is independent of the sublevel factor D. -/
def tiltConstant (C K β : ℝ) : ℝ :=
  max 1 (max ((tiltFactor C K β)^((1-β)⁻¹)*C) (tiltFactor C K β * C^(1-β)))

theorem tiltConstant_one_le (C K β : ℝ) : 1 ≤ tiltConstant C K β := le_max_left ..

theorem tilt_cost_scalar (hα : α ∈ Ioo (0:ℝ) 1) (hβ : β ∈ Ioo (0:ℝ) 1)
    (hC : 0 < C) (hK : 0 < K) (hD : 1 ≤ D) (hL : 0 ≤ L)
    (hx : 0 < x) (hy : 0 < y) (hr : 0 ≤ r)
    (hp : x ≤ C^2 * r^β * y) (hw : r*y ≤ C*K*(x+D))
    (hy' : y ≤ C * (1+L)^(-α/(1-α))) :
    x ≤ tiltConstant C K β * D^β * (1+L)^(-tiltExponent α β) := by
  have hf : 0 < tiltFactor C K β := by unfold tiltFactor; positivity
  have hξ := sub_pos.mpr hβ.2
  have hD' := zero_lt_one.trans_le hD
  have hT : 1 ≤ 1+L := le_add_of_nonneg_right hL
  have he : -α/(1-α)*(1-β) = -tiltExponent α β := by unfold tiltExponent; ring
  rcases le_total D x with hd | hd
  · have he' : -α/(1-α) ≤ -tiltExponent α β := by
      rw [← he]
      have ha : -α/(1-α) ≤ 0 := div_nonpos_of_nonpos_of_nonneg
        (neg_nonpos.mpr hα.1.le) (sub_pos.mpr hα.2).le
      linarith only [mul_nonpos_of_nonpos_of_nonneg ha hβ.1.le]
    refine (tilt_cost_absorb hβ hC hK hx hy hr hp hw hd).trans ?_
    refine (mul_le_mul_of_nonneg_left hy' (by positivity :
      0 ≤ (tiltFactor C K β)^((1-β)⁻¹))).trans ?_
    rw [← mul_assoc]
    refine mul_le_mul ?_ (rpow_le_rpow_of_exponent_le hT he') (by positivity)
      (mul_nonneg (zero_le_one.trans (tiltConstant_one_le ..)) (by positivity))
    exact ((le_max_left ..).trans (le_max_right ..)).trans (le_mul_of_one_le_right
      (zero_le_one.trans (tiltConstant_one_le ..)) (one_le_rpow hD hβ.1.le))
  · have hh := rpow_le_rpow hy.le hy' hξ.le
    rw [mul_rpow hC.le (by positivity),← rpow_mul (by positivity),he] at hh
    refine (tilt_cost_substitute hβ.1 hC hK hy hr hD' hp hw hd le_rfl).trans ?_
    refine (mul_le_mul_of_nonneg_left hh (by positivity :
      0 ≤ tiltFactor C K β * D^β)).trans ?_
    rw [← mul_assoc, mul_right_comm (tiltFactor C K β)]
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
      ((le_max_right ..).trans (le_max_right ..)) (by positivity)) (by positivity)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p b c : ℝ} {H h : ℤ}
  {hH : 0 < H} {hh : 0 < h}

/-- Insert (6.12). Only the upper bound on the tilted width needs
to be supplied by the tangent argument. -/
theorem CompareHeight.tilt_cost (hc : CompareHeight μ p b hH hh α β c C)
    (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hb : (∫ x, x ∂μ) < b)
    (hα : α ∈ Ioo (0:ℝ) 1) (hβ : β ∈ Ioo (1/2:ℝ) 1)
    (hC : 0 < C) (hK : 0 < K) (hD : 1 ≤ D)
    (hw : |p-b| * width μ b hH ≤ K * (costScale μ b hH + D*costScale μ p hH)) :
    costScale μ b hH / costScale μ p hH ≤ tiltConstant C K β * D^β *
      (1 + |p-b| * width μ p hH / costScale μ p hH)^(-tiltExponent α β) := by
  have hA := costScale_pos hμ hp hH
  have hV := costScale_pos hμ hb hH
  have ha := costScale_pos hμ hp hh
  have hw' : 0 < (width μ b hh:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hb le_rfl)
  let r := (width μ b hH:ℝ) / width μ b hh
  have hr : 0 ≤ r := by unfold r; positivity
  refine tilt_cost_scalar hα ⟨lt_trans (by norm_num) hβ.1,hβ.2⟩ hC hK hD
    (by positivity) (div_pos hV hA) (div_pos ha hA) hr ?_ ?_ hc.cost_upper
  · rw [← mul_div_assoc,div_le_div_iff_of_pos_right hA]
    refine hc.power.trans ?_
    refine (mul_le_mul_of_nonneg_left hc.cost_b (show 0 ≤ C * r^β by positivity)).trans_eq ?_
    ring
  · calc
      r * (costScale μ p hh / costScale μ p hH) ≤
          r * (C * (|p-b| * width μ b hh) / costScale μ p hH) :=
        mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right hc.cost_delta hA.le) hr
      _ = C * (|p-b| * width μ b hH) / costScale μ p hH := by unfold r; field_simp
      _ ≤ C * (K * (costScale μ b hH + D*costScale μ p hH)) / costScale μ p hH :=
        div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hw hC.le) hA.le
      _ = C*K*(costScale μ b hH / costScale μ p hH + D) := by field_simp

end LPP.Slab
