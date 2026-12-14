module

public import LPP.HeightChange.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Absorbing the number of subintervals uniformly as the duration vanishes -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.HeightChange

open Evolution TwoSided Landscape ParabolicBox

variable {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {h x y u l z C c : ℝ} {hh : 0 < h} {M : Landscape.Field} {f w : Curve} {K : Sheet}

open Real

variable {r R : ℝ}

private theorem polynomial (hc : 0 < c) (hr : 0 < r) (hz : 1 ≤ z) :
    2/r^2 + 1 ≤ (8/c^2+1) * exp (c*z/r) := by
  have hx : 0 ≤ c*z/r := by have := zero_lt_one.trans_le hz; positivity
  have hl : c/(2*r) ≤ exp (c*z/r/2) := by
    apply le_trans _ (add_one_le_exp _)
    have := mul_le_mul_of_nonneg_left hz hc.le
    field_simp
    linarith only [this,hr]
  have h₁ := pow_le_pow_left₀ (by positivity) hl 2
  rw [sq (exp _),← Real.exp_add,add_halves] at h₁
  rw [add_mul,one_mul]
  apply add_le_add _ (one_le_exp_iff.mpr hx)
  refine le_trans ?_ (mul_le_mul_of_nonneg_left h₁ (show 0 ≤ 8/c^2 by positivity))
  field_simp
  norm_num

theorem absorb (hC : 0 < C) (hc : 0 < c) (hR : 0 < R) :
    ∃ K d : ℝ, 0 < K ∧ 0 < d ∧ ∀ (r z : ℝ), 0 < r → r ≤ R → 1 ≤ z →
      ∃ b : ℝ, 0 ≤ b ∧ r*b ≤ z ∧ r^2*Real.sqrt b ≤ Real.sqrt z/2 ∧
        (2/r^2+1)*(C*exp (-c*b)) ≤ K*exp (-d*z) := by
  let B := 4*(1+R^3)
  have hB : 0 < B := by unfold B; positivity
  let c' := c/(2*B)
  have hd : 0 < c' := by unfold c'; positivity
  refine ⟨(8/c'^2+1)*C,c'/R,by positivity,by positivity,?_⟩
  intro r z hr hr' hz
  have hz' := zero_lt_one.trans_le hz
  let b := z/(B*r)
  have hb : 0 < b := by unfold b; positivity
  refine ⟨b,hb.le,?_,?_,?_⟩
  · unfold b
    rw [← mul_div_assoc,div_le_iff₀ (by positivity)]
    have ht : 1 ≤ B := by unfold B; nlinarith [pow_pos hR 3]
    nlinarith only [mul_le_mul_of_nonneg_right ht (mul_nonneg hz'.le hr.le)]
  · apply le_of_sq_le_sq _ (by positivity)
    rw [mul_pow,sq_sqrt hb.le,div_pow,sq_sqrt hz'.le]
    unfold b
    rw [← mul_div_assoc,div_le_div_iff₀ (by positivity) (by positivity)]
    have ht : 4*r^3 ≤ B := by
      unfold B
      linarith only [pow_le_pow_left₀ hr.le hr' 3]
    linarith only [mul_le_mul_of_nonneg_right ht (mul_nonneg hz'.le hr.le)]
  refine (mul_le_mul_of_nonneg_right (polynomial hd hr hz) (by positivity)).trans ?_
  rw [mul_mul_mul_comm,← exp_add]
  refine mul_le_mul_of_nonneg_left (exp_le_exp.mpr ?_) (by positivity)
  have he : -c*b = -(2*(c'*z/r)) := by unfold b c'; field_simp
  have ht := div_le_div_of_nonneg_left (by positivity : 0 ≤ c'*z) hr hr'
  rw [he,neg_mul,show c'/R*z = c'*z/R by ring]
  linarith only [ht]

end LPP.HeightChange
