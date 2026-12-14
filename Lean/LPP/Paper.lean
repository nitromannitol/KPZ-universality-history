module

public import LPP.Landscape.Universality
public import LPP.AiryNormalization.Proposition
public import LPP.GUENormalization.Proposition
public import LPP.DVWindow.Proposition

/-!
# Strong KPZ universality for last-passage percolation

The three literature inputs below refer only to the normalized reference
laws, exponential LPP, and the operator characterization. None refers to the
weight measure μ, its limiting field, or the estimates for that field.
The hypotheses are local to each theorem.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Paper
open Landscape AiryNormalization GUENormalization

/-- Existence of the normalized Airy sheet, the landscape specification,
and the symmetry and tail estimates for that landscape. -/
def DOV22 : Prop :=
  ∃ airy : ProbabilityMeasure Sheet, IsAiry airy ∧
    ∃ h : DOVInput airy, LandscapeBounds.Bounds h.reference

/-- Exponential LPP on compact windows and the single-point law.
The meaning of GUE Tracy–Widom is expanded using the definition on p. 3. -/
def DV26 : Prop :=
  ∀ {airy : ProbabilityMeasure Sheet}, IsAiry airy →
    ∀ ν : ProbabilityMeasure Landscape.Field, IsLandscape airy ν →
      DV.WindowInput ν ∧ ∃ GUE : ProbabilityMeasure ℝ, IsGUE GUE ∧ DVOnePoint ν GUE

/-- The rational operator characterization specialized to continuous fields. -/
def DZ25 : Prop :=
  ∀ {airy : ProbabilityMeasure Sheet}, IsAiry airy → ∀ h : DOVInput airy, DZInput h

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure Landscape.Field}

/-- Theorem 14.1. The four limit properties identify the law, with the
Airy sheet normalization fixed on p. 2. -/
theorem theorem14_1 (hDOV : DOV22) (hDV : DV26) (hDZ : DZ25) (hν : LimitProperties ν) :
    ∃ airy : ProbabilityMeasure Sheet, IsAiry airy ∧ IsLandscape airy ν := by
  obtain ⟨airy, ha, hd, hb⟩ := hDOV
  have hi := (hDV ha hd.reference hd.spec).1.input
  rw [Landscape.theorem14_1 hd hb hi (hDZ ha hd) hν]
  exact ⟨airy, ha, hd.spec⟩

/-- Theorem 1.1. The same reference laws work for every interior direction. -/
theorem theorem1_1 (hμ : ConditionB μ) (hDOV : DOV22) (hDV : DV26) (hDZ : DZ25) :
    ∃ (airy : ProbabilityMeasure Sheet) (P : ProbabilityMeasure Landscape.Field)
      (GUE : ProbabilityMeasure ℝ),
      IsAiry airy ∧ IsLandscape airy P ∧ IsGUE GUE ∧ MainConclusion μ P GUE := by
  obtain ⟨airy, ha, hd, hb⟩ := hDOV
  obtain ⟨hc, GUE, hg, ho⟩ := hDV ha hd.reference hd.spec
  exact ⟨airy, hd.reference, GUE, ha, hd.spec, hg,
    theorem1_1_of_inputs hμ hd hb hc.input ho (hDZ ha hd)⟩

/-- For any given laws in the stated normalizations. -/
theorem main_for (hμ : ConditionB μ) (hDOV : DOV22) (hDV : DV26) (hDZ : DZ25)
    {airy : ProbabilityMeasure Sheet} {GUE : ProbabilityMeasure ℝ}
    (ha : IsAiry airy) (hν : IsLandscape airy ν) (hg : IsGUE GUE) :
    MainConclusion μ ν GUE := by
  obtain ⟨A, P, G, hA, hP, hG, h⟩ := theorem1_1 hμ hDOV hDV hDZ
  obtain ⟨S, hS, hd, -⟩ := hDOV
  have h₁ := hA.unique ha
  have h₂ := hS.unique ha
  subst A S
  rwa [hd.unique hP hν, hG.unique hg] at h

end LPP.Paper
