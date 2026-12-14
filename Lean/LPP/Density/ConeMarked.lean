module

public import LPP.Density.ConeSolution
public import LPP.Density.ConeEvent
import Mathlib.Tactic.Ring

/-! # Identifying the marked ancestor event in finite height coordinates -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Density.Cone
open Profile Stationary

variable {d : Cone} {σ : State} {a : ℝ × ℝ} {y : d.Site → ℝ}

namespace Solves

variable (h : d.Solves σ a y) {c : ℝ}
include h

theorem marked_row (hc : ∀ q : ℤ, |q| ≤ d.H - (-(d.s:ℤ)-1) →
      d.row (pinned d.T σ) y (-(d.s:ℤ)-1) q = pinned (-(d.s:ℤ)-1) σ q + c)
    (q : ℤ) (hq : |q| ≤ d.H - -(d.s:ℤ)) :
    d.row (pinned d.T σ) y (-(d.s:ℤ)) q = modified d.s d.x 0 a.1 a.2 σ q + c := by
  have hb (p : ℤ) (hp : q ≤ p) (hp' : p ≤ q+1) :
      Profile.base (d.row (pinned d.T σ) y (-(d.s:ℤ)-1)) p =
        Profile.base (pinned (-(d.s:ℤ)-1) σ) p + c := by
    have hq' := abs_le.mp hq
    rw [Profile.base,Profile.base,hc (p-1) (abs_le.mpr (by omega)),
        hc p (abs_le.mpr (by omega)),max_add_add_right]
  have hT := d.T_lt
  rw [h.equation (by omega) (by omega) hq]
  simp only [shift,modified,marked,true_and]
  by_cases hqx : q ≤ d.x
  · rw [ite_eq_left hqx,hb _ (by omega) le_rfl]
    split_ifs <;> first | omega | (subst q; ring) | ring
  · rw [ite_eq_right hqx,hb _ le_rfl (by omega)]
    by_cases hq' : q = d.x+1
    · subst q
      simp
      ring
    · simp [hq',show ¬ q < d.x by omega,show q ≠ d.x by omega]
      ring

theorem later_rows (hc : ∀ q : ℤ, |q| ≤ d.H - (-(d.s:ℤ)-1) →
      d.row (pinned d.T σ) y (-(d.s:ℤ)-1) q = pinned (-(d.s:ℤ)-1) σ q + c)
    (n : ℕ) (hn : n ≤ d.s) (q : ℤ) (hq : |q| ≤ d.H - (-(d.s:ℤ)+n)) :
    d.row (pinned d.T σ) y (-(d.s:ℤ)+n) q =
      Qs (later d.s σ) n (modified d.s d.x 0 a.1 a.2 σ) q + c := by
  induction n generalizing q with
  | zero =>
    simp only [Nat.cast_zero,add_zero] at hq ⊢
    exact h.marked_row hc q hq
  | succ n ih =>
    have hT := d.T_lt
    have hq' := abs_le.mp hq
    have hl := ih (by omega) (q-1) (abs_le.mpr (by omega))
    have hr := ih (by omega) q (by omega)
    rw [h.ordinary (by omega) (by omega) (by omega) hq,Nat.cast_succ,← add_assoc,
      add_sub_cancel_right,Qs_succ]
    simp only [update,hl,hr,max_add_add_right,add_assoc]
    rw [later,add_assoc (-(d.s:ℤ))]

theorem event_iff (hs : ∀ t, Profile.H t σ = update (W t σ) (Profile.H (t - 1) σ)) :
    y ∈ d.event ↔ MarkedPair d.s d.x 0 d.k 0 a.1 a.2 σ := by
  obtain ⟨c,hc⟩ := h.previous hs
  refine d.mem_event_iff σ a.1 a.2 (c := c) fun n hn q hq => ?_
  have hT := d.T_lt
  have he := h.later_rows hc n hn q hq
  rwa [d.row_of_ne _ _ (by omega)] at he

end Solves
end LPP.Density.Cone
