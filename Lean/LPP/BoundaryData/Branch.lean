module

public import LPP.BoundaryData.Marked
public import LPP.BoundaryData.Contact
import Mathlib.Tactic.Linarith

/-! # Optimal paths with controlled sites at local times −4T, 2T and 4T -/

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

variable {σ : State} {g : Grid} {c : Cell} {r n : ℕ} {B : ℝ} {i : ℤ}

structure Span (g : Grid) (c : Cell) (t₀ : ℤ) (n : ℕ) : Prop where
  first : t₀ ≤ lower g c
  last : upper g c ≤ 0
  duration : 8*g.T ≤ n

structure Optimal (μ : Measure ℝ) (o : Option Site) (z : Data)
    (t₀ : ℤ) (p q : Site) : Prop where
  path : ∃ π, Connects o p q π ∧ Tight μ o z t₀ (layer p) (layer q) π

def high (μ : Measure ℝ) (o : Option Site) (z : Data) (t₀ i : ℤ)
    (g : Grid) (c : Cell) := vertex (future μ o z t₀ i) (upper g c)

@[simp] theorem layer_high : layer (high μ o z t₀ i g c) = upper g c := Walk.layer_vertex ..

/-- A common site a will serve both branches to the terminals i = 0, k. -/
structure Branch (μ : Measure ℝ) (o : Option Site) (z : Data) (t₀ : ℤ)
    (g : Grid) (c : Cell) (L : ℝ) (a : Site) (i : ℤ) : Prop where
  time : layer a = lower g c
  start : |g.X c a| ≤ L
  top : |g.X c (vertex (future μ o z t₀ i) (g.top c))| ≤ L
  high : |g.X c (BoundaryData.high μ o z t₀ i g c)| ≤ L
  prefix_optimal : Optimal μ o z t₀ a (BoundaryData.high μ o z t₀ i g c)
  suffix_optimal : Optimal μ o z t₀ (BoundaryData.high μ o z t₀ i g c) (site i 0)

theorem branch_of_prefix (hd : ReportMarks.Represents t₀ σ z) (hg : g.Valid)
    (hT : g.T = (2:ℤ)^r) (hs : Span g c t₀ n)
    (hp : Nearby g c p) (ha : layer a = lower g c) (hx : |g.X c a| ≤ radius g B)
    (ho : Past o (layer p)) (h₀ : Optimal μ o z t₀ a p)
    (he : future μ o z t₀ i (layer p) = p.1)
    (hpos : Position g.v (B*(g.W:ℝ)) r σ p (site i 0) 1 (layer p) p.1) :
    Branch μ o z t₀ g c (radius g B) a i := by
  have ht : layer p ≤ g.top c ∧ g.top c ≤ upper g c ∧ upper g c-layer p ≤ 8*g.T := by
    have := hg.time
    have h := abs_le.mp hp.1
    unfold Grid.s at h
    unfold Grid.top upper
    omega
  obtain ⟨τ,hτ,hτ'⟩ := h₀.path
  let π := future μ o z t₀ i
  have hπ := future_tight ho (hs.first.trans (ha.ge.trans hτ.time)) μ z i
  have hπ' : Connects o p (site i 0) π := by
    exact ⟨by rw [layer_site]; exact ht.1.trans (ht.2.1.trans hs.last),
      by rw [layer_site]; exact hπ.1,he,by rw [layer_site]; exact future_zero ..⟩
  have hb {u : ℤ} := tight_position (u := u) hd hπ' ho (hs.first.trans (ha.ge.trans hτ.time))
    (by rw [layer_site]; exact hπ) hg hT hp hpos
  have hh : layer a ≤ upper g c := hτ.time.trans (ht.1.trans ht.2.1)
  have hh' : layer p ≤ upper g c := ht.1.trans ht.2.1
  have he' : τ (layer p) = π (layer p) := hτ.last.trans he.symm
  refine ⟨ha,hx,hb (u := g.top c) ⟨ht.1,by rw [layer_site]; exact ht.2.1.trans hs.last⟩
    (by omega),hb (u := upper g c) ⟨hh',by rw [layer_site]; exact hs.last⟩ ht.2.2,?_,?_⟩
  · let ψ := Walk.spliceAt (layer p) τ π
    have hψ := (hτ'.splice hπ he').sub le_rfl hs.last
    constructor
    refine ⟨ψ,⟨by rw [layer_high]; exact hh,by rw [layer_high]; exact hψ.1,
      (Walk.left τ π hτ.time).trans hτ.first,?_⟩,by rw [layer_high]; exact hψ⟩
    rw [layer_high]
    exact Walk.right he' hh'
  have h := hπ.sub hh' le_rfl
  constructor
  refine ⟨π,⟨by rw [layer_site,layer_high]; exact hs.last,by rw [layer_site,layer_high]; exact h.1,
    ?_,hπ'.last⟩,by rw [layer_site,layer_high]; exact h⟩
  rw [layer_high]
  rfl

end LPP.BoundaryData
