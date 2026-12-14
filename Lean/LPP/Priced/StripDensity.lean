module

public import LPP.Priced.StripPrices

/-! # Conditional concentration for the maximum on one strip, p. 93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Priced.Prices
open Layer BlockDensity

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {D : Prices}
  {s m t : ℤ} {S : Finset ℤ} {d q A : ℝ} {B : ℝ≥0∞} {E : Set ℝ} {G : Set ArrayEnv}

theorem hit_translate_le (hE : MeasurableSet E) (c : ℝ)
    (h : D.law μ s t d q A ≤ B • volume) :
    iid μ (D.hit s t d q A ((fun r => r + c) ⁻¹' E)) ≤ B*volume E := by
  rw [← D.law_apply μ s t d q A (hE.preimage (show Measurable (fun r : ℝ => r+c) from measurable_id.add_const c))]
  refine (h _).trans ?_
  rw [smul_apply,smul_eq_mul,measure_preimage_add_right]

/-- Expose the half containing G. The unexposed half is a priced problem,
and translating its new centering has no effect on volume. -/
theorem strip_density (hE : MeasurableSet E)
    (hG : OnLayers s m G ∨ OnLayers m t G)
    (hl : ∀ (h : (D.eligible s m t S).Nonempty) (ξ : ArrayEnv),
      (toLeft d q ξ h).law μ s m d q A ≤ B • volume)
    (hr : ∀ (h : (D.eligible s m t S).Nonempty) (ξ : ArrayEnv),
      (toRight d q ξ h).law μ m t d q A ≤ B • volume) :
    iid μ (G ∩ D.stripHit s m t S d q A E) ≤ B*volume E*iid μ G := by
  by_cases h : (D.eligible s m t S).Nonempty
  · have hm := D.measurableSet_stripHit s m t S d q A hE
    rcases hG with hG|hG
    · apply splice_le (hG.outside_right t) hm
      intro ξ _
      simp only [stripHit_splice_right d q A h]
      exact hit_translate_le hE _ (hr h ξ)
    · apply splice_le (hG.outside_left s) hm
      intro ξ _
      simp only [stripHit_splice_left d q A h]
      exact hit_translate_le hE _ (hl h ξ)
  · simp [stripHit,h]

end LPP.Priced.Prices
