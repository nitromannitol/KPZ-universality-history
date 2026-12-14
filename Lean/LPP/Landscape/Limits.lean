module

public import LPP.TightWindow.Proposition
public import LPP.FieldLimit.Symmetry
public import LPP.FieldIndep.Proposition
public import LPP.LimitCut.Proposition
public import LPP.ParabolicBox.Proposition
public import LPP.ParabolicPoint.Proposition
public import LPP.StripGrid.Proposition
public import LPP.StripLaw.Profiles

/-! # Subsequence limits in Theorem 13.1, T1, T2 and T4 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology ProbabilityTheory

namespace LPP.Landscape
open Shape Contact
open ReportRatio (D)

structure T1 (ν : ProbabilityMeasure Field) : Prop where
  translation : ∀ u z, ν.map (FieldLimit.shift u z) = ν
  reversal : ν.map FieldLimit.reverse = ν
  independent : ∀ {ι : Type} (s t : ι → ℝ),
    Pairwise (fun i j => Disjoint (Ioo (s i) (t i)) (Ioo (s j) (t j))) →
      iIndepFun (fun i => FieldIndep.restrict (s i) (t i)) (ν : Measure Field)
  composition : ∀ᵐ M ∂(ν : Measure Field), Composition M

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v : ℝ}
  {k : ℕ → ℕ} {ν : ProbabilityMeasure Field}

theorem limit_properties (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1)
    (hk : Tendsto k atTop atTop)
    (hν : Tendsto (fun n => actualFieldLaw μ (D μ) v (k n)) atTop (𝓝 ν)) :
    T1 ν ∧ ParabolicBox.T2 ν ∧ StripLaw.T4 ν := by
  let d := deriv (simplex μ) v
  obtain ⟨hα,hβ⟩ := scales_pos hμ hv
  have hvd : velocity μ d = v := Curvature.velocity_deriv_simplex hμ hv
  have ht := LimitCut.composition (ν := ν) hμ hα hβ d hk
  rw [hvd] at ht
  have hc := ht hν
  have hnorm := lam_mul_beta_sq (ProfileRate.D_pos hμ d) ((shape_regular hμ).curvature_pos hv)
  simp only [actualFieldLaw] at hν
  exact ⟨⟨FieldLimit.translation hk hβ hν,FieldLimit.reversal hμ hk hα hβ hν,
    fun {_} => FieldIndep.independent hk hβ hν,hc⟩,
    ParabolicBox.lemma_13_2 hc (ParabolicPoint.prescribed hμ (DualRatio.local_ratio hμ)
      hv hα hβ hnorm hk hν),
    StripLaw.t4 (StripGrid.good hμ hv hβ _ _ _) hk hβ hν⟩

end LPP.Landscape
