module

public import LPP.ParabolicBox.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Shearing and rescaling a rectangle to the unit square, p. 147 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ParabolicBox
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h p b x y z s t u a A C c : ℝ}

def shifted (h p b s x : ℝ) : ℝ := h^(2/3:ℝ)*(p+x+b*s)

def tilt (hh : 0 < h) (p b : ℝ) (M : Landscape.Field) : Landscape.Field where
  toFun q := h^((-1:ℝ)/3) *
    M (atTimes (mul_lt_mul_of_pos_left q.property hh)
      (shifted h p b q.val.1.1 q.val.1.2,shifted h p b q.val.2.1 q.val.2.2)) +
    2*b*(q.val.2.2-q.val.1.2) + b^2*(q.val.2.1-q.val.1.1)
  continuous_toFun := by
    unfold atTimes shifted
    fun_prop

theorem tilt_apply (hh : 0 < h) (p b : ℝ) (M : Landscape.Field)
    (hst : s < t) (x y : ℝ) :
    tilt hh p b M (atTimes hst (x,y)) =
      h^((-1:ℝ)/3) * M (atTimes (mul_lt_mul_of_pos_left hst hh)
        (shifted h p b s x,shifted h p b t y)) + 2*b*(y-x) + b^2*(t-s) := rfl

theorem joins_tilt (hh : 0 < h) (p b : ℝ) (hc : Composition M) :
    Joins (tilt hh p b M) := by
  intro s u t hs ht x z y
  rw [tilt_apply,tilt_apply,tilt_apply]
  have he := (hc (mul_lt_mul_of_pos_left hs hh) (mul_lt_mul_of_pos_left ht hh)
    (shifted h p b s x) (shifted h p b t y)).2
    (mem_range_self (shifted h p b u z))
  linarith only [mul_le_mul_of_nonneg_left he (by positivity : 0 ≤ h^((-1:ℝ)/3))]

theorem shifted_parabola (hh : 0 < h) (p b : ℝ) (hst : s < t) (x y : ℝ) :
    h^((-1:ℝ)/3) * ((shifted h p b t y-shifted h p b s x)^2/(h*t-h*s)) =
    (y-x)^2/(t-s) + 2*b*(y-x) + b^2*(t-s) := by
  have hs : t-s ≠ 0 := (sub_pos.mpr hst).ne'
  have hpow : h^((-1:ℝ)/3) * (h^(2/3:ℝ))^2 = h := by
    rw [← Real.rpow_mul_natCast hh.le,← Real.rpow_add hh]
    norm_num
  unfold shifted
  rw [← mul_sub,← mul_sub,mul_pow,← mul_div_assoc,← mul_assoc,hpow]
  field_simp
  ring

theorem point_tilt (hh : 0 < h) (p b : ℝ) (ht : PointTail ν id C c) :
    PointTail ν (tilt hh p b) C c := by
  intro s t hst x y a ha
  let i := shifted h p b s x
  let j := shifted h p b t y
  have hu := mul_lt_mul_of_pos_left hst hh
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans (ht hu i j a ha)
  intro M hm
  have hs : h^((-1:ℝ)/3) * (a*(h*t-h*s)^(1/3:ℝ)) = a*(t-s)^(1/3:ℝ) := by
    rw [← mul_sub,Real.mul_rpow hh.le (sub_pos.mpr hst).le,
      mul_left_comm,← mul_assoc (h^((-1:ℝ)/3)),← Real.rpow_add hh]
    norm_num
  apply (mul_lt_mul_iff_right₀ (show 0 < h^((-1:ℝ)/3) by positivity)).mp
  rw [hs,← abs_of_pos (show 0 < h^((-1:ℝ)/3) by positivity),← abs_mul,mul_add,id_eq]
  unfold i j
  rw [shifted_parabola hh p b hst]
  change _ < |tilt hh p b M _ + _| at hm
  rw [tilt_apply] at hm
  convert hm using 2
  ring

theorem unit_value (hh : 0 < h) (p b : ℝ) (M : Landscape.Field) (x y : ℝ) :
    kh hh M (x,y) + (x-y)^2 =
      tilt hh p b M (atTimes zero_lt_one (x-p,y-(p+b))) +
        (x-p-(y-(p+b)))^2 := by
  rw [kh_apply,tilt_apply]
  simp only [shifted,mul_zero,add_zero,add_sub_cancel,mul_one,sub_zero,
    show p+(y-(p+b))+b = y by ring]
  ring

end LPP.ParabolicBox
