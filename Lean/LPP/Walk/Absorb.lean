module

public import LPP.Walk.Clean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Absorbing the change of starting position across one marked step -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory
open scoped Classical

open Real (log)

theorem log2_le (x : ℝ) : log 2 ≤ log (2+|x|) :=
  Real.log_le_log (by norm_num) (le_add_of_nonneg_right (abs_nonneg _))

theorem log_pos (x : ℝ) : 0 < log (2+|x|) :=
  (Real.log_pos (by norm_num : (1:ℝ) < 2)).trans_le (log2_le x)

/-- The extra cost is quadratic in the multiplier. -/
theorem log_shift {x y Z b D : ℝ} (hZ : 0 < Z) (hb : 0 < b) (h : |x-y| ≤ D) :
    Z * log (2+|y|) ≤ Z * log (2+|x|) + Z^2/b + b*D := by
  have hd := (abs_nonneg _).trans h
  have hh : (1+Z/b)*(1+b*D/Z) = 1+D+Z/b+b*D/Z := by field_simp; ring
  have ha : |y|-|x| ≤ D := by
    rw [abs_sub_comm] at h
    exact (abs_sub_abs_le_abs_sub y x).trans h
  have he : 2+|y| ≤ (2+|x|)*((1+Z/b)*(1+b*D/Z)) := by
    rw [hh]
    have hp := mul_nonneg (show 0 ≤ 2+|x| by positivity) (show 0 ≤ Z/b+b*D/Z by positivity)
    linarith only [ha,hd,hp,mul_nonneg (abs_nonneg x) hd]
  have hl := Real.log_le_log (by positivity) he
  rw [Real.log_mul (by positivity) (by positivity),Real.log_mul (by positivity) (by positivity)] at hl
  have hi := Real.log_le_sub_one_of_pos (show 0 < 1+Z/b by positivity)
  have hj := Real.log_le_sub_one_of_pos (show 0 < 1+b*D/Z by positivity)
  have hu : log (2+|y|) ≤ log (2+|x|) + Z/b + b*D/Z := by linarith only [hl,hi,hj]
  refine (mul_le_mul_of_nonneg_left hu hZ.le).trans_eq ?_
  field_simp

def loss (b Z δ : ℝ) := 2*Z + (Z^2/b + δ)/log 2

variable {x y e f g D E F b Z δ : ℝ}

theorem loss_ge (hb : 0 < b) (hZ : 0 < Z) (hδ : 0 ≤ δ) : Z ≤ loss b Z δ := by
  have hh : 0 < log 2 := Real.log_pos (by norm_num)
  unfold loss
  linarith only [hZ,show 0 ≤ (Z^2/b+δ)/log 2 by positivity]

theorem absorb (hb : 0 < b) (hZ : 0 < Z) (hδ : 0 ≤ δ) (hF : 0 ≤ F)
    (he : e ≤ Z * log (2+|x|) - 2*b*D)
    (hf : f + 2*b*E ≤ δ)
    (hg : g ≤ Z * log (2+|y|) - 2*b*F) (h : |x-y| ≤ D+E) :
    e+f+g ≤ loss b Z δ * log (2+|x|) - b*(D+E+F) := by
  have hh : 0 < log 2 := Real.log_pos (by norm_num)
  have hq : Z^2/b + δ ≤ ((Z^2/b + δ)/log 2) * log (2+|x|) :=
    (div_mul_cancel₀ _ hh.ne').symm.le.trans (mul_le_mul_of_nonneg_left (log2_le x) (by positivity))
  unfold loss
  linarith only [log_shift hZ hb h,he,hf,hg,hq,mul_nonneg hb.le hF]

theorem loss_small {M r : ℝ} (hb : 0 < b) (h : r ∈ Icc (0:ℝ) 1) :
    loss b (M*r) (M*r) ≤ loss b M M * r := by
  have hh : 0 < log 2 := Real.log_pos (by norm_num)
  have hr : r^2 ≤ r := by nlinarith [h.1,h.2]
  unfold loss
  rw [add_mul,div_mul_eq_mul_div,add_mul (M^2/b),div_mul_eq_mul_div,mul_pow]
  exact add_le_add (by exact le_of_eq (mul_assoc _ _ _).symm)
    (div_le_div_of_nonneg_right (add_le_add
      (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hr (sq_nonneg _)) hb.le)
      le_rfl) hh.le)

end LPP.Walk
