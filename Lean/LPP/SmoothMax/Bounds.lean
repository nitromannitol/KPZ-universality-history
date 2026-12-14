module

public import LPP.SmoothMax.Derivative
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Dimension-free derivative bounds for the smooth maximum, p. 136 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.SmoothMax
open Profile (testPartial)

variable {ι : Type*} [Fintype ι] {s t : ℝ}

variable [DecidableEq ι]

theorem partial_U_bound (hs : 0 < s) (u : ι → ℝ) (a : ι) (y : ι → ℝ) :
    |testPartial (U s u) a y| ≤ 1 := by
  rw [partial_U hs,abs_of_nonneg (π_mem s u a y).1]
  exact (π_mem s u a y).2

theorem π_gap (s : ℝ) (u : ι → ℝ) (a b : ι) (y : ι → ℝ) :
    |(if a = b then 1 else 0) - π s u b y| ≤ 1 := by
  have h := π_mem s u b y
  rw [abs_le]
  split <;> constructor <;> linarith only [h.1,h.2]

theorem partial_π_bound (hs : 0 < s) (u : ι → ℝ) (a b : ι) (y : ι → ℝ) :
    |testPartial (π s u a) b y| ≤ s := by
  rw [partial_π,abs_mul,abs_mul,abs_of_pos hs,abs_of_nonneg (π_mem s u a y).1]
  exact (mul_le_of_le_one_right (mul_nonneg hs.le (π_mem s u a y).1) (π_gap s u a b y)).trans
    (mul_le_of_le_one_right hs.le (π_mem s u a y).2)

theorem partial_partial_π_bound (hs : 0 < s) (u : ι → ℝ) (a b c : ι) (y : ι → ℝ) :
    |testPartial (testPartial (π s u a) b) c y| ≤ 2*s^2 := by
  rw [partial_partial_π,two_mul,sq]
  refine (abs_sub _ _).trans (add_le_add ?_ ?_)
  · rw [abs_mul,abs_mul,abs_of_pos hs]
    exact (mul_le_of_le_one_right (by positivity) (π_gap s u a b y)).trans
      (mul_le_mul_of_nonneg_left (partial_π_bound hs u a c y) hs.le)
  rw [abs_mul,abs_mul,abs_of_pos hs,abs_of_nonneg (π_mem s u a y).1]
  exact mul_le_mul (mul_le_of_le_one_right hs.le (π_mem s u a y).2)
    (partial_π_bound hs u b c y) (abs_nonneg _) hs.le

theorem partial_partial_U_bound (hs : 0 < s) (u : ι → ℝ) (a b : ι) (y : ι → ℝ) :
    |testPartial (testPartial (U s u) a) b y| ≤ s := by
  rw [funext (partial_U hs u a)]
  exact partial_π_bound hs u a b y

theorem partial_third_U_bound (hs : 0 < s) (u : ι → ℝ) (a b c : ι) (y : ι → ℝ) :
    |testPartial (testPartial (testPartial (U s u) a) b) c y| ≤ 2*s^2 := by
  rw [funext (partial_U hs u a)]
  exact partial_partial_π_bound hs u a b c y

end LPP.SmoothMax
