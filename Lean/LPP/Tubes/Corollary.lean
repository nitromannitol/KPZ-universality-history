module

public import LPP.Tubes.Cover
public import LPP.Alternation.Probability
public import LPP.Separation.Proposition
import Mathlib.Tactic.Linarith

/-! # A deterministic choice of tubes, Corollary 7.9 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Tubes
open Layer Alternation Separation Slab Shape LowerTail Directional Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B D γ : ℝ}

/-- The grid, radius and number of intervals are chosen once and for all
before the record, the label, the horizontal origin or the environment. -/
theorem corollary_7_9 (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 1 ≤ D) (hg : 0 < γ) :
    ∃ (m : ℕ) (r : ℝ) (G : Finset ℝ) (T₀ : ℤ),
      0 < m ∧ r ∈ Ioc (0:ℝ) (1/8) ∧ (∀ z ∈ G, |z|+r ≤ D+2) ∧ 2*(m:ℤ) ≤ T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ c : ℝ, (iid μ).real {ω | ¬ Captured T (fraction (ρ μ p)) c
        (width μ p hT) D m r G ω} ≤ γ := by
  have hg' : 0 < γ/3 := by positivity
  obtain ⟨ξ,_,hu⟩ := endpoint_control hμ hp₀ hI hα hB
  obtain ⟨X,_,hx⟩ := hu hD hg'
  obtain ⟨θ,hθ,hv⟩ := regularity hμ hp₀ hI hα hB
  obtain ⟨M,hM,hr⟩ := hv hD hg'
  obtain ⟨δ,T₁,hδ,_,hs⟩ := lemma_7_8 hμ hp₀ hI hα hB
    (hD.trans (le_max_left D X)) hg'
  obtain ⟨m,G,hm,hm',hG,hgri⟩ := choose_mesh hD hθ M hδ
  refine ⟨m,δ/8,G,max (2*(m:ℤ)) T₁,hm,⟨by linarith only [hδ.1],by linarith only [hδ.2]⟩,
    hG,le_max_left ..,?_⟩
  intro p hp T hT ht hrec c
  obtain ⟨hsize,ht'⟩ := max_le_iff.mp ht
  have h₁ := hx p hp hT hrec c
  have h₂ := hr p hp hT hrec c
  have h₃ := (hs p hp hT ht' hrec c le_rfl).2
  refine le_trans ?_ ((measureReal_union_le _ _).trans
    ((add_le_add ((measureReal_union_le _ _).trans (add_le_add h₁ h₂)) h₃).trans
    (show γ/3+γ/3+γ/3 ≤ γ by linarith)))
  apply measureReal_mono _ (measure_ne_top _ _)
  intro ω hw
  by_contra h
  simp only [mem_union,mem_ofPred,not_or,not_not] at h
  exact hw (captured_of_no_hit (costScale_pos hμ (hp₀.trans_le hp.1) hT)
    hD hδ.1 hm hsize (zero_le_one.trans hM) hθ hm' h.1.2 hgri h.1.1 h.2)

end LPP.Tubes
