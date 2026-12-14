module

public import LPP.PrefixMove.Regular
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # All options in the central interval -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.PrefixMove
open BlockDensity InnerBox BoundaryData ReportGrid CommonPrefix
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {p : Plan} {c : Cell} {o : Option Site} {ω η : ArrayEnv}
    {w a b : Site} {π : Trace} {s t u : ℤ}

open PrefixTests

theorem straight_move (h : ω ∈ straight μ p s t) (c : Cell) :
    translate (-(p.offset c)) ω ∈ straight μ (p.move c) (s+layer (p.offset c)) (t+layer (p.offset c)) :=
  regular (X:=p.f.X) (Y:=(p.move c).f.X) (o:=none) (s:=s) (t:=t) h (p.aligned c).X

theorem completion (h : p.f.Completion μ o ω) (c : Cell) :
    (p.move c).f.Completion μ (moved (p.offset c) o) (translate (-(p.offset c)) ω) := by
  have h₁ := regular (Y:=(p.move c).f.X) h.main (p.aligned c).X
  rw [← l,← r] at h₁
  refine ⟨h₁,?_⟩
  intro u hu
  have h₂ := regular (w:=p.offset c) (Y:=fun a => (p.move c).f.X a-u) (h.side u hu)
    (fun a => congrArg (· - u) ((p.aligned c).X a))
  rw [← l,← r] at h₂
  exact h₂

theorem middle_move (h : ω ∈ middle μ p) (c : Cell) :
    translate (-(p.offset c)) ω ∈ middle μ (p.move c) := by
  intro o
  have he := completion (p:=p) (h (moved (-(p.offset c)) o)) c
  rw [show moved (p.offset c) (moved (-(p.offset c)) o) = o by
    simpa using moved_neg (-(p.offset c)) o] at he
  exact he

theorem filling (h : p.f.Filling ω η) (c : Cell) :
    (p.move c).f.Filling (translate (-(p.offset c)) ω) (translate (-(p.offset c)) η) := by
  intro a hl hr hn
  obtain ⟨a,rfl⟩ := rebase a (p.offset c)
  rw [l,Grid.layer_shift,add_lt_add_iff_right] at hl
  rw [r,Grid.layer_shift,add_le_add_iff_right] at hr
  simp only [translate,add_neg_cancel_right]
  exact h a hl hr (mt (small p c a).mpr hn)

theorem before_iff (c : Cell) :
    translate (-(p.offset c)) ω ∈ straight μ (p.move c) (p.move c).bottom (p.move c).t₁ ↔
    ω ∈ straight μ p p.bottom p.t₁ := by
  constructor
  · intro h
    have h' := straight_move h p.f.c
    rw [← bottom,← t₁,move_home,offset_home,neg_neg,undo_translate] at h'
    exact h'
  intro h
  rw [bottom,t₁]
  exact straight_move h c

theorem first_iff (c : Cell) :
    translate (-(p.offset c)) ω ∈ straight μ (p.move c) (p.move c).t₂ (p.move c).s₀ ↔
    ω ∈ straight μ p p.t₂ p.s₀ := by
  constructor
  · intro h
    have h' := straight_move h p.f.c
    have ha := (p.move c).aligned p.f.c
    rw [← ha.t₂,← ha.s₀,move_home,offset_home,neg_neg,undo_translate] at h'
    exact h'
  intro h
  rw [(p.aligned c).t₂,(p.aligned c).s₀]
  exact straight_move h c

theorem middle_iff (c : Cell) :
    translate (-(p.offset c)) ω ∈ middle μ (p.move c) ↔ ω ∈ middle μ p := by
  refine ⟨fun h => ?_,fun h => middle_move h c⟩
  have h' := middle_move h p.f.c
  rwa [move_home,offset_home,neg_neg,undo_translate] at h'

end LPP.PrefixMove
