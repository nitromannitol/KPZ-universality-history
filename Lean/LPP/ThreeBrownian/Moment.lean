module

public import LPP.ThreeBrownian.Test
public import LPP.ThreeBrownian.Shift
public import LPP.ThreeBrownian.First
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Third-order cancellation for alternating tests under Gaussian translations -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ThreeBrownian

open Evolution TwoSided BrownianSupport

variable {W : ProbabilityMeasure Curve} {a b x t d ε : ℝ}

open scoped NNReal

def test (d q r : ℝ) (z : Trio ℝ) := alt d ((z.1.1+q,z.1.2+r),z.2)

theorem test_m (d q r : ℝ) : Measurable (test d q r) :=
  (continuous_alt d).measurable.comp (by fun_prop)

theorem test_i (d q r : ℝ) : Integrable (test d q r) (triple normal) :=
  bounded_int (test_m ..) (fun _ => abs_alt ..)

theorem test_zero {q r : ℝ} (h : q = 0 ∨ r = 0 ∨ q = r) (d : ℝ) :
    (∫ z,test d q r z ∂triple normal) = 0 := by
  suffices he : ∃ T : Trio ℝ → Trio ℝ, MeasurePreserving T (triple normal) (triple normal) ∧
      ∀ z, test d q r (T z) = -test d q r z by
    obtain ⟨T,ht,hT⟩ := he
    have h := mean_preserved ht (test_i d q r)
    simp_rw [hT] at h
    rw [integral_neg] at h
    linarith
  rcases h with rfl|rfl|rfl
  · refine ⟨lower,lower_preserving _,fun z => ?_⟩
    simpa only [test,lower,add_zero] using alt_lower d ((z.1.1,z.1.2+r),z.2)
  · refine ⟨upper,upper_preserving _,fun z => ?_⟩
    simpa only [test,upper,add_zero] using alt_upper d ((z.1.1+q,z.1.2),z.2)
  exact ⟨outer,outer_preserving _,fun z => alt_outer d ((z.1.1+q,z.1.2+q),z.2)⟩

def avg (d x y : ℝ) := ∫ z, alt d ((x,y),z) ∂normal

theorem measurable_avg (d : ℝ) : Measurable (Function.uncurry (avg d)) :=
  ((continuous_alt d).measurable.stronglyMeasurable.integral_prod_right'.measurable)

theorem abs_avg (d x y : ℝ) : |avg d x y| ≤ 1 := by
  refine (abs_integral_le_integral_abs).trans ?_
  have hi : Integrable (fun z => alt d ((x,y),z)) normal :=
    bounded_int ((continuous_alt _).measurable.comp (by fun_prop)) (fun _ => abs_alt ..)
  simpa using integral_mono hi.abs (integrable_const (1:ℝ)) (fun _ => abs_alt ..)

def row (d r x : ℝ) := ∫ y,avg d x (y+r) ∂normal

theorem row_m (d r : ℝ) : Measurable (row d r) :=
  (show Measurable (fun w : ℝ × ℝ => avg d w.1 (w.2+r)) from
    (measurable_avg d).comp (show Measurable (fun w : ℝ × ℝ => (w.1,w.2+r)) by fun_prop)
    ).stronglyMeasurable.integral_prod_right'.measurable

theorem abs_row (d r x : ℝ) : |row d r x| ≤ 1 := by
  have hm : Measurable (fun y => avg d x (y+r)) :=
    (measurable_avg d).comp (show Measurable (fun y => (x,y+r)) by fun_prop)
  refine (abs_integral_le_integral_abs).trans ?_
  simpa using integral_mono (bounded_int (P:=normal) hm (fun _ => abs_avg ..)).abs
    (integrable_const (1:ℝ)) (fun _ => abs_avg ..)

theorem row_i (d r q : ℝ) : Integrable (fun x => row d r (x+q)) normal :=
  bounded_int ((row_m d r).comp (show Measurable (fun x => x+q) by fun_prop))
    (fun _ => abs_row ..)

theorem row_mean (d r q : ℝ) :
    (∫ x,row d r (x+q) ∂normal) = ∫ z,test d q r z ∂triple normal := by
  rw [integral_prod _ (test_i d q r),integral_prod _ (test_i d q r).integral_prod_left]
  rfl

def second (d q x : ℝ) := row d q x + row d (-q) x - 2*row d 0 x

theorem second_m (d q : ℝ) : Measurable (second d q) :=
  ((row_m ..).add (row_m ..)).sub (measurable_const.mul (row_m ..))

theorem abs_second (d q x : ℝ) : |second d q x| ≤ 2*q^2 := by
  have hm : Measurable (avg d x) :=
    (measurable_avg d).comp (measurable_const.prodMk measurable_id)
  simpa only [second,row,add_zero,mul_one] using shift_second q hm (abs_avg d x)

theorem second_mean (d q r : ℝ) :
    (∫ x,second d q (x+r) ∂normal) =
      (∫ z,test d r q z ∂triple normal) + (∫ z,test d r (-q) z ∂triple normal) := by
  have hi : Integrable (fun x => row d q (x+r)+row d (-q) (x+r)) normal :=
    (row_i ..).add (row_i ..)
  have hj : Integrable (fun x => 2*row d 0 (x+r)) normal := (row_i ..).const_mul _
  unfold second
  rw [integral_sub hi hj,integral_add (row_i ..) (row_i ..),integral_const_mul,
    row_mean,row_mean,row_mean,test_zero (Or.inr (Or.inl rfl)),mul_zero,sub_zero]

theorem cubic {q : ℝ} (hq : |q| ≤ 2) (d : ℝ) :
    |∫ z,test d (-q) q z ∂triple normal| ≤ variation*|q| * (2*q^2) := by
  have hh := shift_first (q:=-q) (by rwa [abs_neg]) (second_m d q) (abs_second d q)
  have h0 := second_mean d q 0
  rw [test_zero (Or.inl rfl),test_zero (Or.inl rfl),zero_add] at h0
  simp only [add_zero] at h0
  rw [second_mean,test_zero (q:=-q) (r:=-q) (Or.inr (Or.inr rfl)),add_zero,h0,sub_zero,abs_neg q] at hh
  exact hh

end LPP.ThreeBrownian

