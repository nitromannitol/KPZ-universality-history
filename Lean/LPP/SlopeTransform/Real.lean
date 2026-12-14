module

public import LPP.SlopeTransform.Bend
public import LPP.SlopeAnalytic.Integral
public import LPP.SlopeAnalytic.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The transform does not depend on the outer radius, p. 160 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.SlopeTransform
open Landscape ParabolicBox Evolution HeightChange LocalChange TwoSided BrownianSupport BrownianTilt

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r s y z l ε : ℝ} {K : Sheet} {f : Curve} {hh : 0 < h}

theorem term_real (s p q x y d : ℝ) :
    term s p q x y d = ((weightR s p q x y * Real.exp ((p-q)/2*d) : ℝ) : ℂ) := by
  rw [term,Z_real]
  push_cast
  congr 2
  ring

theorem J_real (hW : IsBrownian W) (hh : 0 < h) (hr : 0 ≤ r) (hs : r ≤ s) (p q : ℝ) :
    J W ν hh s r p q =
      ((∫ w, Real.exp ((p-q)/2 * value hh r (bend r p q) 0 w) ∂WK W ν : ℝ) : ℂ) := by
  have hm : Measurable (fun w => Real.exp ((p-q)/2 * change hh r w)) :=
    Real.continuous_exp.measurable.comp (measurable_const.mul (measurable_change hh hr))
  have ha := integral_shift (ν:=ν) hW (hr.trans hs) p q hm
  simp only [change_shift,bend_congr hh hr hs] at ha
  simp only [J,term_real,integral_complex_ofReal,← ha,density]

theorem Jr_self (hW : IsBrownian W) (hh : 0 < h) (hr : 0 ≤ r) (p : ℝ) :
    Jr W ν hh r p p = 1 := by
  rw [Jr,J_real hW hh hr le_rfl]
  simp

theorem diff_left (hW : IsBrownian W) (hh : 0 < h) (hr : 0 ≤ r) (hs : 0 ≤ s) (q : ℂ) :
    Differentiable ℂ (J W ν hh s r · q) :=
  (moments (ν:=ν) hW hs).differentiable_left (measurable_left s) (measurable_right s)
    (measurable_change hh hr) (.of_forall fun _ => abs_truncated hr _ _ _) q

theorem diff_right (hW : IsBrownian W) (hh : 0 < h) (hr : 0 ≤ r) (hs : 0 ≤ s) (p : ℂ) :
    Differentiable ℂ (J W ν hh s r p) :=
  (moments (ν:=ν) hW hs).differentiable_right (measurable_left s) (measurable_right s)
    (measurable_change hh hr) (.of_forall fun _ => abs_truncated hr _ _ _) p

/-- Extend first in one slope and then in the other. The real identity
only uses the increments in the local interval. -/
theorem outer_radius (hW : IsBrownian W) (hh : 0 < h) (hr : 0 ≤ r) (hs : r ≤ s) (p q : ℂ) :
    J W ν hh s r p q = Jr W ν hh r p q := by
  have ha : 0 < ‖p‖ + 1 := by positivity
  have hb : 0 < ‖q‖ + 1 := by positivity
  unfold Jr
  refine SlopeAnalytic.eqOn_disk hb
    (diff_right hW hh hr (hr.trans hs) p).differentiableOn
    (diff_right hW hh hr hr p).differentiableOn ?_
    (show q ∈ Metric.ball 0 (‖q‖+1) by simp)
  intro y _
  refine SlopeAnalytic.eqOn_disk ha
    (diff_left hW hh hr (hr.trans hs) y).differentiableOn
    (diff_left hW hh hr hr y).differentiableOn ?_
    (show p ∈ Metric.ball 0 (‖p‖+1) by simp)
  intro x _
  rw [J_real hW hh hr hs,J_real hW hh hr le_rfl]

end LPP.SlopeTransform
