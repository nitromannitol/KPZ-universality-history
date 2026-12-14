module

public import LPP.Slab.LowStartCover
public import LPP.Slab.TubeBasic
public import LPP.LowerTail.DoubleSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Adding scores across a stack of shorter slabs, Lemma 6.4, p. 75 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail Tube

variable {p b ρ R Z U F : ℝ} {H h : ℤ} {q M N : ℕ} {ω : Site → ℝ}

/-- The integer interval beginning at the floor of the left endpoint
contains every column in the tube section on that row. -/
theorem stack_column (hM : 2*R + 1 ≤ (M:ℝ)) {x : Site} (hx : |position ρ x| ≤ R) :
    x.1 ∈ Icc ⌊ρ * (x.2:ℝ) - R⌋ (⌊ρ * (x.2:ℝ) - R⌋ + (M:ℤ)) := by
  unfold position at hx
  obtain ⟨hl,hr⟩ := abs_le.mp hx
  constructor
  · have he := (Int.floor_le (ρ * (x.2:ℝ) - R)).trans
      (show ρ * (x.2:ℝ) - R ≤ x.1 by linarith only [hl])
    exact_mod_cast he
  · have he : (x.1:ℝ) ≤ ⌊ρ * (x.2:ℝ) - R⌋ + (M:ℝ) := by
      linarith only [hr,hM,Int.lt_floor_add_one (ρ * (x.2:ℝ) - R)]
    exact_mod_cast he

/-- Work backwards from the last tube section. At each step the path
splits at the first entrance to the next section. The intervening
vertical edge has already been counted by the preceding row score. -/
theorem stack_inside (hh : 0 < h) (hq : (q:ℤ)*h < H)
    (hM : 2*R + 1 ≤ (M:ℝ))
    (hrest : ω ∈ restLow p b ρ H ((q:ℤ)*h) R U)
    (hslabs : ∀ j : ℕ, j < q → ω ∈ lowStarts p b hh M Z
      (⌊ρ * (((j:ℤ)*h : ℤ):ℝ) - R⌋,(j:ℤ)*h))
    {j : ℕ} (hj : j ≤ q) {x y : Site} (a : Path x y) (hx : x.2 = (j:ℤ)*h)
    (hy : y.2 = H-1) (hin : ∀ v, a.Visits v → |position ρ v| ≤ R) :
    a.rowScore ω p b ≤ ((q:ℝ)-j)*Z + U := by
  induction hj using Nat.decreasingInduction generalizing x with
  | self =>
    rcases x with ⟨i,r⟩
    rcases y with ⟨k,s⟩
    change r = _ at hx
    change s = _ at hy
    subst r s
    rw [sub_self,zero_mul,zero_add]
    exact hrest i (hin _ a.visits_start) k a
  | of_succ j hj ih =>
    have he : ((↑(j+1 : ℕ):ℤ)*h) = x.2 + h := by rw [hx,Nat.cast_succ]; ring
    have hle := mul_le_mul_of_nonneg_right
      (Int.ofNat_le.mpr (show j+1 ≤ q from hj)) hh.le
    obtain ⟨r,hr,u,v,rfl⟩ := split_first_entrance (m := (↑(j+1:ℕ):ℤ)*h)
      a (by omega) (by omega)
    have hu : u.rowScore ω p b ≤ Z := by
      refine lowStarts_rowScore_le (hslabs j hj) u ?_ hx (hr.trans (by rw [he]))
      have h := stack_column hM (hin x (Path.visits_start _))
      rw [hx] at h
      exact h
    have hv : v.rowScore ω p b ≤ ((q:ℝ)-(↑(j+1:ℕ):ℝ))*Z + U := by
      refine ih v (by simp only [north]; omega) ?_
      rintro z ⟨l,r,rfl⟩
      exact hin z ⟨u.extendNorth.append l,r,(Path.append_assoc ..).symm⟩
    rw [Path.rowScore_append]
    exact (add_le_add hu hv).trans_eq (by rw [Nat.cast_succ]; ring)

end LPP.Slab
