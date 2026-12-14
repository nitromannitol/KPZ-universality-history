module

public import LPP.PlanChoice.Data
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Placement of the common parameters in a reporting frame -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical Topology

namespace LPP.PlanChoice
open Layer Priced BlockDensity Shape LowerTail Contact Directional RewardTubes Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ p α B γ z σ b₀ C B₀ Dmax L ε : ℝ} {T : ℤ} {hT : 0 < T}

variable {f : InnerBox.Frame} {m δ amax a β F₀ Y : ℝ} {τ sr : ℤ}

namespace Parameters

variable (h : Parameters μ p hT γ b₀ (budget C B₀ Dmax) Dmax z L σ amax ε m δ τ a β F₀ Y)
    (hf : Fits μ p hT f γ b₀ C Dmax L)
include h hf

theorem sized (hh : 0 < sr) (hs : 16*sr ≤ T) (hz : z ∈ Ioo (0:ℝ) (1/4))
    (hc : 2 ≤ C) (hb : 0 ≤ B₀) :
    (make f τ sr a β z C B₀ Dmax F₀ Y).Sized := by
  refine ⟨hf.good,?_,hf.high,h.duration,?_,hh,?_,h.radius,
    ⟨hz.1.le,show z ≤ 1 by linarith only [hz.2]⟩,?_,hc,hf.above,hf.below,hb,hf.large,h.gain⟩
  · change 0 < f.A
    rw [hf.cost]
    exact h.cost
  · change 256*τ ≤ f.g.T
    rw [hf.time]
    exact h.short
  · change 16*sr ≤ f.g.T
    rwa [hf.time]
  change 1/(2*(f.g.W:ℝ)) ≤ a
  rw [hf.width]
  exact h.rounded

theorem rewards (sr : ℤ) :
    PrefixTests.Rewards μ (make f τ sr a β z C B₀ Dmax F₀ Y) ε m := by
  change Reward.Tested μ τ f.d f.b f.A f.g.v f.g.W a β f.γ 2 F₀ Y 1 1 ε m
  rw [hf.slope,hf.price,hf.cost,hf.speed,hf.width]
  exact RouteScale.tested_mono h.prefix_test hf.gamma le_rfl

theorem place (hs : (make f τ sr a β z C B₀ Dmax F₀ Y).Sized) :
    ∃ r, Suffix μ (make f τ sr a β z C B₀ Dmax F₀ Y) L ε δ r := by
  let q := make f τ sr a β z C B₀ Dmax F₀ Y
  have he : q.f.g.T = T := hf.time
  obtain ⟨N,g,K,c,hg,h₁,h₂,h₃,h₄⟩ := h.suffix
  have hd := duration_bounds (q := q) hs
  rw [he] at hd
  obtain ⟨F,u,hvalid,hext⟩ := h₄ q.s₁ (TerminalRoute.top q-q.s₁)
    (f.g.intercept f.c) hd.1 hd.2
  let r := frame μ p hT q.s₁ (TerminalRoute.top q-q.s₁)
    τ N (f.g.intercept f.c) a g z L (budget C B₀ Dmax) β F₀ Y K c F u
  have hv : TerminalRoute.Sized q r := by
    refine ⟨hs,hvalid,rfl,add_sub_cancel ..,hf.speed.symm,rfl,?_,hf.slope.symm,hf.price.symm,
      hf.cost.symm,rfl,le_rfl,?_,one_le_two,rfl,?_,h₂,h₃⟩
    · change (width μ p hT:ℝ) = (f.g.W:ℝ)
      rw [hf.width]
    · change L+g ≤ f.g.D-2
      linarith only [hf.room,hg]
    exact h₁.trans (div_le_div_of_nonneg_right hf.rate (by norm_num))
  obtain ⟨V,hV,hfail,htest⟩ := hext _ hv.fresh_region
  exact ⟨r,hv,rfl,rfl,rfl,rfl,rfl,rfl,V,hv.exterior hV,hfail,htest⟩

end Parameters
end LPP.PlanChoice
