module

public import LPP.Priced.OscillationHalves
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-! # Conversion of estimates on each half to conditional oscillation, (7.7) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer BlockDensity Shape LowerTail Directional Contact Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R D ξ ε : ℝ}

private theorem two_exceptional {C : ℝ} (hC : 0 < C) (hε : 0 < ε)
    {G H Y F : Set ArrayEnv} (hy : 0 < (iid μ).real Y)
    (hg : (iid μ).real (G ∩ Y) / (iid μ).real Y ≤ C * Real.sqrt ((iid μ).real G))
    (hh : (iid μ).real (H ∩ Y) / (iid μ).real Y ≤ C * Real.sqrt ((iid μ).real H))
    (hg' : (iid μ).real G ≤ (ε/(2*C))^2) (hh' : (iid μ).real H ≤ (ε/(2*C))^2)
    (hf : F ⊆ G ∪ H) :
    (iid μ).real (F ∩ Y) / (iid μ).real Y ≤ ε := by
  have h (p : ℝ) (hp : p ≤ (ε/(2*C))^2) : C * Real.sqrt p ≤ ε/2 := by
    have hs := Real.sqrt_le_sqrt hp
    rw [Real.sqrt_sq (by positivity)] at hs
    rw [show ε/2 = C*(ε/(2*C)) by field_simp]
    exact mul_le_mul_of_nonneg_left hs hC.le
  have hs : F ∩ Y ⊆ (G ∩ Y) ∪ (H ∩ Y) := by
    rw [← union_inter_distrib_right]
    exact fun _ h => ⟨hf h.1,h.2⟩
  have h₁ := (measureReal_mono hs (measure_ne_top (iid μ) _)).trans
    (measureReal_union_le _ _)
  refine (div_le_div_of_nonneg_right h₁ hy.le).trans ?_
  rw [add_div]
  exact (add_le_add (hg.trans (h _ hg')) (hh.trans (h _ hh'))).trans_eq (add_halves _)

/-- Reduce (7.7) to the half-interval assertion (7.6). -/
theorem oscillation_of_half (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hR : 2 ≤ R) (hξ : 0 < ξ) (hε : 0 < ε)
    (hh : ∃ (C : ℝ) (N : ℤ), 0 < C ∧ 0 < N ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), N ≤ T → IsRecord μ p hT α B →
      ∀ {s₀ s t : ℤ} {c : ℝ} {X : Prices},
        X.InWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T s t →
        (T:ℝ)/R ≤ (t:ℝ)-s →
        ∀ {E : Set ℝ}, MeasurableSet E → E ⊆ Icc (-D) D → 0 < volume E →
        ∀ {G : Set ArrayEnv}, (OnLayers s (midpoint s t) G ∨ OnLayers (midpoint s t) t G) →
        let H := X.hit s t (Shape.slope μ p) (price μ p) (costScale μ p hT) E
        0 < (iid μ).real H ∧
          (iid μ).real (G ∩ H) / (iid μ).real H ≤ C * Real.sqrt ((iid μ).real G)) :
    ∃ (ν : ℝ) (T₀ : ℤ), 0 < ν ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {s₀ s t : ℤ} {c : ℝ} {X : Prices},
        X.InWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T s t →
        (T:ℝ)/R ≤ (t:ℝ)-s →
        ∀ {E : Set ℝ}, MeasurableSet E → E ⊆ Icc (-D) D → 0 < volume E →
        let H := X.hit s t (Shape.slope μ p) (price μ p) (costScale μ p hT) E
        0 < (iid μ).real H ∧
          (iid μ).real ({ω | ¬ X.Oscillation μ p hT s₀ s t c R ν ξ ω} ∩ H) /
            (iid μ).real H ≤ ε := by
  obtain ⟨C,N,hC,_,hz⟩ := hh
  have hδ : 0 < (ε/(2*C))^2 := by positivity
  obtain ⟨ν,M,hν,hM,hy⟩ := oscillation_halves hμ hp₀ hI hα hB hR hξ hδ
  refine ⟨ν,max M N,hν,hM.trans_le (le_max_left ..),?_⟩
  intro p hp T hT hlarge hr s₀ s t c X hw hg E hE hsub hv
  obtain ⟨hm,hn⟩ := max_le_iff.mp hlarge
  obtain ⟨G,H,hG,hH,hg',hh',hf⟩ := hy p hp hT hm hr hw hg
  obtain ⟨hp',h₁⟩ := hz p hp hT hn hr hw hg hE hsub hv (.inl hG)
  have h₂ := (hz p hp hT hn hr hw hg hE hsub hv (.inr hH)).2
  exact ⟨hp',two_exceptional hC hε hp' h₁ h₂ hg' hh' hf⟩

end LPP.Priced
