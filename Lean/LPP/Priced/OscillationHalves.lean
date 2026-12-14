module

public import LPP.Priced.OscillationScale
import Mathlib.Tactic.Linarith

/-! # Two small exceptional events suffice for the oscillation estimate -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer BlockDensity Shape LowerTail Directional Contact Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R ξ δ : ℝ}

private theorem linked_of_window {p c L : ℝ} {T s₀ s t : ℤ} {hT : 0 < T}
    (hc : WindowCommunicates μ p hT s₀ c L)
    (hs : s₀ ≤ s) (hst : s ≤ t) (ht : t ≤ s₀+T) (hg : (T:ℝ)/L ≤ (t:ℝ)-s) :
    Linked s t (fraction (ρ μ p)) c (width μ p hT) L := by
  intro i j hi hj
  exact hc _ _ ⟨by rw [layer_site]; omega,by rw [layer_site]; omega,hi⟩
    ⟨by rw [layer_site]; omega,by rw [layer_site]; omega,hj⟩
    (by simpa only [layer_site] using hg)

theorem oscillation_halves (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hR : 2 ≤ R) (hξ : 0 < ξ) (hδ : 0 < δ) :
    ∃ (ν : ℝ) (T₀ : ℤ), 0 < ν ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {s₀ s t : ℤ} {c : ℝ} {X : Prices},
        X.InWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T s t →
        (T:ℝ)/R ≤ (t:ℝ)-s →
        ∃ G H : Set ArrayEnv, OnLayers s (midpoint s t) G ∧ OnLayers (midpoint s t) t H ∧
          (iid μ).real G ≤ δ ∧ (iid μ).real H ≤ δ ∧
          {ω | ¬ X.Oscillation μ p hT s₀ s t c R ν ξ ω} ⊆ G ∪ H := by
  obtain ⟨ν,L,M,U,e,θ,N,T₀,hν,hT₀,hL,he,hb,hN,hθ,hsmall,hest⟩ :=
    half_estimates hμ hp₀ hI hα hB hR hξ hδ
  obtain ⟨T₁,hT₁⟩ := exists_int_gt (2*R)
  refine ⟨ν,max T₀ T₁,hν,hT₀.trans_le (le_max_left ..),?_⟩
  intro p hp T hT hlarge hrec s₀ s t c X hw hg
  have hr := one_le_two.trans hR
  have hr' := zero_lt_one.trans_le hr
  have hRL : R ≤ L := by linarith only [hR,hL]
  obtain ⟨ha,hl⟩ := max_le_iff.mp hlarge
  obtain ⟨hc,hhalf⟩ := hest p hp hT ha hrec s₀ c
  have hgap : (2:ℤ) ≤ t-s := by
    have h : (2:ℝ) ≤ (T:ℝ)/R :=
      (le_div_iff₀ hr').mpr (hT₁.le.trans (Int.cast_le.mpr hl))
    exact_mod_cast h.trans hg
  obtain ⟨h₁,h₂⟩ := midpoint_gap hgap hg
  obtain ⟨hs,ht⟩ := midpoint_bounds (by omega : s ≤ t)
  obtain ⟨h₀,_,_,h₃⟩ := hw.layers
  obtain ⟨G,hG,hG',hgood⟩ := hhalf s _ h₀ hs (ht.trans h₃) h₁
  obtain ⟨H,hH,hH',hgood'⟩ := hhalf _ t (h₀.trans hs) ht h₃ h₂
  have hT' : 0 ≤ (T:ℝ) := (Int.cast_pos.mpr hT).le
  have hT₃ := div_le_div_of_nonneg_left hT' (show 0 < 3*R by positivity) hL
  have hsl := linked_of_window hc h₀ hs (ht.trans h₃) (hT₃.trans h₁)
  have htr := linked_of_window hc (h₀.trans hs) ht h₃ (hT₃.trans h₂)
  have hall := (hw.mono hRL).all hc ((div_le_div_of_nonneg_left hT' hr' hRL).trans hg)
  have hp' := hp₀.trans_le hp.1
  have hW : 1 ≤ (width μ p hT:ℝ) := by
    exact_mod_cast (show 1 ≤ width μ p hT from widthAt_pos hμ hp' le_rfl)
  refine ⟨G,H,hG,hH,hG',hH',?_⟩
  intro ω hω
  by_contra hn
  obtain ⟨hn₁,hn₂⟩ := not_or.mp hn
  exact hω (hw.oscillation hall (costScale_pos hμ hp' hT) hW hr hRL he hb hs ht hsl htr
    (hgood ω hn₁) (hgood' ω hn₂) hN hθ hsmall)

end LPP.Priced
