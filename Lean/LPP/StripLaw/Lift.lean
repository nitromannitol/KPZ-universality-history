module

public import LPP.StripLaw.Completion

/-! # The local-function formulation of T4 is equivalent to the full-field formulation -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped unitInterval

namespace LPP.StripLaw
open Landscape ParabolicBox

variable {ν : ProbabilityMeasure Landscape.Field} {h r ε : ℝ} {hh : 0 < h}
    {S : Finset ℝ} {Ω : Type} [MeasurableSpace Ω] {P : ProbabilityMeasure Ω}
    {K : Ω → Sheet} {Y : ↥S → Ω → C(Interval r,ℝ)}

/-- The original joint law is extended by independent uniforms. Each full copy is
sampled using only its observed local function and one independent uniform. -/
theorem LocalCoupled.complete (hp : LocalCoupled ν hh r ε P K Y) (hr : 0 ≤ r) :
    ∃ Q : ProbabilityMeasure (Family S), Coupled ν hh r ε Q := by
  obtain ⟨k,_,hk,he⟩ := complete_one (continuous_kh hh).measurable hp.kernel (none : Option ↥S)
  choose g hg hl hu using fun y : S =>
    complete_one (continuous_curve hh r y).measurable (hp.marginal y) (some y)
  let R := (P : Measure Ω).prod (seedLaw S)
  let f (p : Ω × Seeds S) : Family S := fun i =>
    match i with
    | none => k (K p.1,p.2 none)
    | some y => g y (Y y p.1,p.2 (some y))
  have hf (i : Option ↥S) :
      MeasurePreserving (fun p => f p i) R (ν : Measure Landscape.Field) := by
    cases i with
    | none => exact hk
    | some y => exact hl y
  have hm : Measurable f := Measurable.of_eval fun i => (hf i).measurable
  let Q := ProbabilityMeasure.map ⟨R,inferInstance⟩ f
  have hQ : MeasurePreserving f R (Q : Measure (Family S)) := ⟨hm,rfl⟩
  refine ⟨Q,?_,?_,?_⟩
  · intro i
    apply ProbabilityMeasure.toMeasure_injective
    change Measure.map (fun M => M i) (Measure.map f R) = _
    rw [Measure.map_map (measurable_pi_apply i) hm]
    exact (hf i).map_eq
  · intro ι G hd
    exact independent_transport hQ (fun i => (continuous_group (G i)).measurable)
      (hp.independent_completion hr g hg G hd)
  intro y
  let A := {M : Family S | ¬ Matches hh r y M}
  let B := {ω | restriction r y (K ω) ≠ Y y ω}
  have hA : MeasurableSet A := (isClosed_matches hh r y).measurableSet.compl
  have eq : (f ⁻¹' A) =ᵐ[R] (Prod.fst ⁻¹' B) := by
    filter_upwards [he,hu y] with p h₀ h₁
    change (¬ Matches hh r y (f p)) ↔ restriction r y (K p.1) ≠ Y y p.1
    rw [matches_iff]
    change (restriction r y (kh hh (k (K p.1,p.2 none))) ≠
      curve hh r y (g y (Y y p.1,p.2 (some y)))) ↔ _
    rw [h₀,h₁]
  rw [← hQ.measureReal_preimage hA.nullMeasurableSet,measureReal_congr eq]
  exact (ENNReal.toReal_mono (measure_ne_top _ _) (measurePreserving_fst.measure_preimage_le B)).trans
    (hp.error y)

theorem LocalT4.full_fields (ht : LocalT4 ν) : T4 ν := by
  obtain ⟨C,c,hC,hc,ht⟩ := ht
  refine ⟨C,c,hC,hc,?_⟩
  intro h hh r hr S
  obtain ⟨Ω,m,P,K,Y,hp⟩ := ht hh r hr S
  exact hp.complete (zero_le_one.trans hr)

theorem localT4_iff : LocalT4 ν ↔ T4 ν :=
  ⟨LocalT4.full_fields,T4.local_functions⟩

end LPP.StripLaw
