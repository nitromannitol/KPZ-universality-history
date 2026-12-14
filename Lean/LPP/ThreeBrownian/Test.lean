module

public import LPP.ThreeBrownian.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A bounded alternating terminal test for three paths -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ThreeBrownian

open Evolution TwoSided BrownianSupport

variable {W : ProbabilityMeasure Curve} {a b x t d ε : ℝ}

def cut (d x : ℝ) := max (-1) (min 1 (x/d))

theorem cut_neg (d x : ℝ) : cut d (-x) = -cut d x := by
  unfold cut
  rw [neg_div]
  simp only [max_def,min_def]
  split_ifs <;> linarith

theorem cut_unit (hd : 0 < d) (hx : d ≤ x) : cut d x = 1 := by
  rw [cut,min_eq_left ((one_le_div hd).mpr hx),max_eq_right (by norm_num)]

theorem cut_nonneg (hd : 0 < d) (hx : 0 ≤ x) : 0 ≤ cut d x :=
  le_max_of_le_right (le_min zero_le_one (div_nonneg hx hd.le))

theorem cut_abs (d x : ℝ) : |cut d x| ≤ 1 :=
  abs_le.mpr ⟨le_max_left ..,max_le (by norm_num) (min_le_left ..)⟩

theorem cut_diff {y r : ℝ} (hd : 0 < d) (h : |x-y| ≤ r*d) :
    |cut d x - cut d y| ≤ r := by
  have hh : |x/d-y/d| ≤ r := by
    rw [← sub_div,abs_div,abs_of_pos hd]
    exact (div_le_iff₀ hd).mpr h
  have hr := (abs_nonneg _).trans hh
  refine (abs_max_sub_max_le_max _ _ _ _).trans (max_le (by simpa using hr) ?_)
  exact (abs_min_sub_min_le_max _ _ _ _).trans (max_le (by simpa using hr) hh)

def alt (d : ℝ) (z : Trio ℝ) :=
  cut d (z.2-z.1.1) * cut d (z.1.2-z.2) * cut d (z.1.2-z.1.1)

theorem continuous_alt (d : ℝ) : Continuous (alt d) := by unfold alt cut; fun_prop

theorem abs_prod {a b : ℝ} (ha : |a| ≤ 1) (hb : |b| ≤ 1) : |a*b| ≤ 1 := by
  rw [abs_mul]
  exact (mul_le_of_le_one_right (abs_nonneg _) hb).trans ha

theorem abs_alt (d : ℝ) (z : Trio ℝ) : |alt d z| ≤ 1 := by
  exact abs_prod (abs_prod (cut_abs ..) (cut_abs ..)) (cut_abs ..)

theorem alt_nonneg {z : Trio ℝ} (hd : 0 < d) (h : z.1.1 ≤ z.2) (k : z.2 ≤ z.1.2) :
    0 ≤ alt d z :=
  mul_nonneg (mul_nonneg (cut_nonneg hd (sub_nonneg.mpr h))
    (cut_nonneg hd (sub_nonneg.mpr k))) (cut_nonneg hd (sub_nonneg.mpr (h.trans k)))

theorem alt_one {z : Trio ℝ} (hd : 0 < d) (h : d ≤ z.2-z.1.1) (k : d ≤ z.1.2-z.2) :
    alt d z = 1 := by
  rw [alt,cut_unit hd h,cut_unit hd k,cut_unit hd (show d ≤ z.1.2-z.1.1 by linarith),one_mul,one_mul]

theorem alt_lower (d : ℝ) (z : Trio ℝ) : alt d (lower z) = -alt d z := by
  simp only [alt,lower,← neg_sub z.2 z.1.1,cut_neg]
  ring

theorem alt_upper (d : ℝ) (z : Trio ℝ) : alt d (upper z) = -alt d z := by
  simp only [alt,upper,← neg_sub z.1.2 z.2,cut_neg]
  ring

theorem alt_outer (d : ℝ) (z : Trio ℝ) : alt d (outer z) = -alt d z := by
  change alt d (lower (upper (lower z))) = _
  rw [alt_lower,alt_upper,alt_lower,neg_neg]

theorem diff_prod {a b u v : ℝ} (hb : |b| ≤ 1) (hu : |u| ≤ 1) :
    |a*b-u*v| ≤ |a-u| + |b-v| := by
  rw [show a*b-u*v = (a-u)*b+u*(b-v) by ring]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,abs_mul]
  exact add_le_add (mul_le_of_le_one_right (abs_nonneg _) hb)
    (mul_le_of_le_one_left (abs_nonneg _) hu)

theorem alt_diff {z u : Trio ℝ} (hd : 0 < d)
    (h₁ : |z.1.1-u.1.1| ≤ ε*d) (h₂ : |z.1.2-u.1.2| ≤ ε*d)
    (h₃ : |z.2-u.2| ≤ ε*d) : |alt d z - alt d u| ≤ 6*ε := by
  have hh : ∀ a b c e : ℝ, |a-c| ≤ ε*d → |b-e| ≤ ε*d →
      |cut d (a-b)-cut d (c-e)| ≤ 2*ε := by
    intro a b c e ha hb
    apply cut_diff hd
    rw [show a-b-(c-e) = (a-c) + -(b-e) by ring]
    refine (abs_add_le ..).trans ?_
    rw [abs_neg]
    linarith
  unfold alt
  refine (diff_prod (cut_abs ..) (abs_prod (cut_abs ..) (cut_abs ..))).trans ?_
  refine (add_le_add (diff_prod (cut_abs ..) (cut_abs ..)) (hh _ _ _ _ h₂ h₁)).trans ?_
  linarith only [hh _ _ _ _ h₃ h₁,hh _ _ _ _ h₂ h₃]

end LPP.ThreeBrownian

