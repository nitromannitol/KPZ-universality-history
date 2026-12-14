module

public import LPP.TerminalRoute.Boundary
public import LPP.PrefixTests.Rewards
public import LPP.LastRectangle.Estimate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Uniform conditions on the prefix and on the suffix route -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical Topology

namespace LPP.PlanChoice
open Layer Priced BlockDensity Shape LowerTail Contact Directional RewardTubes Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ p α B γ z σ b₀ C B₀ Dmax L ε : ℝ} {T : ℤ} {hT : 0 < T}

variable {f : InnerBox.Frame} {q : CommonPrefix.Plan} {m δ : ℝ}

/-- All the field-dependent data for placing the nominal plan in one cell. -/
structure Fits (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {T : ℤ}
    (hT : 0 < T) (f : InnerBox.Frame) (γ b₀ C Dmax L : ℝ) : Prop where
  good : f.Good
  time : f.g.T = T
  speed : f.g.v = Walk.velocity μ p
  width : f.g.W = LowerTail.width μ p hT
  cost : f.A = costScale μ p hT
  slope : f.d = Shape.slope μ p
  price : f.b = Shape.price μ p
  gamma : γ ≤ f.γ
  rate : b₀ ≤ f.b₀
  high : f.b₀ ≤ 1
  above : f.C₂ ≤ C
  below : 2*(f.C₀+f.C₁) ≤ C
  room : L+3 ≤ f.g.D
  large : f.g.D ≤ Dmax

theorem Fits.move (h : Fits μ p hT f γ b₀ C Dmax L) (c : ReportGrid.Cell) :
    Fits μ p hT {f with c := c} γ b₀ C Dmax L :=
  ⟨⟨h.good.grid,h.good.width,h.good.velocity,h.good.margin,h.good.short,
    h.good.time,h.good.gap,h.good.rate,h.good.tilt,h.good.side,h.good.center,
    h.good.radius,h.good.narrow,h.good.wide,h.good.localize,h.good.improve⟩,
    h.time,h.speed,h.width,h.cost,h.slope,h.price,h.gamma,h.rate,h.high,
    h.above,h.below,h.room,h.large⟩

def make (f : InnerBox.Frame) (τ sr : ℤ) (a β z C B₀ Dmax F₀ Y : ℝ) : CommonPrefix.Plan :=
  ⟨f,τ,sr,a,β,z,C,B₀,Dmax,F₀,Y⟩

def budget (C B₀ Dmax : ℝ) := 100*(1+C+B₀+Dmax)

theorem budget_gt (hC : 2 ≤ C) (hB₀ : 0 ≤ B₀) (hD : 0 ≤ Dmax) : 2 < budget C B₀ Dmax := by
  unfold budget
  linarith

/-- The same reward duration, core, floor, ceiling and tube radius are
used in the first three intervals and in the two terminal routes. -/
structure Suffix (μ : Measure ℝ) [IsProbabilityMeasure μ] (q : CommonPrefix.Plan)
    (L ε δ : ℝ) (r : Targets.Frame) : Prop where
  size : TerminalRoute.Sized q r
  center : r.p.z₂ = L
  duration : r.p.τ = q.τ
  radius : r.p.α = q.α
  core : r.β = q.β
  floor : r.F₀ = q.F₀
  ceiling : r.Y = q.Y
  exterior : ∃ V : Set ArrayEnv, Reads (layers q.s₁ (TerminalRoute.top q) \ q.f.g.box q.f.c) V ∧
    (iid μ).real Vᶜ ≤ ε ∧ ∀ ω ∈ V, TerminalRoute.Tested μ r δ (TerminalRoute.fresh q) ω

structure Chosen (μ : Measure ℝ) [IsProbabilityMeasure μ] (q : CommonPrefix.Plan)
    (σ L ε m δ : ℝ) : Prop where
  size : q.Sized
  small : 2*q.α < min σ (q.z₀/8)
  rewards : PrefixTests.Rewards μ q ε m
  first : (iid μ).real (LastRectangle.firstAdd q)ᶜ ≤ ε
  last : (iid μ).real (LastRectangle.last μ q)ᶜ ≤ ε
  suffix : ∃ r, Suffix μ q L ε δ r

theorem duration_bounds (h : q.Sized) :
    q.f.g.T ≤ TerminalRoute.top q - q.s₁ ∧
    TerminalRoute.top q - q.s₁ ≤ 2*q.f.g.T := by
  have := h.good.grid.T_eq
  have := h.good.grid.h_even
  have := h.reward
  have := h.short
  have := h.rectangle
  have := h.last
  have := h.good.margin
  have := h.good.short
  unfold TerminalRoute.top CommonPrefix.Plan.s₁ ReportGrid.Grid.top InnerBox.Frame.r
  omega

end LPP.PlanChoice
