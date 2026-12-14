module

public import LPP.PrefixTests.Segment
public import LPP.Reward.Measurable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Three exterior reward tests on the common prefix, p. 129 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PrefixTests
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open scoped Classical

open RewardTrial

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : Plan} {ρ m y y' : ℝ}
    {s t : ℤ} {G : Set ArrayEnv}

/-- This is the common sampling guarantee of Lemma 8.1, prior to imposing
the meeting and bin conditions. -/
structure RewardTest (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : Plan)
    (s t : ℤ) (y y' ρ m : ℝ) (G : Set ArrayEnv) : Prop where
  reads : Reads (layers s t \ p.f.g.box p.f.c) G
  rare : (iid μ).real Gᶜ ≤ ρ
  pair : ∀ ω ∈ G, ∀ ξ ∈ G, Segment μ s t m
    (Reward.both (p.f.g.box p.f.c) {η | p.Rewarded η s t y y'} ω ξ)

def Rewards (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : Plan) (ρ m : ℝ) :=
  Reward.Tested μ p.τ p.f.d p.f.b p.f.A p.f.g.v p.f.g.W p.α p.β p.f.γ 2 p.F₀ p.Y 1 1 ρ m

theorem reward_test (hp : p.Sized) (hr : Rewards μ p ρ m) (hm : 0 < m)
    (ht : s+p.τ = t) (hl : p.bottom ≤ s) (hu : t ≤ p.f.g.top p.f.c)
    {z z' : ℝ} (hz : |z| ≤ 1) (hz' : |z'| ≤ 1) (hs : z = z' ∨ 4*p.α < |z-z'|) :
    ∃ G, RewardTest μ p s t (p.center s z) (p.center s z') ρ m G := by
  have hh := hr s (p.f.g.intercept p.f.c) z z' hz hz' hs (p.f.g.box p.f.c)
  rw [ht] at hh
  have hf : Reward.region p.f.g.v p.f.g.W p.α {p.center s z,p.center s z'} ∩
      layers s t ⊆ p.f.g.box p.f.c := by
    rintro a ⟨ha,ht⟩
    refine ⟨hl.trans_lt ht.1,ht.2.trans hu,le_trans ?_ (by linarith only [hp.D] : (2:ℝ) ≤ p.f.g.D)⟩
    obtain ⟨y,hy,hy'⟩ := mem_iUnion₂.mp ha
    simp only [Finset.mem_insert,Finset.mem_singleton] at hy
    rcases hy with rfl|rfl
    · exact hp.near hz (hp.tube_window hy')
    · exact hp.near hz' (hp.tube_window hy')
  obtain ⟨G,hg,hb,hj⟩ := hh hf
  refine ⟨G,hg,hb,?_⟩
  intro ω ho ξ hi
  have he : Reads (layers s t) {η | p.Rewarded η s t (p.center s z) (p.center s z')} :=
    Reward.reads_success ..
  exact ⟨(reads_test _ ω he).inter (reads_test _ ξ he),hj ω ho ξ hi,hm.le⟩

structure RewardTests (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : Plan) (ρ m : ℝ)
    (G₀ G₁ G₂ : Set ArrayEnv) : Prop where
  first : RewardTest μ p p.t₁ p.t₂ p.y₀ p.y₀ ρ m G₀
  second : RewardTest μ p p.s₀ p.f.l p.y₁ p.y₁ ρ m G₁
  last : RewardTest μ p p.f.r p.t₃ (p.y₂ false) (p.y₂ true) ρ m G₂

theorem reward_tests (hp : p.Sized) (hr : Rewards μ p ρ m) (hm : 0 < m) (hs : 2*p.α < p.z₀) :
    ∃ G₀ G₁ G₂, RewardTests μ p ρ m G₀ G₁ G₂ := by
  obtain ⟨h₁,h₂,h₃,h₄,h₅,h₆,h₇,h₈⟩ := hp.times
  have hz : |(0:ℝ)| ≤ 1 := by norm_num
  obtain ⟨G₀,ha⟩ := reward_test hp hr hm (show p.t₁+p.τ = p.t₂ by unfold Plan.t₁ Plan.t₂; omega)
    h₁.le (by omega) hz hz (Or.inl rfl)
  obtain ⟨G₁,hb⟩ := reward_test hp hr hm (show p.s₀+p.τ = p.f.l by unfold Plan.s₀; omega)
    (by omega) (by omega) hz hz (Or.inl rfl)
  have he : 4*p.α < |p.side false-p.side true| := by
    simp only [Plan.side, Bool.false_eq_true,↓reduceIte]
    exact lt_of_lt_of_le (by linarith : 4*p.α < -(-p.z₀-p.z₀)) (neg_le_abs _)
  obtain ⟨G₂,hc⟩ := reward_test hp hr hm (show p.f.r+p.τ = p.t₃ from rfl) (by omega)
    (by omega) (hp.side_le false) (hp.side_le true) (Or.inr he)
  exact ⟨G₀,G₁,G₂,ha,hb,hc⟩

end LPP.PrefixTests
