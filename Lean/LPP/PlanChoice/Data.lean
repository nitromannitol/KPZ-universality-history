module

public import LPP.PlanChoice.Basic
public import LPP.PlanChoice.Shared
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # A common set of parameters fixed before the cell and rectangle cuts -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical Topology

namespace LPP.PlanChoice
open Layer Priced BlockDensity Shape LowerTail Contact Directional RewardTubes Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ p α B γ z σ b₀ C B₀ Dmax L ε : ℝ} {T : ℤ} {hT : 0 < T}

/-- A terminal frame with the prescribed velocities, plane and scales. -/
def frame (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {T : ℤ} (hT : 0 < T)
    (s total τ : ℤ) (N : ℕ) (x a g z L B β F₀ Y C c : ℝ) (F u : ℕ → ℝ) : Targets.Frame :=
  let w : Routes.Plan := ⟨s,total,τ,N,Walk.velocity μ p,x,width μ p hT,a,g,z,L⟩
  ⟨w,Shape.slope μ p,price μ p,costScale μ p hT,4*B,β,2,F₀,Y,C,c,L,F,u⟩

def Exterior (μ : Measure ℝ) [IsProbabilityMeasure μ] (r : Targets.Frame) (ε δ : ℝ) :=
  ∀ U : Set Site, RouteScale.Fresh r.p U → ∃ V : Set ArrayEnv,
    Reads (layers r.p.t₀ (r.p.t₀+r.p.total) \ U) V ∧ (iid μ).real Vᶜ ≤ ε ∧
      ∀ ω ∈ V, TerminalRoute.Tested μ r δ U ω

structure Parameters (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {T : ℤ}
    (hT : 0 < T) (γ b₀ B Dmax z L σ amax ε m δ : ℝ) (τ : ℤ) (a β F₀ Y : ℝ) : Prop where
  cost : 0 < costScale μ p hT
  duration : 0 < τ
  short : 256*τ ≤ T
  radius : a ∈ Ioo (0:ℝ) (1/8)
  small : 2*a < min σ (z/8)
  narrow : a ≤ amax
  rounded : 1/(2*(width μ p hT:ℝ)) ≤ a
  gain : 100*B < F₀
  core : β ∈ Ioc (0:ℝ) (a/4)
  prefix_test : Reward.Tested μ τ (Shape.slope μ p) (price μ p) (costScale μ p hT)
    (Walk.velocity μ p) (width μ p hT) a β γ 2 F₀ Y 1 1 ε m
  suffix : ∃ (N : ℕ) (g C c : ℝ), g ≤ 1 ∧
    (2*(N:ℝ)+1)*(N:ℝ)^(-3:ℝ) ≤ b₀/4 ∧
    (2*(N:ℝ)+1)*(N:ℝ)^(-3:ℝ)*(Dmax+1) ≤ 1 ∧
    1000*(4*B+1)*((N:ℝ)+1) < F₀ ∧
    ∀ (s total : ℤ) (x : ℝ), T ≤ total → total ≤ 2*T →
      ∃ F u : ℕ → ℝ, let r := frame μ p hT s total τ N x a g z L B β F₀ Y C c F u
      r.Valid z ∧ Exterior μ r ε δ

end LPP.PlanChoice
