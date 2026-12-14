module

public import LPP.ReportRatio.Measure
import Mathlib.Tactic.Linarith

/-! # The singular mass and the absolutely continuous component, §11.1 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportRatio
open ReportGrid ReportLaw ReportAges Reports Refinements Stationary
open SeparationLaw (Sample)
open Profile (Realization)
open ReportMarks (Data)

namespace Model

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (x : Model μ) {g p : Grid}
    {A B : Set Report} {y : Report} {M ε : ℝ}

theorem integrable_Y (hg : x.Ready g) : Integrable (x.Y g) (x.P g) := by
  refine ⟨(x.measurable_Y g).aestronglyMeasurable,
    (hasFiniteIntegral_iff_ofReal (ae_of_all _ (x.Y_nonneg g))).mpr ?_⟩
  have h := x.lintegral_Y hg MeasurableSet.univ
  rw [Measure.restrict_univ] at h
  rw [h]
  exact measure_lt_top _ _

theorem integral_Y (hg : x.Ready g) (hA : MeasurableSet A) :
    ∫ y in A, x.Y g y ∂x.P g = (x.Q g).real (A \ x.singular g) := by
  rw [integral_eq_lintegral_of_nonneg_ae (ae_of_all _ (x.Y_nonneg g))
      (x.measurable_Y g).aestronglyMeasurable,x.lintegral_Y hg hA]
  rfl

theorem integral_le (hg : x.Ready g) (hA : MeasurableSet A) :
    ∫ y in A, x.Y g y ∂x.P g ≤ (x.Q g).real A := by
  rw [x.integral_Y hg hA]
  exact measureReal_mono sdiff_subset

theorem decomposition (hg : x.Ready g) (hA : MeasurableSet A) :
    (x.Q g).real A = (∫ y in A, x.Y g y ∂x.P g) + (x.Q g).real (A ∩ x.singular g) := by
  rw [x.integral_Y hg hA,← measureReal_union (by grind) (hA.inter (x.measurable_singular g))]
  congr 1
  grind

theorem expected_loss (hg : x.Ready g) :
    (x.Q g).real univ - (∫ y, x.Y g y ∂x.P g) = (x.Q g).real (x.singular g) := by
  have h := x.decomposition hg MeasurableSet.univ
  rw [Measure.restrict_univ,univ_inter] at h
  linarith only [h]

theorem positive_of_unflagged (hg : x.Ready g) :
    ∀ᵐ y ∂x.P g, y.1.1 = false → 0 < (x.pair g y).1 := by
  have h : ∀ᵐ y ∂x.P g, y ∉ x.singular g := ae_iff.mpr (by simpa using x.P_singular hg)
  filter_upwards [h] with y hy hf
  exact pos_iff_ne_zero.mpr (fun ha => hy ⟨hf,ha⟩)

theorem Q_mass (g : Grid) :
    (x.Q g).real univ = (truncated μ x.r.ν x.root x.n x.k x.K).real univ := by
  rw [Measure.real_def,Q,Measure.map_apply (x.measurable_alt g) MeasurableSet.univ,preimage_univ]
  rfl

theorem mean_le (hg : x.Ready g) :
    ∫ y, x.Y g y ∂x.P g ≤ (truncated μ x.r.ν x.root x.n x.k x.K).real univ := by
  have h := x.integral_le hg MeasurableSet.univ
  rwa [Measure.restrict_univ,x.Q_mass] at h

end Model
end LPP.ReportRatio
