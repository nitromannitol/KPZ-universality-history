module

public import LPP.PrefixMove.Conditional
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Translation of successful prefix tests -/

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

theorem qualified (hp : p.Sized) (hq : (p.move c).Sized)
    (h : Qualified (checks μ hp) ω) :
    Qualified (checks μ hq) (translate (-(p.offset c)) ω) := by
  obtain ⟨ξ,hξ,he⟩ := h.middle
  refine ⟨(before_iff c).mpr h.initial,
    ⟨(first_iff c).mpr h.first.1,(first_add hp c).mpr h.first.2⟩,
    ⟨_,middle_move hξ c,filling he c⟩, (last_iff hp c).mpr h.last,?_,?_,?_⟩
  · apply (reward₀ hp c _).mpr
    rw [undo_translate]
    exact h.reward₀
  · apply (reward₁ hp c _).mpr
    rw [undo_translate]
    exact h.reward₁
  apply (reward₂ hp c _).mpr
  rw [undo_translate]
  exact h.reward₂

theorem qualified_iff (hp : p.Sized) (hq : (p.move c).Sized) :
    Qualified (checks μ hq) η ↔ Qualified (checks μ hp) (translate (p.offset c) η) := by
  constructor
  · intro h
    have h' := qualified (p:=p.move c) (c:=p.f.c) hq hp h
    rwa [offset_home,neg_neg] at h'
  intro h
  have h' := qualified hp hq h
  rwa [show translate (-(p.offset c)) (translate (p.offset c) η) = η by
    funext a; simp [translate]] at h'


theorem regular_iff {X Y : Site → ℝ} {d q A b₀ γ C B m : ℝ}
    (hx : ∀ a, Y (a+w) = X a) :
    Regular μ (moved w o) (translate (-w) ω) Y d q A b₀ γ C B m
      (s+layer w) (t+layer w) ↔ Regular μ o ω X d q A b₀ γ C B m s t := by
  refine ⟨fun h => ?_,fun h => regular h hx⟩
  have he : ∀ a, X (a+ -w) = Y a := fun a => by
    rw [← hx (a+ -w),neg_add_cancel_right]
  have h' := regular h he
  rwa [neg_neg,undo_translate,moved_neg,layer_neg,add_neg_cancel_right,add_neg_cancel_right] at h'

theorem completion_iff (c : Cell) :
    (p.move c).f.Completion μ (moved (p.offset c) o) (translate (-(p.offset c)) ω) ↔
      p.f.Completion μ o ω := by
  refine ⟨fun h => ?_,fun h => completion h c⟩
  have h' := completion (p:=p.move c) h p.f.c
  rwa [move_home,offset_home,moved_neg,neg_neg,undo_translate] at h'

end LPP.PrefixMove
