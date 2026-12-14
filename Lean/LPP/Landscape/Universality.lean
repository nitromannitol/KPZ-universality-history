module

public import LPP.ScaledTests.Proposition
public import LPP.Replacement.Reference
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Identification of every subsequential limit and Theorem 1.1 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.Landscape

variable {airy : ProbabilityMeasure Sheet} {GUE : ProbabilityMeasure ℝ}
    {ν : ProbabilityMeasure Field} {μ : Measure ℝ} [IsProbabilityMeasure μ] {v : ℝ}

/-- The transition law from every finite rational narrow-wedge input.
The comparison is proved for a pair of models, one of which satisfies
the adjoint identity obtained from exponential LPP. -/
theorem narrow_laws (hDOV : DOVInput airy)
    (hb : LandscapeBounds.Bounds hDOV.reference) (hi : DV.Input hDOV.reference)
    (hν : LimitProperties ν) : NarrowLaws ν hDOV.reference := by
  have href := Replacement.reference_properties hDOV hb hi
  refine Wedge.narrow hν.t2 href.t2 ?_
  intro t ht
  have hc := Replacement.compare TwoSided.isBrownian_law hν.t1 hν.t2 href.t1 href.t2
    (fun {_} hh => ExpJoint.symmetric hi href.t2 TwoSided.isBrownian_law hh) ht
    (fun _ _ hP hQ => ScaledTests.replacement TwoSided.isBrownian_law hν href hP hQ ht)
  exact hc.joint_eq TwoSided.isBrownian_law hν.t2 hν.t3 href.t2 ht

/-- Theorem 14.1, p. 153. The unknown field enters only through T1–T4. -/
theorem theorem14_1 (hDOV : DOVInput airy)
    (hb : LandscapeBounds.Bounds hDOV.reference) (hi : DV.Input hDOV.reference)
    (hDZ : DZInput hDOV) (hν : LimitProperties ν) : ν = hDOV.reference :=
  identify_of_narrow hDOV hDZ hν.t1 hν.t2 (narrow_laws hDOV hb hi hν)

theorem represented_limits (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1)
    (hDOV : DOVInput airy) (hb : LandscapeBounds.Bounds hDOV.reference)
    (hi : DV.Input hDOV.reference) (hDZ : DZInput hDOV) :
    RepresentedLimits airy (actualFieldLaw μ (ReportRatio.D μ) v) :=
  represented_of_narrow hμ hDOV hDZ (fun _ => narrow_laws hDOV hb hi) hv

theorem field_limit (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1)
    (hDOV : DOVInput airy) (hb : LandscapeBounds.Bounds hDOV.reference)
    (hi : DV.Input hDOV.reference) (hDZ : DZInput hDOV) :
    Tendsto (actualFieldLaw μ (ReportRatio.D μ) v) atTop (𝓝 hDOV.reference) :=
  hDOV.convergence (theorem13_1 hμ hv).1 (represented_limits hμ hv hDOV hb hi hDZ)

/-- Theorem 1.1, p. 3, with the literature inputs as explicit hypotheses. -/
theorem theorem1_1_of_inputs (hμ : ConditionB μ)
    (hDOV : DOVInput airy) (hb : LandscapeBounds.Bounds hDOV.reference)
    (hi : DV.Input hDOV.reference) (hDV : DVOnePoint hDOV.reference GUE) (hDZ : DZInput hDOV) :
    MainConclusion μ hDOV.reference GUE :=
  TightWindow.main_of_represented hμ hDOV hDV
    (fun _ hv => represented_limits hμ hv hDOV hb hi hDZ)

end LPP.Landscape
