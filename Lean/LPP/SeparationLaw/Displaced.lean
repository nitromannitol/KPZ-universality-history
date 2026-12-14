module

public import LPP.SeparationLaw.Basic

/-! # The displaced measure and its source coordinate, p. 110 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State) (k : ℕ)

def weight (o : Source) (σ : State) : ℝ≥0∞ :=
  ENNReal.ofReal (KF μ (marks μ o σ).1 (marks μ o σ).2)

theorem weight_le_one (o : Source) (σ : State) : weight μ o σ ≤ 1 :=
  ENNReal.ofReal_le_one.mpr (KF_le_one ..)

theorem measurable_weight (hμ : ConditionB μ) (o : Source) : Measurable (weight μ o) :=
  ((KF_continuous hμ).measurable.comp (measurable_marks μ o)).ennreal_ofReal

def sourceLaw (o : Source) : Measure State :=
  ((ν : Measure State).restrict {σ | success μ k o σ}).withDensity (weight μ o)

theorem sourceLaw_le (o : Source) : sourceLaw μ ν k o ≤ (ν : Measure State) := by
  have hh : weight μ o ≤ᵐ[(ν : Measure State).restrict {σ | success μ k o σ}]
      (1 : State → ℝ≥0∞) := ae_of_all _ (weight_le_one μ o)
  refine (withDensity_mono hh).trans ?_
  rw [withDensity_one]
  exact Measure.restrict_le_self

instance (o : Source) : IsFiniteMeasure (sourceLaw μ ν k o) :=
  isFiniteMeasure_of_le _ (sourceLaw_le μ ν k o)

theorem sourceLaw_zero {o : Source} (h : o.2 ∉ Icc (-(o.1:ℤ)) 0 ∨ o.1 + 1 < k) :
    sourceLaw μ ν k o = 0 := by
  have he : {σ | success μ k o σ} = ∅ := by
    refine eq_empty_of_forall_notMem fun σ hs => ?_
    exact h.elim (fun hx => hx (success.range hs).1) (success.age hs).not_gt
  simp [sourceLaw,he]

def displaced : Measure Sample :=
  Measure.sum fun o : Source => (sourceLaw μ ν k o).map (Prod.mk o)

theorem measurable_tag (o : Source) : Measurable (Prod.mk o : State → Sample) :=
  measurable_const.prodMk measurable_id

theorem displaced_apply {E : Set Sample} (hE : MeasurableSet E) :
    displaced μ ν k E = ∑' o : Source, sourceLaw μ ν k o (Prod.mk o ⁻¹' E) := by
  rw [displaced,Measure.sum_apply _ hE]
  exact tsum_congr fun o => Measure.map_apply (measurable_tag o) hE

instance : SFinite (displaced μ ν k) := by unfold displaced; infer_instance

theorem displaced_lintegral {T : Sample → ℝ≥0∞} (hT : Measurable T) :
    (∫⁻ r, T r ∂displaced μ ν k) =
      ∑' o : Source, ∫⁻ σ, T (o,σ) ∂sourceLaw μ ν k o := by
  rw [displaced,lintegral_sum_measure]
  exact tsum_congr fun o => lintegral_map hT (measurable_tag o)

end LPP.SeparationLaw
