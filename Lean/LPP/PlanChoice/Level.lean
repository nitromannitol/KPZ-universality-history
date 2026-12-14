module

public import LPP.PlanChoice.Proposition
public import LPP.PrefixTests.Lower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # One exterior event for the reward and terminal tests -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical Topology

namespace LPP.PlanChoice
open Layer Priced BlockDensity Shape LowerTail Contact Directional RewardTubes Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ p α B γ z σ b₀ C B₀ Dmax L ε : ℝ} {T : ℤ} {hT : 0 < T}

open PrefixTests InnerBox

variable {q : CommonPrefix.Plan} {r : Targets.Frame} {m δ L₀ K : ℝ}
    {G₀ G₁ G₂ V : Set ArrayEnv}

/-- All four exterior tests are separated from the central interval. -/
def outer (q : CommonPrefix.Plan) :=
  (layers q.bottom q.f.l ∪ layers q.f.r (TerminalRoute.top q)) \ box q

theorem outer_reads (hq : q.Sized) (ht : RewardTests μ q ε m G₀ G₁ G₂)
    (hv : Reads (layers q.s₁ (TerminalRoute.top q) \ box q) V) :
    Reads (outer q) (G₀ ∩ G₁ ∩ G₂ ∩ V) := by
  obtain ⟨t₀,t₁,t₂,t₃,_,t₄,t₅,t₆⟩ := hq.times
  refine (((ht.first.reads.mono ?_).inter (ht.second.reads.mono ?_)).inter
    (ht.last.reads.mono ?_)).inter (hv.mono ?_)
  · exact fun _ hx => ⟨Or.inl ⟨t₀.trans hx.1.1,hx.1.2.trans (t₂.trans t₃).le⟩,hx.2⟩
  · exact fun _ hx => ⟨Or.inl ⟨(t₀.trans (t₁.trans t₂)).trans hx.1.1,hx.1.2⟩,hx.2⟩
  · exact fun _ hx => ⟨Or.inr ⟨hx.1.1,hx.1.2.trans (t₅.trans t₆).le⟩,hx.2⟩
  exact fun _ hx => ⟨Or.inr ⟨(t₄.trans t₅).trans hx.1.1,hx.1.2⟩,hx.2⟩

theorem outer_rare (ht : RewardTests μ q ε m G₀ G₁ G₂) (hv : (iid μ).real Vᶜ ≤ ε) :
    (iid μ).real (G₀ ∩ G₁ ∩ G₂ ∩ V)ᶜ ≤ 4*ε := by
  simp only [compl_inter]
  refine (measureReal_union_le ..).trans
    ((add_le_add (measureReal_union_le ..) hv).trans ?_)
  refine (add_le_add (add_le_add (measureReal_union_le ..) ht.last.rare) le_rfl).trans ?_
  linarith only [ht.first.rare,ht.second.rare]

theorem Chosen.level (h : Chosen μ q σ L ε m δ) (hm : 0 < m)
    (hz : q.z₀ ∈ Ioo (0:ℝ) (1/4)) (hl : L₀+1 ≤ L)
    (hr : 2*q.C+2*q.f.γ ≤ q.f.b₀*(q.f.g.D-2))
    (hk : 1 ≤ K) (hsp : 10*(K+1) ≤ (q.f.g.Λ:ℝ))
    (ha : 9/10 ≤ (iid μ).real {u | Auxiliary q.f.X h.size.good.cuts K q.z₀ u}) :
    ∃ (r : Targets.Frame) (G₀ G₁ G₂ E : Set ArrayEnv),
      Level μ q r K ε m L₀ G₀ G₁ G₂ ∧
      Reads (outer q) E ∧ (iid μ).real Eᶜ ≤ 4*ε ∧
      ∀ ω ∈ E, ω ∈ G₀ ∩ G₁ ∩ G₂ ∧ TerminalRoute.Tested μ r δ (TerminalRoute.fresh q) ω := by
  obtain ⟨r,hs⟩ := h.suffix
  obtain ⟨V,hV,hfail,ht⟩ := hs.exterior
  have hh := h.small.trans_le (min_le_right ..)
  obtain ⟨G₀,G₁,G₂,hg⟩ := reward_tests h.size h.rewards hm (by linarith only [hh,hz.1])
  refine ⟨r,G₀,G₁,G₂,_,⟨hs.size,hl.trans_eq hs.center.symm,hr,hk,hsp,hz,hh,ha,hg,hm⟩,
    outer_reads h.size hg hV,outer_rare hg hfail,fun ω hω => ⟨hω.1,ht _ hω.2⟩⟩

end LPP.PlanChoice
