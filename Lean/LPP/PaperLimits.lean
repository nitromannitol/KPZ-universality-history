module

public import LPP.Paper
public import LPP.Landscape.LocalTests

/-! # Theorems 13.1 and 14.1 with local copies on compact intervals -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology

namespace LPP.Paper
open Landscape AiryNormalization

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure Landscape.Field}
  {v : ℝ}

/-- Theorem 13.1, projected onto the two forward Brownian tests and local
strip copies. The version with the remaining conclusions of T3 is
`Landscape.theorem13_1`. Neither proof needs a reference model. -/
theorem theorem13_1 (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1) :
    let fields := actualFieldLaw μ (ReportRatio.D μ) v
    IsTightMeasureSet (range fun n => (fields n : Measure Landscape.Field)) ∧
    ∀ k : ℕ → ℕ, Tendsto k atTop atTop → ∀ P : ProbabilityMeasure Landscape.Field,
      Tendsto (fun n => fields (k n)) atTop (𝓝 P) →
      T1 P ∧ ParabolicBox.T2 P ∧ BrownianTests P ∧ StripLaw.LocalT4 P := by
  obtain ⟨ht,h⟩ := Landscape.theorem13_1 hμ hv
  exact ⟨ht,fun k hk P hp => limitProperties_iff_local.mp (h k hk P hp)⟩

/-- Theorem 14.1 and its converse. The forward direction requires only
local copies of the functions on [−r/2, r/2]. The reverse direction
comes from the exponential reference model. -/
theorem characterization (hDOV : DOV22) (hDV : DV26) (hDZ : DZ25) :
    (T1 ν ∧ ParabolicBox.T2 ν ∧ BrownianTests ν ∧ StripLaw.LocalT4 ν) ↔
      ∃ airy : ProbabilityMeasure Sheet, IsAiry airy ∧ IsLandscape airy ν := by
  rw [← limitProperties_iff_local]
  refine ⟨theorem14_1 hDOV hDV hDZ,?_⟩
  rintro ⟨A,hA,hν⟩
  obtain ⟨airy,ha,hd,hb⟩ := hDOV
  have he := hA.unique ha
  subst A
  rw [hd.unique hν hd.spec]
  exact Replacement.reference_properties hd hb (hDV ha hd.reference hd.spec).1.input

end LPP.Paper
