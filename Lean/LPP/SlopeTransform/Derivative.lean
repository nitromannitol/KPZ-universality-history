module

public import LPP.SlopeTransform.Mean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Diagonal derivative of the local transform, p. 161 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.SlopeTransform
open Landscape ParabolicBox Evolution HeightChange LocalChange TwoSided BrownianSupport BrownianTilt

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r s y z l ε : ℝ} {K : Sheet} {f : Curve} {hh : 0 < h}

theorem diagonal (hW : IsBrownian W) (hh : 0 < h) (hr : 0 ≤ r) (m : ℝ) :
    deriv (Jr W ν hh r · (m : ℂ)) (m : ℂ) =
      (((∫ w, value hh r (line m) 0 w ∂WK W ν) / 2 : ℝ) : ℂ) := by
  have hv : value hh r (bend r m m) 0 = value hh r (line m) 0 := by
    refine value_congr hh ?_
    intro u hu
    rw [bend_sub hr m m (by linarith)]
    simp [line]
  have he := integral_shift (ν:=ν) hW hr m m (measurable_change hh hr)
  simp only [change_shift,hv,density] at he
  rw [← he]
  exact (moments (ν:=ν) hW hr).deriv_diagonal (measurable_left r) (measurable_right r)
    (measurable_change hh hr) (.of_forall fun _ => abs_truncated hr _ _ _) m

theorem derivative (hW : IsBrownian W) (hT : T2 ν) (ht : T3 ν) (hh : 0 < h) (m : ℝ) :
    Tendsto (fun r => deriv (Jr W ν hh r · (m : ℂ)) (m : ℂ)) atTop (𝓝 ((m:ℂ)^2/8)) := by
  have hm := (Complex.continuous_ofReal.tendsto _).comp
    ((limit_mean hW hT ht hh m).div_const 2)
  rw [show (((m^2/4/2 : ℝ) : ℂ)) = (m:ℂ)^2/8 by push_cast; ring] at hm
  exact hm.congr' ((eventually_ge_atTop 0).mono fun _ hr => (diagonal hW hh hr m).symm)

end LPP.SlopeTransform
