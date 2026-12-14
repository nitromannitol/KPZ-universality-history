module

public import LPP.RewardTubes.Reads
import Mathlib.Tactic.Linarith

/-! # Exterior tests via splicing fresh weights, Lemma 8.1 -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped ENNReal

namespace LPP.RewardTrial
open BlockDensity RewardTubes

variable {U S : Set Site} {E : Set ArrayEnv} {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {δ : ℝ}

/-- Event on the fresh sample after exposing the exterior ω. -/
def test (U : Set Site) (ω : ArrayEnv) (E : Set ArrayEnv) : Set ArrayEnv :=
  {η | splice U (ω,η) ∈ E}

/-- Exterior configurations on which the fresh probability of failure is small. -/
def tolerable (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (U : Set Site) (δ : ℝ) (E : Set ArrayEnv) : Set ArrayEnv :=
  {ω | (iid μ).real (test U ω Eᶜ) ≤ δ}

theorem reads_test (U : Set Site) (ω : ArrayEnv) (he : Reads S E) :
    Reads S (test U ω E) := by
  have hm : Measurable (fun η : ArrayEnv => splice U (ω,η)) := by
    refine Measurable.of_eval fun z => ?_
    by_cases hz : z ∈ U
    · simp only [splice,hz,ite_true]
      exact measurable_pi_apply _
    simp only [splice,hz,ite_false]
    exact measurable_const
  refine ⟨he.1.preimage hm,?_⟩
  intro ξ η h
  apply he.2
  intro z hz
  simp only [splice,h z hz]

theorem reads_test_failure (U : Set Site) (ω : ArrayEnv) (he : Reads S E) :
    Reads S (test U ω Eᶜ) :=
  reads_test U ω ⟨he.1.compl,fun ξ η h => not_congr (he.2 ξ η h)⟩

theorem reads_tolerable (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (U : Set Site) (δ : ℝ) (he : Reads S E) : Reads (S \ U) (tolerable μ U δ E) := by
  have hp := splice_preserving μ U
  have hme : Measurable (fun ω => iid μ (test U ω Eᶜ)) :=
    measurable_measure_prodMk_left (he.1.compl.preimage hp.measurable)
  refine ⟨measurableSet_le hme.ennreal_toReal measurable_const,?_⟩
  intro ω η h
  have ht : test U ω Eᶜ = test U η Eᶜ := by
    ext ξ
    refine not_congr (he.2 _ _ ?_)
    intro a ha
    by_cases hu : a ∈ U
    · simp [splice,hu]
    simp [splice,hu,h a ⟨ha,hu⟩]
  unfold tolerable
  simp only [mem_ofPred,ht]

/-- Conditional Markov inequality on the exterior. -/
theorem exterior_failure (hδ : 0 < δ) (U : Set Site)
    (he : Reads S E) (hp : (iid μ).real Eᶜ ≤ δ^2) :
    (iid μ).real (tolerable μ U δ E)ᶜ ≤ δ := by
  let G := (tolerable μ U δ E)ᶜ
  have hg : MeasurableSet G := (reads_tolerable μ U δ he).1.compl
  have hm := splice_preserving μ U
  have h : ENNReal.ofReal δ * iid μ G ≤ iid μ Eᶜ := by
    calc
      ENNReal.ofReal δ * iid μ G = ∫⁻ ω, G.indicator (fun _ => ENNReal.ofReal δ) ω ∂iid μ := by
        rw [lintegral_indicator hg,setLIntegral_const]
      _ ≤ ∫⁻ ω, iid μ (test U ω Eᶜ) ∂iid μ := by
        apply lintegral_mono
        intro ω
        by_cases hw : ω ∈ G
        · rw [indicator_of_mem hw]
          have hlt : δ ≤ (iid μ).real (test U ω Eᶜ) := (lt_of_not_ge hw).le
          exact (ENNReal.ofReal_le_ofReal hlt).trans_eq (ofReal_measureReal (measure_ne_top _ _))
        rw [indicator_of_notMem hw]
        exact bot_le
      _ = (iid μ).prod (iid μ) (splice U ⁻¹' Eᶜ) :=
        (Measure.prod_apply (he.1.compl.preimage hm.measurable)).symm
      _ = iid μ Eᶜ := hm.measure_preimage he.1.compl.nullMeasurableSet
  have h' := ENNReal.toReal_mono (measure_ne_top _ _) h
  rw [ENNReal.toReal_mul,ENNReal.toReal_ofReal hδ.le] at h'
  have hs : δ*(iid μ).real G ≤ δ^2 := h'.trans hp
  rw [pow_two] at hs
  exact le_of_mul_le_mul_left hs hδ

end LPP.RewardTrial
