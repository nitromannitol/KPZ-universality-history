module

public import LPP.Layer.Station
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Oriented station coordinates at the separation point, p. 110 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.SeparationPosition
open Layer

/-- Moving coordinates from station i on layer t, in orientation e.
A reversed path is still stored in chronological order. -/
def X (v : ℝ) (e t i : ℤ) {a b : Site} (π : Path a b) (r : ℕ) : ℝ :=
  (e:ℝ)*((station π (t+e*(r:ℤ)):ℝ)-i) - v*r

def Covers {a b : Site} (_π : Path a b) (e t : ℤ) (l u : ℕ) : Prop :=
  ∀ r ∈ Icc l u, t+e*(r:ℤ) ∈ Icc (layer a) (layer b)

variable {v : ℝ} {e t i : ℤ} {a b : Site} {π : Path a b} {l u : ℕ}

theorem orientation (he : |e| = 1) : e = 1 ∨ e = -1 := by
  rw [abs_eq (by decide)] at he
  exact he

theorem X_zero (v : ℝ) (e : ℤ) (hi : station π t = i) : X v e t i π 0 = 0 := by
  simp [X,hi]

theorem X_step (hv : v ∈ Icc (0:ℝ) 1) (he : |e| = 1)
    (t i : ℤ) (π : Path a b) (r : ℕ) :
    |X v e t i π (r+1) - X v e t i π r| ≤ 1 := by
  rcases orientation he with rfl|rfl
  · have h : ((station π (t+↑r+1):ℝ) - station π (t+↑r)) = 0 ∨
        ((station π (t+↑r+1):ℝ) - station π (t+↑r)) = 1 := by
      exact_mod_cast station_step π (t+r)
    simp only [X,Nat.cast_add,Nat.cast_one,Int.cast_one,one_mul,← add_assoc]
    rcases h with h|h <;> rw [abs_le] <;> constructor <;> linarith only [h,hv.1,hv.2]
  have h : (station π (t+ -(r:ℤ)):ℝ) - station π (t+ -((r:ℤ)+1)) = 0 ∨
      (station π (t+ -(r:ℤ)):ℝ) - station π (t+ -((r:ℤ)+1)) = 1 := by
    have h := station_step π (t+ -((r:ℤ)+1))
    rw [show t+ -((r:ℤ)+1)+1 = t+ -(r:ℤ) by omega] at h
    exact_mod_cast h
  simp only [X,Nat.cast_add,Nat.cast_one,Int.cast_neg,Int.cast_one,neg_one_mul]
  rcases h with h|h <;> rw [abs_le] <;> constructor <;> linarith only [h,hv.1,hv.2]

theorem X_lipschitz (hv : v ∈ Icc (0:ℝ) 1) (he : |e| = 1)
    (t i : ℤ) (π : Path a b) (hle : l ≤ u) :
    |X v e t i π u - X v e t i π l| ≤ (u:ℝ)-l := by
  induction u, hle using Nat.le_induction with
  | base => simp
  | succ u _ ih =>
    refine (abs_sub_le _ (X v e t i π u) _).trans ((add_le_add (X_step hv he t i π u) ih).trans ?_)
    rw [Nat.cast_succ]
    exact le_of_eq (by ring)

end LPP.SeparationPosition
