module

public import LPP.InnerBox.Transfer
public import LPP.InnerBox.Select
public import LPP.BoundaryData.Attainment
import Mathlib.Tactic.Linarith

/-! # Exact control of the auxiliary scores at the selected endpoints -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.InnerBox
open BlockDensity BoundaryData ReportMarks
open Walk (Trace vertex Valid)

variable {X : Site → ℝ} {s t t₀ : ℤ} {D C : ℝ} {ξ : ArrayEnv} {π : Trace}
  {μ : Measure ℝ} {z : Data}

/-- Every optimizer for the input profile, if it stays in the agreeing
region, attains the unrestricted auxiliary score at its endpoints. -/
theorem Inside.attains (h : Inside X s t C ξ) (he : Agrees X s t D ξ z.2)
    (hD : C ≤ D) (hl : t₀ ≤ s) (ht : s ≤ t) (hp : Tight μ none z t₀ s t π)
    (hm : Within X s t D π) (hx : |X (vertex π s)| ≤ 1) (hy : |X (vertex π t)| ≤ 1) :
    ∃ a : Path (vertex π s) (vertex π t), EqOn (Layer.station a) π (Icc s t) ∧
      a.IsGeodesic ξ ∧ arrival ξ a.le + row t₀ s z (π s) = row t₀ t z (π t) := by
  obtain ⟨a,ha⟩ := hp.1.path ht
  obtain ⟨τ,hτ,hs',ht',hw⟩ := h.connect he hD μ
    (Walk.layer_vertex ..) (Walk.layer_vertex ..) hx hy a.le
  have hu := BoundaryData.arrival_le μ z hl ht hτ
  rw [hw,hs',ht',Walk.fst_vertex,Walk.fst_vertex] at hu
  have hv : a.arrival ξ + row t₀ s z (π s) = row t₀ t z (π t) := by
    rw [path_score μ ξ a ha,he.arrival μ hm]
    exact hp.arrival ht
  have hm' : a.arrival ξ = arrival ξ a.le := le_antisymm (a.arrival_le ξ)
    (le_of_add_le_add_right (hu.trans_eq hv.symm))
  exact ⟨a,ha,(a.isGeodesic_iff_arrival ξ).mpr hm',hm' ▸ hv⟩


theorem Inside.exchange {p q : Trace} {δ : ℝ}
    (h : Inside X s t C ξ) (he : Agrees X s t D ξ z.2)
    (hD : C ≤ D) (hl : t₀ ≤ s) (ht : s ≤ t)
    (hπ : Tight μ none z t₀ s t p) (hτ' : Tight μ none z t₀ s t q)
    (hf : Flat X s t δ ξ) (hr : Reach X s t) (hδ : 3*δ ≤ 1)
    (hi : Within X s t D p) (hj : Within X s t D q)
    (ha : |X (vertex p s)| ≤ 3*δ)
    (hb : |X (vertex q s)| ≤ 3*δ)
    (hx : |X (vertex p t)| ≤ 3*δ)
    (hy : |X (vertex q t)| ≤ 3*δ) :
    ∃ σ : Trace, Tight μ none z t₀ s t σ ∧ σ s = q s ∧ σ t = p t := by
  obtain ⟨a,_,_,h₁⟩ := h.attains he hD hl ht hπ hi
    (ha.trans hδ) (hx.trans hδ)
  obtain ⟨b,_,_,h₂⟩ := h.attains he hD hl ht hτ' hj
    (hb.trans hδ) (hy.trans hδ)
  have h₃ := hr (vertex p s) (vertex q t) (Walk.layer_vertex ..) (Walk.layer_vertex ..)
    (ha.trans hδ) (hy.trans hδ)
  have h₄ := hr (vertex q s) (vertex p t) (Walk.layer_vertex ..) (Walk.layer_vertex ..)
    (hb.trans hδ) (hx.trans hδ)
  have heq := hf _ _ _ _ (Walk.layer_vertex ..) (Walk.layer_vertex ..)
    (Walk.layer_vertex ..) (Walk.layer_vertex ..) ha hb hx hy a.le h₃ h₄ b.le
  obtain ⟨τ,hτ,hτs,hτt,hτa⟩ := h.connect he hD μ (Walk.layer_vertex ..)
    (Walk.layer_vertex ..) (ha.trans hδ) (hy.trans hδ) h₃
  obtain ⟨σ,hσ,hσs,hσt,hσa⟩ := h.connect he hD μ (Walk.layer_vertex ..)
    (Walk.layer_vertex ..) (hb.trans hδ) (hx.trans hδ) h₄
  have ht₁ := BoundaryData.arrival_le μ z hl ht hτ
  have ht₂ := BoundaryData.arrival_le μ z hl ht hσ
  have hh : Tight μ none z t₀ s t σ := by
    rw [tight_iff hl ht hσ]
    simp only [hτs,hτt,hτa,hσs,hσt,hσa,Walk.fst_vertex,profile] at ht₁ ht₂ ⊢
    linarith only [ht₁,ht₂,heq,h₁,h₂]
  exact ⟨σ,hh,hσs,hσt⟩

theorem Inside.origin_le {i j : ℤ} {δ : ℝ}
    (h : Inside X s t C ξ) (he : Agrees X s t D ξ z.2)
    (hD : C ≤ D) (hl : t₀ ≤ s) (ht : s ≤ t) (hu : t ≤ 0)
    (hf : Flat X s t δ ξ) (hr : Reach X s t) (hδ : 3*δ ≤ 1)
    (hi : Within X s t D (chosen t₀ i z)) (hj : Within X s t D (chosen t₀ j z))
    (ha : |X (vertex (chosen t₀ i z) s)| ≤ 3*δ)
    (hb : |X (vertex (chosen t₀ j z) s)| ≤ 3*δ)
    (hx : |X (vertex (chosen t₀ i z) t)| ≤ 3*δ)
    (hy : |X (vertex (chosen t₀ j z) t)| ≤ 3*δ) :
    chosen t₀ i z s ≤ chosen t₀ j z s := by
  let m : Measure ℝ := 0
  obtain ⟨σ,hh,hσs,hσt⟩ := h.exchange he hD hl ht (chosen_tight m z i hl hu)
    (chosen_tight m z j hl hu) hf hr hδ hi hj ha hb hx hy
  have hle := chosen_le (i := i) hh hl ht hu (le_of_eq hσt.symm)
  exact hle.trans_eq hσs

end LPP.InnerBox

