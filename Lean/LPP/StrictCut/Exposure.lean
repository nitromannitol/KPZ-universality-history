module

public import LPP.StrictCut.Basic

/-! # Keeping earlier heights and later continuations fixed, p. 115 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.StrictCut
open Profile Stationary SeparationLaw

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {ν : ProbabilityMeasure State} {v : ℝ} {s : ℕ} {o : Option Source}

theorem row_independent (hν : RecoveringLaw (iidLaw μ) ν) (hv : v ∈ Ioo (0:ℝ) 1)
    (hlim : DirectionalLimit ν v) (ha : After s o) :
    IndepFun (prior μ s o) (fun σ => (later s σ,W (-(s:ℤ)) σ)) (ν : Measure State) := by
  obtain ⟨X,hX,he⟩ := adapted_prior (μ := μ) hv hlim ha
  have hi := (indep_future_of_measurable_past hν hX).congr he (ae_eq_refl _)
  let t := -(s:ℤ)-1
  let f (z : Ioi t → Row) :=
    ((fun n : ℕ => z ⟨-(s:ℤ)+n+1,by unfold t; rw [mem_Ioi]; omega⟩),
      z ⟨-(s:ℤ),by unfold t; rw [mem_Ioi]; omega⟩)
  have hf : Measurable f := by unfold f; fun_prop
  exact hi.comp measurable_id hf

theorem pair_preserving (hν : RecoveringLaw (iidLaw μ) ν) (hv : v ∈ Ioo (0:ℝ) 1)
    (hlim : DirectionalLimit ν v) (ha : After s o) {l r : ℤ} (hl : l ≠ r) :
    ∃ ρ : Measure (Row × (ℕ → Row)), IsProbabilityMeasure ρ ∧
      MeasurePreserving (fun σ => ((prior μ s o σ,later s σ),
        W (-(s:ℤ)) σ l,W (-(s:ℤ)) σ r)) (ν : Measure State) (ρ.prod (μ.prod μ)) := by
  let P := (ν : Measure State).map (prior μ s o)
  let Q := (ν : Measure State).map (later s)
  have hp : IsProbabilityMeasure P :=
    (Measure.isProbabilityMeasure_map_iff (measurable_prior ..).aemeasurable).mpr inferInstance
  have hq : IsProbabilityMeasure Q :=
    (Measure.isProbabilityMeasure_map_iff (measurable_later ..).aemeasurable).mpr inferInstance
  let t := -(s:ℤ)
  have hi : IndepFun (later s) (W t) (ν : Measure State) := by
    let f (z : Ioi t → Row) (n : ℕ) := z ⟨t+n+1,by rw [mem_Ioi]; omega⟩
    have hf : Measurable f := by unfold f; fun_prop
    exact (indep_W_future hν t).symm.comp hf measurable_id
  have hy : MeasurePreserving (fun σ => (later s σ,W t σ)) (ν : Measure State)
      (Q.prod (rowLaw μ)) := by
    refine ⟨(measurable_later s).prodMk (measurable_W t),?_⟩
    rw [hi.map_prod_eq_prod_map_map (measurable_later s).aemeasurable
      (measurable_W t).aemeasurable,(W_preserving hν t).map_eq]
  have hz : MeasurePreserving (fun σ => (prior μ s o σ,later s σ,W t σ))
      (ν : Measure State) (P.prod (Q.prod (rowLaw μ))) := by
    refine ⟨(measurable_prior ..).prodMk hy.measurable,?_⟩
    rw [(row_independent hν hv hlim ha).map_prod_eq_prod_map_map
      (measurable_prior ..).aemeasurable hy.measurable.aemeasurable,hy.map_eq]
  have he : MeasurePreserving (fun w : Row => (w l,w r)) (rowLaw μ) (μ.prod μ) :=
    ⟨by fun_prop,Measure.infinitePi_map_eval_prod (P := fun _ : ℤ => μ) hl⟩
  have hid : MeasurePreserving id (P.prod Q) (P.prod Q) := ⟨measurable_id,Measure.map_id⟩
  exact ⟨P.prod Q,by infer_instance,(hid.prod he).comp
    ((MeasurePreserving.symm _ (measurePreserving_prodAssoc P Q (rowLaw μ))).comp hz)⟩

end LPP.StrictCut
