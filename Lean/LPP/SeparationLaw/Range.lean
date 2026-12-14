module

public import LPP.SeparationLaw.Regular
public import LPP.SeparationPosition.Basic
import Mathlib.Data.Int.Interval

/-! # Deterministic ranges for the polynomial union bounds in Lemma 9.1 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary
open Layer SeparationPosition

/-- Candidate pairs of station and layer, not Cartesian lattice coordinates. -/
def box (H : ℕ) : Finset (ℤ × ℤ) :=
  let J := Finset.Icc (-3*(H:ℤ)) (3*H)
  J ×ˢ J

theorem box_card (H : ℕ) : (box H).card = (6*H+1)^2 := by
  simp only [box,Finset.card_product,Int.card_Icc,sq]
  congr 1 <;> omega

/-- The length is between n/4 and H and both stations and layers lie
in a deterministic box. -/
structure SegmentRange (n H : ℕ) (a b : Site) : Prop where
  lo : (n:ℤ) ≤ 4*(layer b-layer a)
  hi : layer b-layer a ≤ (H:ℤ)
  start : (a.1,layer a) ∈ box H
  last : (b.1,layer b) ∈ box H

variable {n H k : ℕ} {a b : Site} {σ : State} {o : Source}

theorem in_box {a : Site} {H : ℕ} :
    (a.1,layer a) ∈ box H ↔
      -3*(H:ℤ) ≤ a.1 ∧ a.1 ≤ 3*H ∧ -3*(H:ℤ) ≤ layer a ∧ layer a ≤ 3*H := by
  simp [box,and_assoc]

theorem SegmentRange.visited (h : SegmentRange n H a b) {π : Path a b}
    {z : Site} (hz : π.Visits z) : (z.1,layer z) ∈ box H := by
  obtain ⟨α,β,_⟩ := hz
  obtain ⟨h₁,_,h₂,_⟩ := in_box.mp h.start
  obtain ⟨_,h₃,_,h₄⟩ := in_box.mp h.last
  exact in_box.mpr ⟨h₁.trans α.le.1,β.le.1.trans h₃,
    h₂.trans (layer_mono α.le),(layer_mono β.le).trans h₄⟩

theorem covers_first (π : Path a b) {l : ℕ} (hl : (l:ℤ) ≤ layer b-layer a) :
    station π (layer a) = a.1 ∧ Covers π 1 (layer a) 0 l := by
  refine ⟨station_first _ le_rfl,?_⟩
  intro r hr
  obtain ⟨_,hr⟩ := hr
  rw [mem_Icc,one_mul]
  omega

theorem covers_last (π : Path a b) {l : ℕ} (hl : (l:ℤ) ≤ layer b-layer a) :
    station π (layer b) = b.1 ∧ Covers π (-1) (layer b) 0 l := by
  refine ⟨station_last _ le_rfl,?_⟩
  intro r hr
  obtain ⟨_,hr⟩ := hr
  rw [mem_Icc,neg_one_mul]
  omega

theorem range_before (hn : n ≤ H)
    (hb : -(H:ℤ)-1 ≤ b.1 ∧ b.1 ≤ (H:ℤ)+1)
    (ht : -(H:ℤ)-1 ≤ layer b ∧ layer b ≤ (H:ℤ)+1) (hH : 1 ≤ H) :
    SegmentRange n H (before σ b n) b := by
  have he : before σ b n ≤ b := back_le_site ..
  have h₀ := he.1
  have h₁ := he.2
  have h₂ : (before σ b n).1 + (before σ b n).2 = layer b - n :=
    layer_before σ b n
  have h₃ : b.1+b.2 = layer b := rfl
  constructor
  · rw [layer_before]; omega
  · rw [layer_before]; omega
  · rw [in_box,layer_before]; omega
  · rw [in_box]; omega

theorem range_forward {x : ℤ} (hn : n ≤ k) (hn' : 2 ≤ n)
    (hk : k ≤ o.1+1) (ho : o.1 ≤ H) (hx : x = 0 ∨ x = k)
    (ha : -(o.1:ℤ) ≤ a.1 ∧ a.1 ≤ 1) (ht : layer a = -(o.1:ℤ)) :
    SegmentRange n H a (site x 0) := by
  constructor
  · rw [ht,layer_site]; omega
  · rw [ht,layer_site]; omega
  · rw [in_box,ht]; omega
  · rw [in_box,layer_site,show (site x 0).1 = x from rfl]; omega

theorem meeting.ranges (h : meeting k o σ) (hn : n ≤ k) (hn' : 2 ≤ n) (ho : o.1 ≤ H) :
    SegmentRange n H (point o) (site 0 0) ∧ SegmentRange n H (point o) (site k 0) ∧
      SegmentRange n H (before σ (point o) n) (point o) := by
  obtain ⟨hl,hr⟩ := h.range
  have hk := h.age
  have hp : (point o).1 = o.2 := rfl
  exact ⟨range_forward hn hn' (by omega : k ≤ o.1+1) ho (.inl rfl) (by omega) (layer_point o),
    range_forward hn hn' (by omega : k ≤ o.1+1) ho (.inr rfl) (by omega) (layer_point o),
    range_before (by omega) (by omega) (by rw [layer_point]; omega) (by omega)⟩

theorem success.ranges {μ : Measure ℝ} (h : success μ k o σ)
    (hn : n ≤ k) (hn' : 2 ≤ n) (hH : n ≤ H) (ho : o.1 ≤ H) :
    SegmentRange n H (point o) (site 0 0) ∧ SegmentRange n H (child o) (site k 0) ∧
      SegmentRange n H (before σ (parent o σ) n) (parent o σ) := by
  obtain ⟨hl,hr⟩ := h.range.1
  have hp : (point o).1 = o.2 := rfl
  have hc : (child o).1 = o.2+1 := rfl
  have hh : (parent o σ).1 = parentStation o σ := rfl
  have hs := parent_cases o σ
  exact ⟨range_forward hn hn' h.age ho (.inl rfl) (by omega) (layer_point o),
    range_forward hn hn' h.age ho (.inr rfl) (by omega) (layer_child o),
    range_before hH (by omega) (by rw [layer_parent]; omega) (by omega)⟩

end LPP.SeparationLaw
