module

public import LPP.Density.ConeBasic
public import LPP.Density.FiniteLawHeight
import Mathlib.Tactic.Linarith

/-! # Recovering ordinary height rows before the marked layer, p. 60 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Density.Cone
open Profile Stationary

variable {d : Cone} {σ : State} {a : ℝ × ℝ} {y : d.Site → ℝ}

/-- Equations in the finite cone, with new weights at the marked sites. -/
def Solves (d : Cone) (σ : State) (a : ℝ × ℝ) (y : d.Site → ℝ) : Prop :=
  ∀ u, y u - d.base (pinned d.T σ) u y =
    replacePair d.graph.i d.graph.j a (finiteWeights d.graph.pos σ) u

namespace Solves

variable (h : d.Solves σ a y)
include h

theorem equation {t q : ℤ} (ht : d.T < t) (ht' : t ≤ 0) (hq : |q| ≤ d.H - t) :
    d.row (pinned d.T σ) y t q =
      Profile.base (d.row (pinned d.T σ) y (t-1)) (d.shift t q) +
      (if t = -(d.s:ℤ) ∧ q = d.x then a.1
       else if t = -(d.s:ℤ) ∧ q = d.x+1 then a.2 else W t σ q) := by
  let u : d.Site := ⟨(q,t),ht,ht',hq⟩
  have he : d.row (pinned d.T σ) y t q = y u := by
    rw [row,ite_eq_right ht.ne',read,dite_eq_left ⟨ht,ht',hq⟩]
  rw [he,sub_eq_iff_eq_add'.mp (h u)]
  congr 1
  split_ifs with hi hj
  · have hu : u = d.graph.i := Subtype.ext (Prod.ext hi.2 hi.1)
    rw [hu,replacePair_left d.graph.ne]
  · have hu : u = d.graph.j := Subtype.ext (Prod.ext hj.2 hj.1)
    rw [hu,replacePair_right]
  · have hu : u ≠ d.graph.i := fun e => hi
      ⟨congrArg (fun z : d.Site => z.val.2) e,congrArg (fun z : d.Site => z.val.1) e⟩
    have hv : u ≠ d.graph.j := fun e => hj
      ⟨congrArg (fun z : d.Site => z.val.2) e,congrArg (fun z : d.Site => z.val.1) e⟩
    exact replacePair_other hu hv _ _

theorem ordinary {t q : ℤ} (ht : d.T < t) (ht' : t ≤ 0) (hne : t ≠ -(d.s:ℤ))
    (hq : |q| ≤ d.H - t) :
    d.row (pinned d.T σ) y t q =
      update (W t σ) (d.row (pinned d.T σ) y (t-1)) q := by
  rw [h.equation ht ht' hq]
  simp only [hne,shift,false_and,ite_false,Profile.base,update,add_comm]

theorem pre (hs : ∀ t, Profile.H t σ = update (W t σ) (Profile.H (t - 1) σ))
    (t : ℤ) (ht : d.T ≤ t) (ht' : t < -(d.s:ℤ)) :
    ∀ q : ℤ, |q| ≤ d.H - t →
      d.row (pinned d.T σ) y t q = Profile.H t σ q - Profile.H d.T σ 0 := by
  obtain ⟨n,rfl⟩ : ∃ n : ℕ, t = d.T + n := ⟨(t-d.T).toNat,by omega⟩
  clear ht
  induction n with
  | zero =>
    intro q _
    simp [row,pinned,pin]
  | succ n ih =>
    rw [Nat.cast_succ,← add_assoc] at ht' ⊢
    intro q hq
    have hq' := abs_sub_le q 0 1
    rw [sub_zero,zero_sub,abs_neg,abs_one] at hq'
    have hl := ih (by omega) (q-1) (by omega)
    have hr := ih (by omega) q (by omega)
    rw [h.ordinary (by omega) (by omega) ht'.ne hq,hs (d.T+n+1),add_sub_cancel_right]
    simp only [update,hl,hr,max_sub_sub_right,add_sub_assoc]

/-- The random additive constant is common to the entire previous row. -/
theorem previous (hs : ∀ t, Profile.H t σ = update (W t σ) (Profile.H (t - 1) σ)) :
    ∃ c : ℝ, ∀ q : ℤ, |q| ≤ d.H - (-(d.s:ℤ)-1) →
      d.row (pinned d.T σ) y (-(d.s:ℤ)-1) q = pinned (-(d.s:ℤ)-1) σ q + c := by
  refine ⟨Profile.H (-(d.s:ℤ)-1) σ 0 - Profile.H d.T σ 0,fun q hq => ?_⟩
  rw [h.pre hs _ d.T_lt.le (by omega) q hq,pinned,pin]
  ring

end Solves
end LPP.Density.Cone
