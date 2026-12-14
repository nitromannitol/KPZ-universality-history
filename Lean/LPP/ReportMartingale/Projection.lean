module

public import LPP.ReportMartingale.Tail
public import LPP.Directional.Fiber
public import LPP.Reports.Observation

/-! # Projection of an original event onto a finer report -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Classical

namespace LPP.ReportMartingale

variable {Ω R : Type*} [MeasurableSpace Ω] [MeasurableSpace R]
  [StandardBorelSpace Ω] [Nonempty Ω] [MeasurableEq R]
  {P : Measure Ω} [IsProbabilityMeasure P] {w : Ω → R} {T : Set Ω}

def projection (P : Measure Ω) [IsProbabilityMeasure P] (w : Ω → R) (T : Set Ω) : Set Ω :=
  {ω | 0 < condDistrib id w P (w ω) T}

omit [MeasurableEq R] in
theorem measurable_projection (P : Measure Ω) [IsProbabilityMeasure P] (w : Ω → R)
    (ht : MeasurableSet T) :
    MeasurableSet[MeasurableSpace.comap w inferInstance] (projection P w T) :=
  ⟨{b | 0 < condDistrib id w P b T},
    measurableSet_lt measurable_const (ProbabilityTheory.Kernel.measurable_coe _ ht),rfl⟩

omit [MeasurableEq R] in
theorem ae_projection (P : Measure Ω) [IsProbabilityMeasure P] (hw : Measurable w)
    (ht : MeasurableSet T) :
    ∀ᵐ ω ∂P, ω ∈ T → ω ∈ projection P w T := by
  let E := projection P w T
  have hm := measurable_projection P w ht
  have he : P (Eᶜ ∩ T) = 0 := by
    rw [← Set.preimage_id (s := T),← setLIntegral_condDistrib_of_measurableSet hw
      (aemeasurable_id (μ := P)) ht hm.compl]
    refine (lintegral_congr_ae ?_).trans lintegral_zero
    filter_upwards [ae_restrict_mem (hw.comap_le _ hm.compl)] with ω hω
    exact bot_unique (not_lt.mp hω)
  rw [ae_iff]
  refine measure_mono_null ?_ he
  exact fun _ h => ⟨(not_imp.mp h).2,(not_imp.mp h).1⟩

/-- On the projected event the actual report has a realization satisfying
the original test. This also keeps the input profile and exterior, as they
are part of the report. -/
theorem ae_witness (P : Measure Ω) [IsProbabilityMeasure P] (hw : Measurable w)
    (T : Set Ω) :
    ∀ᵐ ω ∂P, ω ∈ projection P w T → ∃ ω' ∈ T, w ω' = w ω := by
  let : IsProbabilityMeasure (P.map w) :=
    ⟨by rw [Measure.map_apply hw MeasurableSet.univ,Set.preimage_univ,measure_univ]⟩
  have hm : MeasurePreserving w P (P.map w) := ⟨hw,rfl⟩
  have hf := Directional.fiber_full hm (ae_of_all P fun _ => True.intro)
  filter_upwards [ae_of_ae_map hw.aemeasurable hf] with ω hω hpos
  by_contra hn
  refine (ne_of_gt hpos) (measure_mono_null ?_ (ae_iff.mp hω))
  exact fun ω' h' he => hn ⟨ω',h',he.1⟩

end LPP.ReportMartingale
