module

public import LPP.StrictCut.Feasible
public import LPP.StrictCut.Probability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Strict comparisons for every height bin at every retained cell -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.StrictCut
open Profile Stationary SeparationLaw

open Layer SeparationPosition ReportGrid

/-- Both cross continuations are possible, and every bin containing the
terminal difference has the comparison slack of (9.9). -/
structure Strict (μ : Measure ℝ) (k s : ℕ) (o : Option Source) (ℓ : ℝ)
    (σ : State) : Prop where
  after : After s o
  distinct : pick μ s o 0 σ < pick μ s o k σ
  feasible : Feasible s k (pick μ s o 0 σ) (pick μ s o k σ)
  left : difference μ k o σ + ℓ < Δ s k (pick μ s o 0 σ) σ
  right : Δ s k (pick μ s o k σ) σ + ℓ < difference μ k o σ

variable {μ : Measure ℝ} {n H s k : ℕ} {σ : State} {o : Source}
    {v γ L ε ℓ : ℝ} {g : Grid} {c : Cell}

theorem Strict.bin {a : Option Source} (h : Strict μ k s a ℓ σ) {z : ℝ}
    (hz : difference μ k a σ ∈ Ico z (z+ℓ)) :
    Slack s k (pick μ s a 0 σ) (pick μ s a k σ) z ℓ σ :=
  strict_bin hz ⟨h.left,h.right⟩

/-- Estimates required before inspecting any cells or options. -/
structure Ready (μ : Measure ℝ) (k n H : ℕ) (v γ L ℓ : ℝ) (σ : State) : Prop where
  rule : ∀ x, Update x σ
  coarse : Coarse v γ L n H σ
  segments : SegmentBounds μ k H (L*(1+Real.log n)) σ
  separate : Separated μ k H ℓ σ

/-- The time length of each box is small compared with the separation age. -/
structure Margins (n : ℕ) (v γ ε : ℝ) (g : Grid) : Prop where
  positive : 0 < ε
  velocity : v ∈ Icc (2*ε) (1-2*ε)
  coarse : (n:ℝ)^(-γ) ≤ ε
  short : 3*(g.T:ℝ)+1 ≤ ε*(n:ℝ)/2

theorem Margins.time (hm : Margins n v γ ε g) (hg : g.Valid) (ho : point o ∈ g.cell c)
    (hlo : n ≤ o.1+1) :
    g.top c ≤ 0 ∧ cut g c < o.1 ∧ (o.1:ℝ) - cut g c + 1 ≤ ε*(n:ℝ)/2 := by
  have h := abs_le.mp (hg.s_le_T ho)
  rw [Grid.s,layer_point] at h
  have hx : g.top c + (o.1:ℤ) ≤ 3*g.T := by unfold Grid.top; omega
  have hε : ε ≤ 1 := by linarith only [hm.velocity.1,hm.velocity.2]
  have hu : (3:ℝ)*g.T+1 ≤ n :=
    hm.short.trans (by nlinarith only [Nat.cast_nonneg (α := ℝ) n,hε])
  have hu' : (3:ℤ)*g.T+1 ≤ n := by exact_mod_cast hu
  have ht : g.top c ≤ 0 := by omega
  have hb := cut_bounds hg ho ht
  refine ⟨ht,hb.1,le_trans (add_le_add_left ?_ _) hm.short⟩
  exact_mod_cast hb.2

theorem Ready.meeting (h : Ready μ k n H v γ L ℓ σ)
    (hn : 2 ≤ n) (hk : n ≤ k) (hL : 0 < L)
    (hg : g.Valid) (hm : Margins n v γ ε g) (hc : point o ∈ g.cell c)
    (ho : o.1 ≤ H) (h₀ : meeting k o σ) :
    Strict μ k (cut g c) none ℓ σ := by
  obtain ⟨_,ha,ht⟩ := hm.time hg hc (by have := h₀.age; omega)
  obtain ⟨rf,rg,_⟩ := h₀.ranges hk hn ho
  obtain ⟨af,ag,_⟩ := (h.segments o (by exact_mod_cast ho) n).1 h₀
  have hL' : 0 ≤ L*(1+Real.log n) := mul_nonneg hL.le
    (add_nonneg zero_le_one (Real.log_nonneg (by exact_mod_cast (by omega : 1 ≤ n))))
  have hf : Feasible (cut g c) k (pick μ (cut g c) none 0 σ)
      (pick μ (cut g c) none k σ) := by
    refine feasible_of_bounds hk hn (by have := h₀.age; omega) hm.positive hm.velocity
      hm.coarse ht (pick_bounds_meeting h.rule ha h₀) (pick_mem ..) (pick_mem ..)
      ?_ (j := o.2) (by omega) ?_
    · simpa only [Int.cast_zero,point,site] using
        full_displacement h.coarse (layer_point o) rf (af.mono hL')
    simpa only [Int.cast_natCast,point,site] using
      full_displacement h.coarse (layer_point o) rg (ag.mono hL')
  have hd := pick_distinct_meeting (μ := μ) h.rule ha h₀
  obtain ⟨hu,hl⟩ := h.separate.strict h.rule (h₀.age.trans ho) (ha.le.trans ho)
    (show none ∈ options H from Finset.mem_insert_self ..) trivial hd hf
  exact ⟨trivial,hd,hf,hu,hl⟩

theorem Ready.success (h : Ready μ k n H v γ L ℓ σ)
    (hn : 2 ≤ n) (hk : n ≤ k) (hH : k ≤ H)
    (hg : g.Valid) (hm : Margins n v γ ε g) (hc : point o ∈ g.cell c)
    (ho : o.1 ≤ H) (h₀ : success μ k o σ) :
    Strict μ k (cut g c) (some o) ℓ σ := by
  obtain ⟨_,ha,ht⟩ := hm.time hg hc (hk.trans h₀.age)
  obtain ⟨rf,rg,_⟩ := h₀.ranges hk hn (hk.trans hH) ho
  obtain ⟨af,ag,_⟩ := (h.segments o (by exact_mod_cast ho) n).2 h₀
  have hf : Feasible (cut g c) k (pick μ (cut g c) (some o) 0 σ)
      (pick μ (cut g c) (some o) k σ) := by
    refine feasible_of_bounds hk hn h₀.age hm.positive hm.velocity
      hm.coarse ht (pick_bounds_success ha h₀) (pick_mem ..) (pick_mem ..)
      ?_ (j := o.2+1) le_rfl ?_
    · simpa only [Int.cast_zero,point,site] using
        full_displacement h.coarse (layer_point o) rf af
    simpa only [Int.cast_natCast,child,site] using
      full_displacement h.coarse (layer_child o) rg ag
  have hd := pick_distinct_success ha h₀
  have he : some o ∈ options H :=
    Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (mem_candidates μ k h₀ ho))
  obtain ⟨hu,hl⟩ := h.separate.strict h.rule hH (ha.le.trans ho) he ha hd hf
  exact ⟨ha,hd,hf,hu,hl⟩

end LPP.StrictCut
