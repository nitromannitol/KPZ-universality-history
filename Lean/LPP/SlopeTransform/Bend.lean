module

public import LPP.SlopeTransform.Tilt
public import LPP.LocalChange.Joint
public import LPP.SlopeCycle.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The input with two prescribed slopes near a center, pp. 159–160 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.SlopeTransform
open Landscape ParabolicBox Evolution HeightChange LocalChange TwoSided BrownianSupport BrownianTilt

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r s y z l ε : ℝ} {K : Sheet} {f : Curve} {hh : 0 < h}

def value (hh : 0 < h) (r : ℝ) (f : Curve) (y : ℝ) (w : Sample) :=
  truncated r (kh hh w.2) (input 0 w.1 + f) y

theorem measurable_value (hh : 0 < h) (hr : 0 ≤ r) (f : Curve) (y : ℝ) :
    Measurable (value hh r f y) :=
  (measurable_truncated hr y).comp (measurable_data hh f)

theorem bend_sub (hr : 0 ≤ r) (p q : ℝ) {u : ℝ} (hu : |u| ≤ r) :
    bend r p q (0+u) - bend r p q 0 = if u ≤ 0 then p*u else q*u := by
  obtain ⟨h₁,h₂⟩ := abs_le.mp hu
  simp only [bend,ContinuousMap.add_apply,ContinuousMap.smul_apply,smul_eq_mul,ramp_apply,
    zero_add,clip,max_eq_right (neg_nonpos.mpr hr),max_self,min_self,min_eq_right hr,
    max_eq_right h₁]
  split_ifs with h
  · rw [max_eq_left h,min_eq_right h,min_eq_right hr]
    ring
  rw [max_eq_right (le_of_not_ge h),min_eq_left (le_of_not_ge h),min_eq_right h₂]
  ring

theorem bend_lip {p q : ℝ} (hp : |p| ≤ 1) (hq : |q| ≤ 1) :
    HeightChange.Lipschitz 2 (bend r p q) := by
  have he : bend r p q = SlopeCycle.drift (-r) 0 r 0 p q := by
    ext x
    simp [SlopeCycle.drift,HeightChange.line,bend]
  intro x y
  rw [he]
  refine (SlopeCycle.drift_lipschitz (-r) 0 r 0 p q x y).trans (mul_le_mul_of_nonneg_right ?_ (abs_nonneg _))
  rw [abs_zero,sub_zero,sub_zero]
  linarith

theorem shift_input (s p q : ℝ) (w : Sample) :
    input 0 (shift s p q (Real.sqrt 2 / 2) w).1 = input 0 w.1 + bend s p q := by
  ext x
  simp only [shift,move,input_apply,ContinuousMap.add_apply,ContinuousMap.smul_apply,smul_eq_mul]
  have he := Real.sq_sqrt (show (0:ℝ) ≤ 2 by norm_num)
  linear_combination bend s p q x / 2 * he

theorem change_shift (hh : 0 < h) (s r p q : ℝ) (w : Sample) :
    change hh r (shift s p q (Real.sqrt 2 / 2) w) = value hh r (bend s p q) 0 w := by
  unfold change value
  rw [shift_input]
  rfl

theorem value_congr {g : Curve} (hh : 0 < h)
    (hf : ∀ u : ℝ, |u| ≤ r/2 → f (y+u) - f y = g (y+u) - g y) :
    value hh r f y = value hh r g y := by
  funext w
  apply truncated_congr (fun _ _ => rfl)
  intro u hu
  simp only [ContinuousMap.add_apply]
  linarith only [hf u hu]

theorem bend_congr (hh : 0 < h) (hr : 0 ≤ r) (hs : r ≤ s) (p q : ℝ) :
    value hh r (bend s p q) 0 = value hh r (bend r p q) 0 := by
  refine value_congr hh ?_
  intro u hu
  rw [bend_sub (hr.trans hs) p q (by linarith),bend_sub hr p q (by linarith)]

end LPP.SlopeTransform
