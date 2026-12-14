module

public import LPP.Finer.Compare
public import LPP.Finer.Local
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A deterministic list and the occupied pair of tubes -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Finer
open BlockDensity BoundaryData ReportGrid InnerBox
open ReportMarks (Data)
open Walk (Trace vertex)
open Layer LocalKernel

/-- Parameters of Corollary 7.9, with starting layer s and shifted intercept. -/
structure Plan where
  s : ℤ
  H : ℤ
  v : ℝ
  c : ℝ
  w : ℝ
  D : ℝ
  m : ℕ
  r : ℝ
  G : Finset ℝ

namespace Plan

variable (P : Plan)

def X := x P.v P.c P.w
def cut (j : ℕ) := P.s + Tubes.time P.H P.m j
def line (u : ℝ) := RewardTubes.origin P.c P.w u

def Captured (ω : ArrayEnv) :=
  Tubes.Captured P.H P.v (P.v*P.s+P.c) P.w P.D P.m P.r P.G (translate (0,P.s) ω)

def Uses (j : ℕ) (u : ℝ) (π : Trace) : Prop :=
  ∀ i ∈ Icc (P.cut j) (P.cut (j+1)), |P.X (vertex π i)-u| ≤ P.r/2

def Occupied (t₀ : ℤ) (k : ℕ) (y : Data) : Prop :=
  ∃ j : Fin P.m, ∃ u ∈ P.G, ∃ v ∈ P.G, 2*P.r < |u-v| ∧
    P.Uses j.val u (chosen t₀ 0 y) ∧ P.Uses j.val v (chosen t₀ k y)

structure Ready : Prop where
  width : 0 < P.w
  mesh : 0 < P.m
  size : 2*(P.m:ℤ) ≤ P.H
  radius : P.r ∈ Ioc (0:ℝ) (1/8)
  grid : ∀ u ∈ P.G, |u|+P.r ≤ P.D+2

structure Fits (f : Frame) (B : ℝ) : Prop extends P.Ready where
  speed : P.v = f.g.v
  axis : P.c = f.g.intercept f.c
  start : f.hi ≤ P.s
  stop : P.s+P.H ≤ f.g.top f.c
  inner : Finer.radius f B * f.g.W ≤ P.D*P.w
  outer : (P.D+2)*P.w ≤ f.g.D*f.g.W

variable {P} {s t₀ i : ℤ} {π : Trace} {μ : Measure ℝ} {z y : Data} {f : Frame}
    {B : ℝ} {k : ℕ} {a : Site}

theorem Ready.height (h : P.Ready) : 0 < P.H := by
  have := h.mesh
  have := h.size
  omega

theorem Fits.position (h : P.Fits f B) (hg : f.Good) (a : Site) :
    P.X a*P.w = f.X a*f.g.W := by
  rw [X,h.speed,h.axis,Frame.X,Grid.X_eq,x,x,div_mul_cancel₀ _ h.width.ne',
    div_mul_cancel₀ _ hg.grid.W_pos.ne']

theorem Fits.inside (h : P.Fits f B) (hg : f.Good) (ha : |f.X a| ≤ radius f B) :
    |P.X a| ≤ P.D := by
  apply le_of_mul_le_mul_right _ h.width
  rw [← abs_of_pos h.width,← abs_mul,h.position hg,abs_mul,abs_of_pos hg.grid.W_pos,
    abs_of_pos h.width]
  exact (mul_le_mul_of_nonneg_right ha hg.grid.W_pos.le).trans h.inner

theorem local_X (P : Plan) (π : Trace) (i : ℤ) :
    x P.v (P.v*P.s+P.c) P.w (vertex (localTrace P.s π) i) = P.X (vertex π (P.s+i)) := by
  simp only [X,x,Walk.layer_vertex,Walk.fst_vertex,localTrace,Int.cast_add]
  ring

theorem local_pos {a b : Site} {γ : Path a b} (P : Plan)
    (h : EqOn (station γ) (localTrace P.s π) (Icc 0 P.H)) {i : ℤ}
    (hi : i ∈ Icc 0 P.H) :
    Alternation.pos P.v (P.v*P.s+P.c) P.w γ i = P.X (vertex π (P.s+i)) := by
  rw [Alternation.pos,h hi,← local_X]
  rfl

theorem shifted_visit {j l : ℤ} {γ : Path (site j 0) (site l P.H)}
    (h : EqOn (station γ) (localTrace P.s π) (Icc 0 P.H)) (ha : γ.Visits a) :
    layer a ∈ Icc 0 P.H ∧ (π (P.s+layer a) = a.1) := by
  have hh : layer a ∈ Icc 0 P.H := by
    simpa only [mem_Icc,layer_site] using Alternation.visit_layer ha
  exact ⟨hh,(h hh).symm.trans (station_eq_of_visits ha)⟩

theorem Fits.geodesic (h : P.Fits f B) (hg : f.Good)
    (hs : Source μ z t₀ k f B) (he : Refill f z y) (ht : f.g.top f.c ≤ 0)
    (hi : i = 0 ∨ i = k) (hp : vertex π s ∈ f.small) (hπ : Tight μ none y t₀ s 0 π)
    (hstop : π 0 = i) (ht₀ : t₀ ≤ s) (hA : 0 < f.A) (hD : radius f B ≤ f.g.D-1) :
    ∃ γ : Path (site (π P.s) 0) (site (π (P.s+P.H)) P.H),
      EqOn (station γ) (localTrace P.s π) (Icc 0 P.H) ∧
      Stays (tube P.v (P.v*P.s+P.c) P.w P.D) γ ∧
      γ.IsGeodesic (translate (0,P.s) z.2) := by
  have h₁ := hs.above hg he ht hi hp hπ hstop ht₀ hA hD
  have ht' := (hg.small_large hp).1.2
  rw [Walk.layer_vertex] at ht'
  have h₂ := ht'.trans h.start
  obtain ⟨γ,hγ,hgeo⟩ := local_geodesic (hπ.sub h₂ (h.stop.trans ht)) h.height
    (ht₀.trans h₂) he h.start hg
  refine ⟨γ,hγ,?_,hgeo⟩
  intro b hb
  obtain ⟨hu,_⟩ := shifted_visit hγ hb
  change |x P.v (P.v*P.s+P.c) P.w b| ≤ P.D
  rw [← Alternation.pos_visit _ _ _ hb,local_pos P hγ hu]
  have := h.start
  have := h.stop
  rw [mem_Icc] at hu
  exact h.inside hg (h₁ _ ⟨by omega,by omega⟩)


theorem Fits.occupied (h : P.Fits f B) (hg : f.Good)
    (hs : Source μ z t₀ k f B) (he : Refill f z y) (ht : f.g.top f.c ≤ 0)
    (ha : a ∈ f.small) (hm : ReportMarks.meeting t₀ k a y) (hA : 0 < f.A)
    (hD : radius f B ≤ f.g.D-1) (hc : P.Captured z.2) : P.Occupied t₀ k y := by
  obtain ⟨ht₀,_,h₁,h₂,hd⟩ := hm
  have hv (i : ℤ) (hi : ReportMarks.station t₀ (layer a) i y = a.1) :
      vertex (chosen t₀ i y) (layer a) ∈ f.small := by
    rw [vertex,chosen,hi,site_layer]
    exact ha
  obtain ⟨γ,hγ,hγ',hg₁⟩ := h.geodesic hg hs he ht (Or.inl rfl) (hv 0 h₁)
    (chosen_tight μ y _ ht₀ le_rfl) (chosen_zero ..) ht₀ hA hD
  obtain ⟨τ,hτ,hτ',hg₂⟩ := h.geodesic hg hs he ht (Or.inr rfl) (hv k h₂)
    (chosen_tight μ y _ ht₀ le_rfl) (chosen_zero ..) ht₀ hA hD
  have hs' := h.start
  have ht' := h.stop
  have h₃ := ha.1.2
  have := hg.margin
  have hdis (b : Site) (hb : γ.Visits b) (hb' : τ.Visits b) : False := by
    obtain ⟨⟨hu,hv⟩,he⟩ := shifted_visit hγ hb
    exact hd _ ⟨by omega,by omega⟩ (he.trans (shifted_visit hτ hb').2.symm)
  obtain ⟨j,u,hu,v,hv,huv,hc'⟩ := hc _ _ _ _ γ τ hγ' hτ' hdis hg₁ hg₂
  refine ⟨j,u,hu,v,hv,huv,?_⟩
  have hh (i : ℤ) (hi : i ∈ Icc (P.cut j) (P.cut (j.val+1))) :
      |P.X (vertex (chosen t₀ 0 y) i)-u| ≤ P.r/2 ∧
      |P.X (vertex (chosen t₀ k y) i)-v| ≤ P.r/2 := by
    unfold cut at hi
    obtain ⟨hl,hr⟩ := hi
    have h₄ := (Tubes.time_inside h.height h.mesh j.isLt.le).1
    have h₅ := (Tubes.time_inside (i:=j.val+1) h.height h.mesh j.isLt).2
    have hi' : i-P.s ∈ Icc 0 P.H := ⟨by omega,by omega⟩
    have h₆ := hc' (i-P.s) ⟨by omega,by omega⟩
    rwa [local_pos P hγ hi',local_pos P hτ hi',add_sub_cancel] at h₆
  exact ⟨fun i hi => (hh i hi).1,fun i hi => (hh i hi).2⟩

end Plan
end LPP.Finer

