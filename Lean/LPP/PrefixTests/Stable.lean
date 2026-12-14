module

public import LPP.PrefixTests.Visible
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Retaining all prefix tests after an arbitrary hidden refill -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PrefixTests
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open scoped Classical

open RewardTrial

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : Plan}
    {s t : ℤ} {y y' C z : ℝ} {ω ξ u v : ArrayEnv} {E F : Checks p}

/-- In the central interval keep the witness, without retesting the
unrestricted new weights. On the six other intervals retain the tests. -/
structure Qualified (E : Checks p) (ω : ArrayEnv) : Prop where
  initial : ω ∈ E.initial
  first : ω ∈ E.first
  middle : ∃ ξ ∈ E.middle, p.f.Filling ξ ω
  last : ω ∈ E.last
  reward₀ : p.Rewarded ω p.t₁ p.t₂ p.y₀ p.y₀
  reward₁ : p.Rewarded ω p.s₀ p.f.l p.y₁ p.y₁
  reward₂ : p.Rewarded ω p.f.r p.t₃ (p.y₂ false) (p.y₂ true)

theorem transfer_piece {V : Set ArrayEnv} (hp : p.Sized)
    (hl : p.bottom ≤ s) (hr : t ≤ p.s₁) (h : t ≤ p.f.l ∨ p.f.r ≤ s)
    (he : Reads (layers s t) V)
    (ha : EqOn u v (layers p.bottom p.s₁ \ p.f.small)) (hu : u ∈ V) : v ∈ V := by
  refine (he.2 u v ?_).mp hu
  intro a hz
  refine ha ⟨⟨hl.trans_lt hz.1,hz.2.trans hr⟩,?_⟩
  intro hm
  have hf := (hp.good.small_large hm).1
  have hm₀ := hp.good.margin
  obtain ⟨hlo,hhi⟩ := hf
  unfold Frame.lo at hlo
  unfold Frame.hi at hhi
  have h₁ := hz.1
  have h₂ := hz.2
  omega

theorem Qualified.transfer (h : Qualified E u) (hp : p.Sized)
    (ha : EqOn u v (layers p.bottom p.s₁ \ p.f.small)) : Qualified E v := by
  obtain ⟨h₀,h₁,h₂,h₃,h₄,h₅,h₆,-⟩ := hp.times
  refine ⟨transfer_piece hp le_rfl (by omega) (by omega) E.left ha h.initial,
    transfer_piece hp (by omega) (by omega) (by omega) E.rect ha h.first,?_,
    transfer_piece hp (by omega) le_rfl (by omega) E.right ha h.last,?_,?_,?_⟩
  · obtain ⟨x,hx,hf⟩ := h.middle
    exact ⟨x,hx,fun a hl hr he => (hf a hl hr he).trans (ha ⟨⟨by omega,by omega⟩,he⟩)⟩
  · exact transfer_piece (V:={η | p.Rewarded η p.t₁ p.t₂ p.y₀ p.y₀})
      (s:=p.t₁) (t:=p.t₂) hp (by omega) (by omega) (by omega)
      (Reward.reads_success ..) ha h.reward₀
  · exact transfer_piece (V:={η | p.Rewarded η p.s₀ p.f.l p.y₁ p.y₁})
      (s:=p.s₀) (t:=p.f.l) hp (by omega) (by omega) (by omega)
      (Reward.reads_success ..) ha h.reward₁
  · exact transfer_piece (V:={η | p.Rewarded η p.f.r p.t₃ (p.y₂ false) (p.y₂ true)})
      (s:=p.f.r) (t:=p.t₃) hp (by omega) (by omega) (by omega)
      (Reward.reads_success ..) ha h.reward₂

theorem full_qualified (hp : p.Sized) (hu : u ∈ full hp C z E F ω ξ) :
    Qualified E (splice (box p) (ω,u)) ∧ Qualified F (splice (box p) (ξ,u)) ∧
      Auxiliary p.f.X hp.good.cuts C z u := by
  obtain ⟨⟨⟨⟨⟨⟨⟨ha,hb⟩,⟨hc,hd⟩⟩,⟨he,hf⟩⟩,⟨hg,hh⟩⟩,⟨⟨hi,hj⟩,hk⟩⟩,⟨hl,hm⟩⟩,⟨hn,ho⟩⟩ := hu
  exact ⟨⟨ha,he,⟨_,hi,fun _ _ _ _ => rfl⟩,hn,hc,hg,hl⟩,
    ⟨hb,hf,⟨_,hj,fun _ _ _ _ => rfl⟩,ho,hd,hh,hm⟩,hk⟩

theorem visible_pair (hp : p.Sized)
    (hu : u ∈ visible μ p.f.small (full hp C z E F ω ξ)) :
    Qualified E (splice (box p) (ω,u)) ∧ Qualified F (splice (box p) (ξ,u)) := by
  obtain ⟨v,hv,he⟩ := completion hu
  obtain ⟨hl,hr,-⟩ := full_qualified hp hv
  have h (x : ArrayEnv) : EqOn (splice (box p) (x,v)) (splice (box p) (x,u))
      (layers p.bottom p.s₁ \ p.f.small) := by
    intro a ha
    simp only [splice,he a ha.2]
  exact ⟨hl.transfer hp (h ω),hr.transfer hp (h ξ)⟩

end LPP.PrefixTests
