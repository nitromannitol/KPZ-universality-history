module

public import LPP.RewardTubes.Core

/-! # Identical laws and independence for paired reward tubes, p. 105 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.RewardTubes
open Layer Priced BlockDensity LocalKernel

variable {W α v c c' d q A : ℝ} {s t k : ℤ}
  {I J : Set ℝ} {E E' : Set ArrayEnv}

theorem counted_disjoint (s t : ℤ)
    (hd : Disjoint (tube v c W α) (tube v c' W α)) :
    Disjoint (counted s t v c W α) (counted s t v c' W α) :=
  hd.mono inter_subset_left inter_subset_left

theorem counted_mono {β : ℝ} (h : β ≤ α) :
    counted s t v c W β ⊆ counted s t v c W α :=
  fun _ ha => ⟨le_trans ha.1 h,ha.2⟩

theorem freeMax_law (μ : Measure ℝ) [IsProbabilityMeasure μ] (s t : ℤ)
    (d q A v c α : ℝ) (hW : 0 < W) (z z' : ℝ) (hI : MeasurableSet I) :
    (iid μ).real (freeMax s t d q A v (origin c W (rounded v c W s z')) W α ⁻¹' I) =
    (iid μ).real (freeMax s t d q A v (origin c W (rounded v c W s z)) W α ⁻¹' I) := by
  obtain ⟨k,hk⟩ := rounded_shift v c hW s z z'
  rw [hk,show freeMax s t d q A v (origin c W (rounded v c W s z)+k) W α =
    freeMax s t d q A v (origin c W (rounded v c W s z)) W α ∘ translate (site k 0) from
    funext (freeMax_translate s t d q A v _ α hW k),Set.preimage_comp]
  exact (iid_translate μ _).measureReal_preimage
    (hI.preimage (measurable_freeMax ..)).nullMeasurableSet

theorem freeMax_inter (μ : Measure ℝ) [IsProbabilityMeasure μ] (s t : ℤ) (d q A : ℝ)
    (hd : Disjoint (tube v c W α) (tube v c' W α)) (hI : MeasurableSet I) (hJ : MeasurableSet J) :
    (iid μ).real ((freeMax s t d q A v c W α ⁻¹' I) ∩ (freeMax s t d q A v c' W α ⁻¹' J)) =
      (iid μ).real (freeMax s t d q A v c W α ⁻¹' I) *
      (iid μ).real (freeMax s t d q A v c' W α ⁻¹' J) :=
  Reads.inter_real μ (reads_freeMax _ _ _ _ _ _ _ _ _ hI)
    (reads_freeMax _ _ _ _ _ _ _ _ _ hJ) (counted_disjoint s t hd)

/-- The second event translates back to the first, with its free maximum
carried by the same translation. -/
theorem freeMax_law_inter (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (s t : ℤ) (d q A v α : ℝ) (hW : 0 < W) (hc : c' = c+k) (hE : MeasurableSet E)
    (he : ∀ ω, ω ∈ E' ↔ translate (site k 0) ω ∈ E) (hJ : MeasurableSet J) :
    (iid μ).real (E' ∩ (freeMax s t d q A v c' W α ⁻¹' J)) =
    (iid μ).real (E ∩ (freeMax s t d q A v c W α ⁻¹' J)) := by
  have hh : E' ∩ (freeMax s t d q A v c' W α ⁻¹' J) =
      translate (site k 0) ⁻¹' (E ∩ (freeMax s t d q A v c W α ⁻¹' J)) := by
    ext ω
    simp only [mem_inter_iff,mem_preimage,he ω,hc,freeMax_translate _ _ _ _ _ _ _ _ hW k]
  rw [hh]
  exact (iid_translate μ _).measureReal_preimage
    (hE.inter (hJ.preimage (measurable_freeMax ..))).nullMeasurableSet

/-- With arbitrary translated local conditions, the joint probability
factors into two one-tube probabilities, both at the first center. -/
theorem freeMax_pair_inter (μ : Measure ℝ) [IsProbabilityMeasure μ] (d q A : ℝ)
    (hW : 0 < W) (hc : c' = c+k) (hd : Disjoint (tube v c W α) (tube v c' W α))
    (hE : Reads (counted s t v c W α) E) (hE' : Reads (counted s t v c' W α) E')
    (he : ∀ ω, ω ∈ E' ↔ translate (site k 0) ω ∈ E)
    (hI : MeasurableSet I) (hJ : MeasurableSet J) :
    (iid μ).real ((E ∩ E') ∩
      ((freeMax s t d q A v c W α ⁻¹' I) ∩ (freeMax s t d q A v c' W α ⁻¹' J))) =
    (iid μ).real (E ∩ (freeMax s t d q A v c W α ⁻¹' I)) *
    (iid μ).real (E ∩ (freeMax s t d q A v c W α ⁻¹' J)) := by
  have h₁ := hE.inter (reads_freeMax s t d q A v c W α hI)
  have h₂ := hE'.inter (reads_freeMax s t d q A v c' W α hJ)
  rw [inter_inter_inter_comm,Reads.inter_real μ h₁ h₂ (counted_disjoint s t hd),
    freeMax_law_inter μ s t d q A v α hW hc hE.1 he hJ]

/-- Conditional rectangle identity, including the case of null conditioning
events under Lean's real division convention. -/
theorem freeMax_conditional (μ : Measure ℝ) [IsProbabilityMeasure μ] (d q A : ℝ)
    (hW : 0 < W) (hc : c' = c+k) (hd : Disjoint (tube v c W α) (tube v c' W α))
    (hE : Reads (counted s t v c W α) E) (hE' : Reads (counted s t v c' W α) E')
    (he : ∀ ω, ω ∈ E' ↔ translate (site k 0) ω ∈ E)
    (hI : MeasurableSet I) (hJ : MeasurableSet J) :
    (iid μ).real ((E ∩ E') ∩
      ((freeMax s t d q A v c W α ⁻¹' I) ∩ (freeMax s t d q A v c' W α ⁻¹' J))) /
      (iid μ).real (E ∩ E') =
    ((iid μ).real (E ∩ (freeMax s t d q A v c W α ⁻¹' I)) / (iid μ).real E) *
    ((iid μ).real (E ∩ (freeMax s t d q A v c W α ⁻¹' J)) / (iid μ).real E) := by
  have hh : (iid μ).real E' = (iid μ).real E := by
    rw [show E' = translate (site k 0) ⁻¹' E from Set.ext he]
    exact (iid_translate μ _).measureReal_preimage hE.1.nullMeasurableSet
  rw [freeMax_pair_inter μ d q A hW hc hd hE hE' he hI hJ,
    Reads.inter_real μ hE hE' (counted_disjoint s t hd),hh,div_mul_div_comm]

end LPP.RewardTubes
