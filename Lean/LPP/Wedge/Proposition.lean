module

public import LPP.Wedge.Recovery
public import LPP.BrownianSupport.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The joint measure determines the field, §14.7 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Wedge
open Landscape Evolution

variable {ν reference : ProbabilityMeasure Landscape.Field} {t : ℚ} {M : Landscape.Field}


open ProfileMeasure

theorem narrow (hT : ParabolicBox.T2 ν) (hR : ParabolicBox.T2 reference)
    (hj : ∀ h : ℝ, 0 < h → joint TwoSided.law ν h = joint TwoSided.law reference h) :
    NarrowLaws ν reference :=
  narrow_of_joint TwoSided.isBrownian_law hT hR hj
    (fun _ hf _ hε => BrownianSupport.measure_pos TwoSided.isBrownian_law hf hε)

variable {airy : ProbabilityMeasure Sheet}

theorem identify (hDOV : DOVInput airy) (hDZ : DZInput hDOV)
    (ht : T1 ν) (hT : ParabolicBox.T2 ν) (hR : ParabolicBox.T2 hDOV.reference)
    (hj : ∀ h : ℝ, 0 < h →
      joint TwoSided.law ν h = joint TwoSided.law hDOV.reference h) :
    ν = hDOV.reference :=
  identify_of_narrow hDOV hDZ ht hT (narrow hT hR hj)

theorem main_of_joint {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {GUE : ProbabilityMeasure ℝ} (hμ : ConditionB μ)
    (hDOV : DOVInput airy) (hDV : DVOnePoint hDOV.reference GUE) (hDZ : DZInput hDOV)
    (hR : ParabolicBox.T2 hDOV.reference)
    (hj : ∀ ν, LimitProperties ν → ∀ h : ℝ, 0 < h →
      joint TwoSided.law ν h = joint TwoSided.law hDOV.reference h) :
    MainConclusion μ hDOV.reference GUE :=
  main_of_narrow hμ hDOV hDV hDZ fun ν h => narrow h.t2 hR (hj ν h)

end LPP.Wedge
