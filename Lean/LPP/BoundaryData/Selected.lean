module

public import LPP.BoundaryData.Branch
import Mathlib.Tactic.Linarith

/-! # Both branches of the selected realization, ordinary and marked -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open Deviation
open Walk (Trace Valid vertex energy)
open ReportMarks (Data rows row markedRow)

variable {μ : Measure ℝ} {o : Option Site} {a p q : Site} {z : Data}
    {t₀ s t u : ℤ} {π τ : Trace}

variable {σ : State} {g : Grid} {c : Cell} {r n k : ℕ} {B : ℝ} {O : Source}

theorem lower_time (hg : g.Valid) (h : Nearby g c a) : lower g c ≤ layer a := by
  have h₁ := abs_le.mp h.1
  have h₂ := hg.time
  unfold Grid.s at h₁
  unfold lower
  omega

theorem cell_time (hg : g.Valid) (hs : Span g c t₀ n) (ha : a ∈ g.cell c) :
    t₀ < layer a ∧ layer a < g.top c ∧ g.top c < 0 := by
  have h₁ := hg.cell_before_top ha
  have h₂ := hg.cell_after_bottom ha
  have h₃ := hg.time
  have h₄ := hs.first
  have h₅ := hs.last
  unfold lower at h₄
  unfold upper at h₅
  unfold Grid.top Grid.bottom at *
  omega

structure Pair (μ : Measure ℝ) (o : Option Site) (z : Data) (t₀ : ℤ)
    (g : Grid) (c : Cell) (L : ℝ) (a : Site) (k : ℕ) : Prop where
  first : Branch μ o z t₀ g c L a 0
  last : Branch μ o z t₀ g c L a k

theorem ordinary_pair (hd : ReportMarks.Represents t₀ σ z) (hs : ∀ x, Update x σ)
    (hg : g.Valid) (hv : |g.v| ≤ 1) (hT : g.T = (2:ℤ)^r)
    (ht : Span g c t₀ n) (hc : point O ∈ g.cell c) (hm : meeting k O σ)
    (hf : Position g.v (B*(g.W:ℝ)) r σ (point O) (site 0 0) 1 (layer (point O)) (point O).1)
    (hj : Position g.v (B*(g.W:ℝ)) r σ (point O) (site k 0) 1 (layer (point O)) (point O).1)
    (hu : Position g.v (B*(g.W:ℝ)) r σ (before σ (point O) n) (point O)
      (-1) (layer (point O)) (point O).1) :
    Pair μ none z t₀ g c (radius g B) (back σ (point O) (lower g c)) k := by
  have h₀ := (cell_time hg ht hc).1
  have he := (hd.meeting_iff hs k O (by rw [layer_point] at h₀; exact h₀.le)).mpr hm
  have hp := (nearby_three hg hv hc σ).1
  have hl := lower_time hg hp
  have hx := back_position hs hg hT hp ht.duration hu
  obtain ⟨π,hπ,hπ'⟩ := back_optimal (μ := μ) hd hs ht.first hl
    (show Begins none (layer (point O)) by simp [Begins])
  have ha := layer_back σ hl
  have ho : Optimal μ none z t₀ (back σ (point O) (lower g c)) (point O) :=
    ⟨⟨π,hπ,by rwa [ha]⟩⟩
  have hw : Past none (layer (point O)) := by simp [Past]
  exact ⟨branch_of_prefix hd hg hT ht hp ha hx hw ho he.2.2.1 hf,
    branch_of_prefix hd hg hT ht hp ha hx hw ho he.2.2.2.1 hj⟩

theorem marked_pair (hd : ReportMarks.Represents t₀ σ z) (hs : ∀ x, Update x σ)
    (hg : g.Valid) (hv : |g.v| ≤ 1) (hT : g.T = (2:ℤ)^r)
    (ht : Span g c t₀ n) (hc : point O ∈ g.cell c) (hm : success μ k O σ)
    (hf : Position g.v (B*(g.W:ℝ)) r σ (point O) (site 0 0) 1 (layer (point O)) (point O).1)
    (hj : Position g.v (B*(g.W:ℝ)) r σ (child O) (site k 0) 1 (layer (child O)) (child O).1)
    (hu : Position g.v (B*(g.W:ℝ)) r σ (before σ (parent O σ) n) (parent O σ)
      (-1) (layer (parent O σ)) (parent O σ).1) :
    Pair μ (some (point O)) z t₀ g c (radius g B) (back σ (parent O σ) (lower g c)) k := by
  have h₀ := (cell_time hg ht hc).1
  have he := (hd.success_iff hs μ k (o := O) (by rwa [layer_point] at h₀)).mpr hm
  obtain ⟨hp,hq,hu'⟩ := nearby_three hg hv hc σ
  have hl := lower_time hg hu'
  have hx := back_position hs hg hT hu' ht.duration hu
  have ha := layer_back σ hl
  have ho (a : Site) (h : a = point O ∨ a = child O) :
      Optimal μ (some (point O)) z t₀ (back σ (parent O σ) (lower g c)) a := by
    obtain ⟨π,hπ,hπ'⟩ := to_child (μ := μ) hd hs ht.first hl h
    exact ⟨⟨π,hπ,by rwa [ha]⟩⟩
  have hw : Past (some (point O)) (layer (point O)) := by simp [Past]
  have hm' : layer (child O) = layer (point O) := by simp
  constructor
  · refine branch_of_prefix hd hg hT ht hp ha hx hw (ho _ (.inl rfl)) ?_ hf
    rw [future_mark le_rfl,StrictCut.markedPick,sub_self,Int.toNat_zero,Qs_zero]
    exact he.1
  refine branch_of_prefix hd hg hT ht hq ha hx (by rw [hm']; exact hw) (ho _ (.inr rfl)) ?_ hj
  rw [hm',future_mark le_rfl,StrictCut.markedPick,sub_self,Int.toNat_zero,Qs_zero]
  exact he.2

end LPP.BoundaryData
