module

public import LPP.Priced.StripBasic
public import LPP.Priced.StripValue
public import LPP.Priced.FarMiddle
public import LPP.Layer.Uniform

/-! # High-probability completions using only one counted interval -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal Classical

namespace LPP.Priced
open BlockDensity Layer

/-- A global estimate with exceptional set F can be imposed on an interval
by requiring the existence of one good extension. We take the measurable
exceptional event that almost every fresh exterior fails. -/
theorem onLayers_completion (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (s t : ℤ) (F : Set ArrayEnv) :
    ∃ G : Set ArrayEnv, OnLayers s t G ∧ (iid μ).real G ≤ (iid μ).real F ∧
      ∀ ω ∉ G, ∃ η ∉ F, ∀ a ∈ layers s t, ω a = η a := by
  let H := toMeasurable (iid μ) F
  let S := (layers s t)ᶜ
  let f (ω : ArrayEnv) := iid μ {η | splice S (ω,η) ∈ H}
  let G : Set ArrayEnv := {ω | f ω = 1}
  have hp := splice_preserving μ S
  have hh : MeasurableSet H := measurableSet_toMeasurable ..
  have hf : Measurable f := measurable_measure_prodMk_left (hh.preimage hp.measurable)
  have hg : MeasurableSet G := hf (measurableSet_singleton 1)
  refine ⟨G,⟨hg,?_⟩,?_,?_⟩
  · intro ω η he
    have heq (ζ : ArrayEnv) : splice S (ω,ζ) = splice S (η,ζ) := by
      funext a
      by_cases ha : a ∈ S
      · simp [splice,ha]
      simp [splice,ha,he a ha]
    simp only [G,f,mem_ofPred,heq]
  · apply ENNReal.toReal_mono (measure_ne_top _ _)
    calc
      iid μ G = ∫⁻ ω, G.indicator (fun _ => (1:ℝ≥0∞)) ω ∂iid μ := by
        rw [lintegral_indicator hg,setLIntegral_const,one_mul]
      _ ≤ ∫⁻ ω, f ω ∂iid μ := by
        apply lintegral_mono
        intro ω
        by_cases h : ω ∈ G
        · rw [indicator_of_mem h]
          exact (show f ω = 1 from h).ge
        rw [indicator_of_notMem h]
        exact bot_le
      _ = (iid μ).prod (iid μ) (splice S ⁻¹' H) :=
        (Measure.prod_apply (hh.preimage hp.measurable)).symm
      _ = iid μ F := (hp.measure_preimage hh.nullMeasurableSet).trans (measure_toMeasurable ..)
  intro ω hω
  have h : ∃ ζ, splice S (ω,ζ) ∉ H := by
    by_contra! h
    have he : {ζ | splice S (ω,ζ) ∈ H} = univ := Set.eq_univ_of_forall h
    exact hω (show f ω = 1 by unfold f; rw [he,measure_univ])
  obtain ⟨ζ,hζ⟩ := h
  exact ⟨splice S (ω,ζ),fun h' => hζ (subset_toMeasurable _ _ h'),
    fun a ha => (ite_eq_right (show a ∉ S from fun h => h ha)).symm⟩

end LPP.Priced
