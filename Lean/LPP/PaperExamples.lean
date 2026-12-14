module

public import LPP.Paper
public import LPP.AffineWeights.Proposition
public import LPP.Model.Power
public import LPP.Model.Step

/-! # Common limiting laws for the examples on pp. 1–3 -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set Topology

namespace LPP.Paper
open Landscape AiryNormalization GUENormalization Examples

/-- Choose the reference laws once, before choosing the weight distribution. -/
theorem universal (hDOV : DOV22) (hDV : DV26) (hDZ : DZ25) :
    ∃ (airy : ProbabilityMeasure Sheet) (P : ProbabilityMeasure Landscape.Field)
      (GUE : ProbabilityMeasure ℝ),
      IsAiry airy ∧ IsLandscape airy P ∧ IsGUE GUE ∧
        ∀ (μ : Measure ℝ) [IsProbabilityMeasure μ], ConditionB μ → MainConclusion μ P GUE := by
  obtain ⟨airy, P, GUE, ha, hp, hg, -⟩ := theorem1_1 uniform_conditionB hDOV hDV hDZ
  exact ⟨airy, P, GUE, ha, hp, hg, fun _ _ hμ => main_for hμ hDOV hDV hDZ ha hp hg⟩

/-- All three concrete examples from the introduction, including arbitrarily
singular power densities with exponent strictly greater than −1. -/
theorem examples (hDOV : DOV22) (hDV : DV26) (hDZ : DZ25) :
    ∃ (airy : ProbabilityMeasure Sheet) (P : ProbabilityMeasure Landscape.Field)
      (GUE : ProbabilityMeasure ℝ),
      IsAiry airy ∧ IsLandscape airy P ∧ IsGUE GUE ∧
      MainConclusion uniformWeights P GUE ∧ MainConclusion (law step) P GUE ∧
      ∀ (a : ℝ) (ha : 0 < a) (ha' : a < 1),
        letI := (power_density ha ha').probability
        MainConclusion (law (power a)) P GUE := by
  obtain ⟨airy, P, GUE, ha, hp, hg, h⟩ := universal hDOV hDV hDZ
  refine ⟨airy, P, GUE, ha, hp, hg, h _ uniform_conditionB, h _ step_conditionB, ?_⟩
  intro a h0 h1
  let := (power_density h0 h1).probability
  exact h _ (power_conditionB h0 h1)

/-- A positive affine transformation can move the support out of [0,1].
The normalized laws still converge, with the transformed parameters. -/
theorem affine_limit {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)
    (hDOV : DOV22) (hDV : DV26) (hDZ : DZ25) :
    ∃ (airy : ProbabilityMeasure Sheet) (P : ProbabilityMeasure Landscape.Field),
      IsAiry airy ∧ IsLandscape airy P ∧
      ∀ (a c v : ℝ), 0 < c → v ∈ Ioo (0:ℝ) 1 →
        Tendsto (AffineWeights.normalizedLaw μ a c v) atTop (𝓝 P) := by
  obtain ⟨airy, ha, hd, hb⟩ := hDOV
  refine ⟨airy, hd.reference, ha, hd.spec, ?_⟩
  intro a c v hc hv
  rw [AffineWeights.normalizedLaw_eq hμ a hc hv]
  exact field_limit hμ hv hd hb (hDV ha hd.reference hd.spec).1.input (hDZ ha hd)

end LPP.Paper
