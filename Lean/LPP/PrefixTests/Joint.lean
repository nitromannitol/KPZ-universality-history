module

public import LPP.PrefixTests.Rewards
public import LPP.InnerBox.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A positive joint probability on all seven prefix intervals, p. 129 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PrefixTests
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open scoped Classical

open RewardTrial

/-- Four tests requiring high conditional probability given the exterior. -/
structure Checks (p : Plan) where
  initial : Set ArrayEnv
  first : Set ArrayEnv
  middle : Set ArrayEnv
  last : Set ArrayEnv
  left : Reads (layers p.bottom p.t₁) initial
  rect : Reads (layers p.t₂ p.s₀) first
  inner : Reads (layers p.f.l p.f.r) middle
  right : Reads (layers p.t₃ p.s₁) last

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : Plan} {ρ m C z : ℝ}
    {G₀ G₁ G₂ : Set ArrayEnv} {ω ξ : ArrayEnv} {E F : Checks p}

def box (p : Plan) := p.f.g.box p.f.c

def Checks.pass (E : Checks p) (μ : Measure ℝ) [IsProbabilityMeasure μ] : Set ArrayEnv :=
  tolerable μ (box p) (1/100) E.initial ∩ tolerable μ (box p) (1/100) E.first ∩
  tolerable μ (box p) (1/100) E.middle ∩ tolerable μ (box p) (1/100) E.last

theorem Checks.measurable_pass (E : Checks p) (μ : Measure ℝ) [IsProbabilityMeasure μ] :
    MeasurableSet (E.pass μ) :=
  (((reads_tolerable μ _ _ E.left).1.inter (reads_tolerable μ _ _ E.rect).1).inter
    (reads_tolerable μ _ _ E.inner).1).inter (reads_tolerable μ _ _ E.right).1

def rewards (p : Plan) (s t : ℤ) (y y' : ℝ) (ω ξ : ArrayEnv) :=
  Reward.both (box p) {η | p.Rewarded η s t y y'} ω ξ

def full (hp : p.Sized) (C z : ℝ) (E F : Checks p) (ω ξ : ArrayEnv) : Set ArrayEnv :=
  (test (box p) ω E.initial ∩ test (box p) ξ F.initial) ∩
  rewards p p.t₁ p.t₂ p.y₀ p.y₀ ω ξ ∩
  (test (box p) ω E.first ∩ test (box p) ξ F.first) ∩
  rewards p p.s₀ p.f.l p.y₁ p.y₁ ω ξ ∩
  ((test (box p) ω E.middle ∩ test (box p) ξ F.middle) ∩
    {η | Auxiliary p.f.X hp.good.cuts C z η}) ∩
  rewards p p.f.r p.t₃ (p.y₂ false) (p.y₂ true) ω ξ ∩
  (test (box p) ω E.last ∩ test (box p) ξ F.last)

def bound (m : ℝ) := (98/100)^3*(88/100)*m^3

theorem bound_pos (hm : 0 < m) : 0 < bound m := by unfold bound; positivity

/-- The entire product array supplies the auxiliary weights off the shared
box. Thus the auxiliary restriction is independent of the other six
intervals, even though it need not be independent of the middle tests. -/
theorem joint (hp : p.Sized) (hr : RewardTests μ p ρ m G₀ G₁ G₂)
    (ho : ω ∈ G₀ ∩ G₁ ∩ G₂) (hi : ξ ∈ G₀ ∩ G₁ ∩ G₂)
    (he : ω ∈ E.pass μ) (hf : ξ ∈ F.pass μ)
    (ha : 9/10 ≤ (iid μ).real {η | Auxiliary p.f.X hp.good.cuts C z η}) :
    Segment μ p.bottom p.s₁ (bound m) (full hp C z E F ω ξ) := by
  obtain ⟨t₀,t₁,t₂,t₃,t₄,t₅,t₆,-⟩ := hp.times
  have h₀ := regular_pair E.left F.left he.1.1.1 hf.1.1.1
  have h₁ := hr.first.pair ω ho.1.1 ξ hi.1.1
  have h₂ := regular_pair E.rect F.rect he.1.1.2 hf.1.1.2
  have h₃ := hr.second.pair ω ho.1.2 ξ hi.1.2
  have h₄ := regular_pair E.inner F.inner he.1.2 hf.1.2
  have h₅ := hr.last.pair ω ho.2 ξ hi.2
  have h₆ := regular_pair E.right F.right he.2 hf.2
  have haux : Segment μ p.f.l p.f.r (9/10) {η | Auxiliary p.f.X hp.good.cuts C z η} :=
    ⟨reads_auxiliary ..,ha,by norm_num⟩
  have k₁ := h₀.append h₁ t₀.le t₁.le
  have k₂ := k₁.append h₂ (by omega) t₂.le
  have k₃ := k₂.append h₃ (by omega) t₃.le
  have k₄ := k₃.append (h₄.inter haux (by norm_num)) (by omega) t₄.le
  have k₅ := k₄.append h₅ (by omega) t₅.le
  have k₆ := k₅.append h₆ (by omega) t₆.le
  rw [show bound m = 98/100*m*(98/100)*m*(98/100+9/10-1)*m*(98/100) by unfold bound; ring]
  exact k₆

end LPP.PrefixTests
