module

public import LPP.Replacement.Proposition
public import LPP.ExpJoint.Proposition
public import LPP.ReferenceEquilibrium.Proposition
public import LPP.ProfileMeasure.Adjoint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Reference equilibrium, the adjoint identity and reduction to §14.6 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.Replacement
open Landscape Evolution ProfileMeasure Cylinder

variable {airy : ProbabilityMeasure Sheet} {ν : ProbabilityMeasure Landscape.Field}
  {W : ProbabilityMeasure Curve} {F G : Curve → ℝ≥0∞} {h : ℝ}

theorem reference_properties (hDOV : DOVInput airy) (hb : LandscapeBounds.Bounds hDOV.reference)
    (hi : DV.Input hDOV.reference) : LimitProperties hDOV.reference :=
  ⟨hi.t1 hDOV.spec hb,hb.t2,ReferenceEquilibrium.t3 hb (hi.t1 hDOV.spec hb) hb.t2
    (fun {_} hW {_} hh => ExpJoint.symmetric hi hb.t2 hW hh),reference_t4 hb hi⟩

theorem adjoint (hb : LandscapeBounds.Bounds ν) (hi : DV.Input ν)
    (hW : TwoSided.IsBrownian W) (hh : 0 ≤ h) (hF : Measurable F) (hG : Measurable G) :
    (∫⁻ f, F f * transition ν h G f ∂μ W) =
      ∫⁻ f, R (transition ν h (R F)) f * G f ∂μ W :=
  adjoint_of_symmetric hW (fun {_} hp => ExpJoint.symmetric hi hb.t2 hW hp) hh hF hG

/-- Reduction of Theorem 1.1 to a single comparison at short times.
The estimate is an internal proof obligation of §§14.3–14.6. -/
theorem main_of_local_comparison {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {GUE : ProbabilityMeasure ℝ} (hμ : ConditionB μ)
    (hDOV : DOVInput airy) (hb : LandscapeBounds.Bounds hDOV.reference)
    (hDV : DVOnePoint hDOV.reference GUE) (hi : DV.Input hDOV.reference) (hDZ : DZInput hDOV)
    (he : ∀ ν, LimitProperties ν → LimitProperties hDOV.reference → ∀ t : ℝ, 0 < t →
      ∀ P Q : ProbabilityMeasure Curve, Admissible TwoSided.law P → Admissible TwoSided.law Q →
      Estimate TwoSided.law ν hDOV.reference (test P) (R (test Q)) t) :
    MainConclusion μ hDOV.reference GUE :=
  main_of_estimate hμ hDOV hb hDV hi hDZ
    (fun {_} hh => ExpJoint.symmetric hi hb.t2 TwoSided.isBrownian_law hh)
    (fun ν hν => he ν hν (reference_properties hDOV hb hi))

end LPP.Replacement
