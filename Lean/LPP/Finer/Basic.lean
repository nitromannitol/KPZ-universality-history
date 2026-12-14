module

public import LPP.InnerBox.Upper
public import LPP.InnerBox.Meeting
public import LPP.BoundaryData.MeasurableBounds
import Mathlib.Tactic.Linarith

/-! # Following the selected paths after refilling a descendant, p. 123 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Finer
open BlockDensity BoundaryData ReportGrid InnerBox ReportMarks
open Walk (Trace vertex Valid energy Regular)

/-- Tests of the original array used to control the chosen path to one terminal. -/
structure Source (μ : Measure ℝ) (z : Data) (t₀ : ℤ) (k : ℕ) (f : Frame) (B : ℝ) : Prop where
  inner : f.Completion μ none z.2
  regular : Regular μ none z.2 f.X f.d f.b f.A f.b₀ f.γ f.C₁ 2 f.m
    (f.g.bottom f.c) (f.g.top f.c)
  bounds : ∀ i : ℤ, i = 0 ∨ i = k → ∃ P₀ ZY : ℝ,
    Bounds μ none z t₀ f.g f.c f.d f.b f.A P₀ ZY B (site i 0)

/-- The modification is confined to the small rectangle. -/
def Refill (f : Frame) (z y : Data) : Prop := EqOn z.2 y.2 f.smallᶜ

/-- Radius obtained by comparing the lower bound on the continuation with
the maximal displacement cost. -/
def radius (f : Frame) (B : ℝ) :=
  f.R+1+(f.C₀+3*f.C₁+2*B+f.γ*(f.R+1))/f.b₀

variable {μ : Measure ℝ} {z y : Data} {f : Frame} {s t u : ℤ} {π : Trace}

theorem Refill.filling (h : Refill f z y) : f.Filling z.2 y.2 :=
  fun _ _ _ hx => h hx

theorem Refill.score (h : Refill f z y)
    (he : ∀ i ∈ Ioc s t, vertex π i ∉ f.small) :
    f.score μ none z.2 s t π = f.score μ none y.2 s t π := by
  unfold Frame.score energy
  congr 3
  apply Finset.sum_congr rfl
  intro i hi
  exact h (he i (Finset.mem_Ioc.mp hi))

theorem Refill.late (h : Refill f z y) (hg : f.Good) (hs : f.hi ≤ s) :
    f.score μ none z.2 s t π = f.score μ none y.2 s t π :=
  h.score fun i hi hm => by
    have ht := hm.1.2
    rw [Walk.layer_vertex] at ht
    have := hi.1
    have := hg.margin
    omega

private theorem last {S : Set Site} (hs : s ≤ t) (hp : vertex π s ∈ S) :
    ∃ u ∈ Icc s t, vertex π u ∈ S ∧ ∀ i ∈ Ioc u t, vertex π i ∉ S := by
  classical
  let L := (Finset.Icc s t).filter fun i => vertex π i ∈ S
  have hn : L.Nonempty := ⟨s,Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨le_rfl,hs⟩,hp⟩⟩
  obtain ⟨hl,he⟩ := Finset.mem_filter.mp (L.max'_mem hn)
  obtain ⟨ha,hb⟩ := Finset.mem_Icc.mp hl
  refine ⟨L.max' hn,⟨ha,hb⟩,he,?_⟩
  exact fun i hi h => hi.1.not_ge (L.le_max' i (Finset.mem_filter.mpr
    ⟨Finset.mem_Icc.mpr ⟨ha.trans hi.1.le,hi.2⟩,h⟩))

theorem last_exit (hg : f.Good) (hv : Valid none s 0 π)
    (ht : f.g.top f.c ≤ 0) (hp : vertex π s ∈ f.small) :
    ∃ i ∈ Icc s 0, f.exit (vertex π i) ∧ ∀ j ∈ Ioc i 0, vertex π j ∉ f.small := by
  have h := hg.small_large hp
  have hl := h.1.2
  rw [Walk.layer_vertex] at hl
  have ht' := (hg.times.2.2.2.1.trans_le hg.times.2.2.2.2).trans_le ht
  obtain ⟨i,hi,hx,hy⟩ := last (hl.trans ht'.le) h
  have hh := hx.1.2
  rw [Walk.layer_vertex] at hh
  have he : f.exit (vertex π i) := by
    refine ⟨hx.1,hx.2.trans (by linarith),or_iff_not_imp_left.mpr ?_⟩
    intro hn
    have hl' := hx.1.1
    rw [Walk.layer_vertex] at hl' hn
    have hv' : f.R < |f.X (vertex π (i+1))| := lt_of_not_ge fun h =>
      hy (i+1) ⟨by omega,by omega⟩ ⟨by rw [Walk.layer_vertex,mem_Icc]; omega,h⟩
    have hh' := hg.step hv (show i+1 ∈ Ioc s 0 from ⟨by have := hi.1; omega,by omega⟩)
    rw [add_sub_cancel_right] at hh'
    have h₁ : f.R ≤ |f.X (vertex π i)|+1 := by
      linarith only [hv',(abs_sub_abs_le_abs_sub ..).trans hh']
    have h₂ := hx.2
    rcases le_total 0 (f.X (vertex π i)) with hz|hz
    · rw [abs_of_nonneg hz] at h₁ h₂
      exact ⟨f.R,abs_of_pos hg.pos,abs_le.mpr (by constructor <;> linarith only [h₁,h₂])⟩
    rw [abs_of_nonpos hz] at h₁ h₂
    exact ⟨-f.R,by rw [abs_neg,abs_of_pos hg.pos],
      abs_le.mpr (by constructor <;> linarith only [h₁,h₂])⟩
  exact ⟨i,hi,he,fun j hj h => hy j hj (hg.small_large h)⟩

theorem last_box (hg : f.Good) (hv : Valid none s 0 π)
    (ht : f.g.top f.c ≤ 0) (hp : f.exit (vertex π s)) :
    ∃ t ∈ Icc s 0, vertex π t ∈ f.g.closedBox f.c ∧
      (t < f.g.top f.c → f.g.D-1 < |f.X (vertex π t)|) := by
  have hm := hg.exit_mem hp
  have hu := hm.2.1
  rw [Walk.layer_vertex] at hu
  obtain ⟨t,hh,hx,hy⟩ := last (hu.trans ht) hm
  refine ⟨t,hh,hx,?_⟩
  intro h
  have hw := hx.1
  rw [Walk.layer_vertex] at hw
  have h' : f.g.D < |f.X (vertex π (t+1))| := lt_of_not_ge fun h' =>
    hy (t+1) ⟨by omega,by omega⟩ ⟨by rw [Walk.layer_vertex]; omega,by rw [Walk.layer_vertex]; omega,h'⟩
  have h₁ := hg.step hv (show t+1 ∈ Ioc s 0 from ⟨by have := hh.1; omega,by omega⟩)
  rw [add_sub_cancel_right] at h₁
  linarith only [h',(abs_sub_abs_le_abs_sub ..).trans h₁]

end LPP.Finer

