module

public import LPP.ReportMarks.Congr
public import LPP.SeparationLaw.Input
public import LPP.SeparationLaw.Meeting
import Mathlib.Tactic.Linarith

/-! # Computing ordinary paths from a finite strip of stationary data -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ReportMarks
open Profile BlockDensity Layer Stationary

/-- Data supplied by the independent-input representation on p. 114. -/
structure Represents (t₀ : ℤ) (σ : State) (z : Data) : Prop where
  initial : z.1 = pinned t₀ σ
  array : ∀ i t, t₀ < t → z.2 (site i t) = W t σ i

theorem represents_input (t₀ : ℤ) (x : State × ArrayEnv) :
    Represents t₀ x.1 (SeparationLaw.input t₀ x) :=
  ⟨rfl,SeparationLaw.input_site t₀ x⟩

theorem represents_actual (t₀ : ℤ) (σ : State) :
    Represents t₀ σ (pinned t₀ σ,LowerTail.halfTurn 0 (weights σ)) :=
  ⟨rfl,fun i t _ => SeparationLaw.array_site σ i t⟩

variable {t₀ t : ℤ} {σ : State} {z : Data}

namespace Represents

theorem rows_eq (hz : Represents t₀ σ z) (ht : t₀ ≤ t) (n : ℕ) :
    rows t z n = W (t+n+1) σ := by
  funext i
  exact hz.array i _ (by omega)

theorem Qs_eq (hz : Represents t₀ σ z) (hs : ∀ x, Update x σ) (ht : t₀ ≤ t) (n : ℕ) :
    Qs (rows t z) n (H t σ) = H (t+n) σ := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Qs_succ,ih,hz.rows_eq ht,H_update_of_rule hs (t+↑(n+1:ℕ)),
      show t+↑(n+1:ℕ) = t+n+1 by omega,add_sub_cancel_right]

theorem row_eq (hz : Represents t₀ σ z) (hs : ∀ x, Update x σ) (ht : t₀ ≤ t) :
    row t₀ t z = fun i => H t σ i - H t₀ σ 0 := by
  rw [row,hz.initial,pinned,Qs_pin,hz.Qs_eq hs le_rfl,
    show t₀+↑(t-t₀).toNat = t by omega]


theorem ordinaryDiff_eq (hz : Represents t₀ σ z) (hs : ∀ x, Update x σ)
    (ht : t₀ ≤ 0) (k : ℕ) : ordinaryDiff t₀ k z = H 0 σ 0 - H 0 σ k := by
  rw [ordinaryDiff,hz.row_eq hs ht,sub_sub_sub_cancel_right]

theorem ray_eq (hz : Represents t₀ σ z) (hs : ∀ x, Update x σ)
    (ht : t₀ ≤ t) (n : ℕ) (i : ℤ) :
    ray σ (-(site i (t+n))) n = -(site (ancestor (rows t z) n (H t σ) i) t) := by
  induction n generalizing i with
  | zero => simp [ray]
  | succ n ih =>
    rw [ray,Function.iterate_succ_apply,nextSite,east_neg_site,north_neg_site,
      show t+↑(n+1:ℕ)-1 = t+n by omega,ancestor_succ,hz.Qs_eq hs ht]
    have he (x : Site) :
        increment σ x (-(site (i-1) (t+n))) ≤ increment σ x (-(site i (t+n))) ↔
          H (t+n) σ i ≤ H (t+n) σ (i-1) := by
      simp only [H,increment,sub_le_sub_iff_left,sub_le_sub_iff_right]
    simp only [he]
    split
    · exact ih (i-1)
    · exact ih i

theorem back_eq (hz : Represents t₀ σ z) (hs : ∀ x, Update x σ)
    (ht : t₀ ≤ t) (hu : t ≤ 0) (i : ℤ) :
    back σ (site i 0) t = site (station t₀ t i z) t := by
  have hr := hz.ray_eq hs ht (-t).toNat i
  rw [show t+↑(-t).toNat = 0 by omega] at hr
  rw [back,layer_site,zero_sub,hr,neg_neg,station,hz.row_eq hs ht]
  simp only [sub_eq_add_neg,ancestor_add_const]

end Represents
end LPP.ReportMarks

