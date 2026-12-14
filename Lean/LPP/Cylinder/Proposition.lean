module

public import LPP.Cylinder.Fatou
public import LPP.Wedge.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # From the comparison of barrier tests to the landscape, §§14.6–14.8 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Cylinder
open Landscape Evolution ProfileMeasure
open scoped ENNReal

variable {ν reference : ProbabilityMeasure Landscape.Field} {h : ℝ} {W : ProbabilityMeasure Curve}


/-- The integrated identity at the end of §14.6. -/
def Comparison (W : ProbabilityMeasure Curve) (ν reference : ProbabilityMeasure Landscape.Field)
    (h : ℝ) : Prop :=
  ∀ P Q : ProbabilityMeasure Curve, Admissible W P → Admissible W Q →
    (∫⁻ f, test P f * transition ν h (R (test Q)) f ∂μ W) =
      ∫⁻ f, test P f * transition reference h (R (test Q)) f ∂μ W

theorem Comparison.cylinders (hc : Comparison W ν reference h) (hW : TwoSided.IsBrownian W)
    (hT : ParabolicBox.T2 ν) (hR : ParabolicBox.T2 reference) (A B : Data) :
    joint W ν h (event A B) = joint W reference h (event A B) := by
  choose P hP hp using concentrated hW A
  choose Q hQ hq using concentrated hW B
  have hp' : ∀ n, At A n (P n) := hp
  have hq' : ∀ n, At B n (Q n) := hq
  rw [recover hW hT h hp' hq',recover hW hR h hp' hq']
  apply congrArg (fun u : ℕ → ℝ≥0∞ => liminf u atTop)
  funext n
  exact (lintegral_joint_mul W ν h (measurable_test (P n))
    (measurable_R (measurable_test (Q n)))).trans
    ((hc _ _ (hP n) (hQ n)).trans (lintegral_joint_mul W reference h
      (measurable_test (P n)) (measurable_R (measurable_test (Q n)))).symm)

theorem Comparison.joint_eq (hc : Comparison W ν reference h) (hW : TwoSided.IsBrownian W)
    (hT : ParabolicBox.T2 ν) (hS : T3 ν) (hR : ParabolicBox.T2 reference) (hh : 0 < h) :
    joint W ν h = joint W reference h :=
  Cylinder.joint_eq hW hT hS hh (hc.cylinders hW hT hR)

variable {airy : ProbabilityMeasure Sheet}

theorem identify (hDOV : DOVInput airy) (hDZ : DZInput hDOV)
    (hν : LimitProperties ν) (hR : ParabolicBox.T2 hDOV.reference)
    (hc : ∀ h : ℝ, 0 < h → Comparison TwoSided.law ν hDOV.reference h) :
    ν = hDOV.reference :=
  Wedge.identify hDOV hDZ hν.t1 hν.t2 hR fun h hh =>
    (hc h hh).joint_eq TwoSided.isBrownian_law hν.t2 hν.t3 hR hh

theorem main_of_comparison {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {GUE : ProbabilityMeasure ℝ} (hμ : ConditionB μ)
    (hDOV : DOVInput airy) (hDV : DVOnePoint hDOV.reference GUE) (hDZ : DZInput hDOV)
    (hR : ParabolicBox.T2 hDOV.reference)
    (hc : ∀ ν, LimitProperties ν → ∀ h : ℝ, 0 < h →
      Comparison TwoSided.law ν hDOV.reference h) :
    MainConclusion μ hDOV.reference GUE :=
  Wedge.main_of_joint hμ hDOV hDV hDZ hR fun ν hν h hh =>
    (hc ν hν h hh).joint_eq TwoSided.isBrownian_law hν.t2 hν.t3 hR hh

end LPP.Cylinder
