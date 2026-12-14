module

public import LPP.Burke.Rows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Reconstruction from a constant and the increments of a two-sided walk -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile

def inc (f : Row) : Row := fun i => f i - f (i-1)

def walk (x : Row) : Row := fun i =>
  (∑ j ∈ Finset.Ioc 0 i, x j) - (∑ j ∈ Finset.Ioc i 0, x j)

def anchored (a : ℝ) (x : Row) : Row := fun i => a + walk x i

@[fun_prop] theorem measurable_inc : Measurable inc := by unfold inc; fun_prop

@[fun_prop] theorem measurable_walk : Measurable walk := by
  refine Measurable.of_eval fun i => ?_
  unfold walk
  fun_prop

@[fun_prop] theorem measurable_anchored :
    Measurable (fun z : ℝ × Row => anchored z.1 z.2) := by
  unfold anchored
  fun_prop

@[simp] theorem walk_zero (x : Row) : walk x 0 = 0 := by simp [walk]

@[simp] theorem anchored_zero (a : ℝ) (x : Row) : anchored a x 0 = a := by simp [anchored]

theorem inc_walk (x : Row) : inc (walk x) = x := by
  ext i
  unfold inc walk
  rcases le_or_gt i 0 with h|h
  · have he : Finset.Ioc (i-1) 0 = insert i (Finset.Ioc i 0) := by
      ext j
      simp only [Finset.mem_insert,Finset.mem_Ioc]
      omega
    rw [Finset.Ioc_eq_empty_of_le h,Finset.Ioc_eq_empty_of_le (show i-1 ≤ 0 by omega),
      he,Finset.sum_insert (by simp)]
    ring
  · have he : Finset.Ioc 0 i = insert i (Finset.Ioc 0 (i-1)) := by
      ext j
      simp only [Finset.mem_insert,Finset.mem_Ioc]
      omega
    rw [Finset.Ioc_eq_empty_of_le h.le,Finset.Ioc_eq_empty_of_le (show 0 ≤ i-1 by omega),
      he,Finset.sum_insert (by simp)]
    ring

theorem inc_anchored (a : ℝ) (x : Row) : inc (anchored a x) = x := by
  ext i
  simpa [inc,anchored] using congrFun (inc_walk x) i

theorem eq_of_inc {f g : Row} (h₀ : f 0 = g 0) (h : inc f = inc g) : f = g := by
  ext i
  induction i using Int.induction_on with
  | zero => exact h₀
  | succ i ih =>
    have hh := congrFun h ((i:ℤ)+1)
    simp only [inc,add_sub_cancel_right,ih] at hh
    linarith
  | pred i ih =>
    have hh := congrFun h (-(i:ℤ))
    simp only [inc,ih] at hh
    linarith

@[simp] theorem reconstruct (f : Row) : anchored (f 0) (inc f) = f :=
  eq_of_inc (anchored_zero ..) (inc_anchored ..)

end LPP.Burke
