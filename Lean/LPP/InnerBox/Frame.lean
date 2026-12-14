module

public import LPP.InnerBox.Transfer
public import LPP.BoundaryData.Energy
public import LPP.ReportGrid.Nested
public import LPP.ReportGrid.Boundary
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Two nested rectangles in a reporting box, p. 121 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.InnerBox
open BlockDensity BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

/-- The time mesh a is Δ*T/4, in lattice units. -/
structure Frame where
  g : Grid
  c : Cell
  a : ℤ
  R : ℝ
  d : ℝ
  b : ℝ
  A : ℝ
  b₀ : ℝ
  γ : ℝ
  C₀ : ℝ
  C₁ : ℝ
  m : ℝ

namespace Frame

variable (f : Frame)

def X : Site → ℝ := f.g.X f.c
def l : ℤ := f.g.tc f.c - f.g.h/2 - 4*f.a
def r : ℤ := f.g.tc f.c + f.g.h/2 + 4*f.a
def lo : ℤ := f.l + 2*f.a
def hi : ℤ := f.r - 2*f.a

def small : Set Site :=
  {z | layer z ∈ Icc (f.lo+f.a) (f.hi-f.a) ∧ |f.X z| ≤ (f.g.Λ:ℝ)+1}

def large : Set Site := {z | layer z ∈ Icc f.lo f.hi ∧ |f.X z| ≤ f.R}

def lateral (z : Site) : Prop := ∃ u : ℝ, |u| = f.R ∧ |f.X z-u| ≤ 1

def entry (z : Site) : Prop :=
  layer z ∈ Icc f.lo f.hi ∧ |f.X z| ≤ f.R+1 ∧ (layer z = f.lo ∨ f.lateral z)

def exit (z : Site) : Prop :=
  layer z ∈ Icc f.lo f.hi ∧ |f.X z| ≤ f.R+1 ∧ (layer z = f.hi ∨ f.lateral z)

/-- Uniform cost of a subpiece of one of the two exterior barriers. -/
def barrierCost : ℝ := 3*f.C₀ + 2*f.γ*f.R

def C₂ : ℝ := 2*f.C₁ + (f.γ+2*f.b₀)*(f.R+1)

structure Good : Prop where
  grid : f.g.Valid
  width : 2 ≤ (f.g.W:ℝ)
  velocity : |f.g.v| ≤ 1
  margin : 0 < f.a
  short : 16*f.a < f.g.h
  time : 0 < f.m
  gap : f.m ≤ (f.a:ℝ)
  rate : 0 < f.b₀
  tilt : f.γ ∈ Icc (0:ℝ) (f.b₀/100)
  side : 0 ≤ f.C₀
  center : 0 ≤ f.C₁
  radius : 4*((f.g.Λ:ℝ)+3) ≤ f.R
  narrow : 2*f.C₀ ≤ f.b₀*(f.R/4)
  wide : 3*f.R ≤ f.g.D
  localize : 2*f.C₁ + f.γ*(f.R+3) ≤ f.b₀*(f.g.D-(f.R+3))
  improve : f.C₁ + 3*f.γ*f.R - f.b₀*(f.g.D-3*f.R) < -f.barrierCost

structure Completion (μ : Measure ℝ) (o : Option Site) (ξ : ArrayEnv) : Prop where
  main : Regular μ o ξ f.X f.d f.b f.A f.b₀ f.γ f.C₁ (f.R+3) f.m f.l f.r
  side : ∀ u : ℝ, |u| = f.R ∨ |u| = 2*f.R →
    Regular μ o ξ (fun z => f.X z-u) f.d f.b f.A f.b₀ f.γ f.C₀ 3 f.m f.l f.r

/-- The two arrays agree off the small rectangle, in the entire time interval I.
This includes points laterally outside the reporting box. -/
def Filling (ξ ω : ArrayEnv) : Prop :=
  ∀ z, f.l < layer z → layer z ≤ f.r → z ∉ f.small → ξ z = ω z

def score (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) (s t : ℤ) (π : Trace) :=
  energy μ o ω f.d f.b f.A s t π

variable {f} {μ : Measure ℝ} {o : Option Site} {ξ ω : ArrayEnv} {s t : ℤ}
    {π : Trace} {z : Site}

theorem Filling.eq (h : f.Filling ξ ω) (hs : f.l ≤ s) (ht : t ≤ f.r)
    (hp : ∀ u ∈ Ioc s t, vertex π u ∉ f.small) :
    f.score μ o ξ s t π = f.score μ o ω s t π := by
  unfold score energy
  congr 3
  apply Finset.sum_congr rfl
  intro i hi
  have he := Finset.mem_Ioc.mp hi
  have hu := h (vertex π i) (by rw [Walk.layer_vertex]; exact hs.trans_lt he.1)
    (by rw [Walk.layer_vertex]; exact he.2.trans ht) (hp i he)
  cases o <;> simp only [Walk.value,hu]

namespace Good

theorem times (h : f.Good) :
    f.g.bottom f.c < f.l ∧ f.l < f.lo ∧ f.lo < f.hi ∧ f.hi < f.r ∧ f.r ≤ f.g.top f.c := by
  have := h.margin
  have := h.short
  have := h.grid.T_eq
  unfold lo hi l r Grid.bottom Grid.top
  omega

theorem twenty (h : f.Good) : 20 ≤ f.R := by linarith only [h.grid.Λ_two,h.radius]

theorem pos (h : f.Good) : 0 < f.R := by linarith only [h.twenty]

theorem small_large (h : f.Good) : f.small ⊆ f.large := by
  rintro z ⟨⟨ha,hb⟩,hx⟩
  have := h.margin
  exact ⟨⟨by omega,by omega⟩,hx.trans (by linarith only [h.radius,h.twenty])⟩

theorem lateral_small (h : f.Good) (hz : f.lateral z) : z ∉ f.small := by
  obtain ⟨u,hu,he⟩ := hz
  intro h'
  have hx := abs_sub_abs_le_abs_sub u (f.X z)
  rw [hu,abs_sub_comm] at hx
  linarith only [hx,he,h'.2,h.radius,h.twenty]

theorem entry_small (h : f.Good) (hz : f.entry z) : z ∉ f.small := by
  rcases hz.2.2 with hm|hm
  · intro h'
    have := h'.1.1
    have := h.margin
    omega
  exact h.lateral_small hm

theorem exit_small (h : f.Good) (hz : f.exit z) : z ∉ f.small := by
  rcases hz.2.2 with hm|hm
  · intro h'
    have := h'.1.2
    have := h.margin
    omega
  exact h.lateral_small hm

theorem near (h : f.Good) (t : ℤ) (u : ℝ) : ∃ z : Site, layer z = t ∧ |f.X z-u| ≤ 1 := by
  refine ⟨site (RewardTubes.line f.g.v (RewardTubes.origin (f.g.intercept f.c) f.g.W u) t) t,
    layer_site ..,?_⟩
  rw [X,Grid.X_eq]
  refine (RewardTubes.rounded_error f.g.v (f.g.intercept f.c) h.grid.W_pos t u).trans ?_
  rw [div_le_one (by have := h.grid.W_pos; positivity)]
  linarith only [h.width]

theorem step (h : f.Good) (hv : Valid o s t π) {u : ℤ} (hu : u ∈ Ioc s t) :
    |f.X (vertex π u)-f.X (vertex π (u-1))| ≤ 1 :=
  (h.grid.X_step h.velocity f.c (by simp) (hv u hu).step).trans
    ((div_le_one h.grid.W_pos).mpr h.width)

theorem marks (h : f.Good) (hz : z ∈ f.g.cell f.c) :
    z ∈ f.small ∧ ReportMarks.right z ∈ f.small := by
  obtain ⟨ha,hb⟩ := h.grid.cell_bounds hz
  have ht : layer z ∈ Icc (f.lo+f.a) (f.hi-f.a) := by
    rw [Grid.s,abs_le] at ha
    have := h.margin
    rw [mem_Icc,lo,hi,l,r]
    omega
  have hg := h.grid.drift
  have hx : |f.X z| ≤ (f.g.Λ:ℝ)+1/2 := by
    refine hb.trans ?_
    have hh : (1+|f.g.v-f.g.vn| * f.g.T)/f.g.W ≤ 3/2 :=
      (div_le_iff₀ h.grid.W_pos).mpr (by linarith only [hg,h.width])
    linarith only [hh,h.grid.Λ_two]
  refine ⟨⟨ht,hx.trans (by linarith)⟩,?_,?_⟩
  · rwa [ReportMarks.layer_right]
  have he : f.X (ReportMarks.right z) = f.X z+1/f.g.W := by
    simp only [X,Grid.X,Grid.s,ReportMarks.layer_right]
    simp only [ReportMarks.right,site,Int.cast_add,Int.cast_one]
    ring
  rw [he]
  have h₁ : |(1:ℝ)/f.g.W| ≤ 1/2 := by
    rw [abs_of_pos (by have := h.grid.W_pos; positivity : (0:ℝ)<1/f.g.W)]
    exact (div_le_iff₀ h.grid.W_pos).mpr (by linarith only [h.width])
  exact (abs_add_le ..).trans ((add_le_add hx h₁).trans (by linarith))

end Good
end Frame
end LPP.InnerBox

