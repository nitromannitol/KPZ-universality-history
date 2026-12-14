module

public import LPP.ReportRatio.Upper
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Uniform cutoff on all the fine scales -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportRatio
open ReportGrid ReportLaw ReportAges Reports Refinements Stationary
open SeparationLaw (Sample)
open Profile (Realization)
open ReportMarks (Data)

variable {C ζ : ℝ} {n i : ℕ}

theorem fine_time (hn : 0 < n) (hz : 0 < ζ)
    (hi : (i:ℝ) ≤ 9*ζ/5*Nat.log 2 n) :
    (2:ℝ)^i ≤ (n:ℝ)^(9*ζ/5) := by
  have hh : (2:ℝ)^Nat.log 2 n ≤ n := by exact_mod_cast Nat.pow_log_le_self 2 hn.ne'
  refine le_trans ?_ (Real.rpow_le_rpow (by positivity) hh (by positivity))
  rw [← Real.rpow_natCast_mul (by norm_num),← Real.rpow_natCast]
  exact Real.rpow_le_rpow_of_exponent_le (by norm_num) (hi.trans_eq (mul_comm ..))

theorem fine_cubic (hz : 0 < ζ) :
    ∀ᶠ n : ℕ in atTop, ∀ i : ℕ, (i:ℝ) ≤ 9*ζ/5*Nat.log 2 n →
      C * ((2:ℝ)^i)^3 ≤ (n:ℝ)^(6*ζ) := by
  have hu := (tendsto_rpow_atTop (by positivity : 0 < 3*ζ/5)).comp
    (tendsto_natCast_atTop_atTop (R:=ℝ))
  filter_upwards [hu.eventually (eventually_ge_atTop C),eventually_gt_atTop 0] with n h hn i hi
  change C ≤ (n:ℝ)^(3*ζ/5) at h
  refine (mul_le_mul h (pow_le_pow_left₀ (by positivity) (fine_time hn hz hi) 3)
    (by positivity) (by positivity)).trans_eq ?_
  rw [← Real.rpow_mul_natCast (by positivity),← Real.rpow_add (by positivity)]
  congr 1
  norm_num
  ring

end LPP.ReportRatio
