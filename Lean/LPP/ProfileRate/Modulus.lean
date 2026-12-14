module

public import LPP.ProfileRate.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Choice of the distance for the slope modulus -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal

namespace LPP.ReportRatio
open Profile Stationary Shape Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {R ρ C v c A B d : ℝ}

theorem modulus_distance {e : ℝ} (he : e ∈ Ioc (0:ℝ) 1) (hρ : ρ ∈ Ioo (0:ℝ) (1/4)) :
    ∃ k : ℕ, 1 ≤ k ∧ (k:ℝ)^(-ρ) ≤ e^(ρ/2) ∧ e*k ≤ 2*e^(ρ/2) ∧ 1/(k:ℝ) ≤ e^(ρ/2) := by
  let t := e^(-(1/2:ℝ))
  let k := ⌈t⌉₊
  have ht : 1 ≤ t := Real.one_le_rpow_of_pos_of_le_one_of_nonpos he.1 he.2 (by norm_num)
  have htk : t ≤ k := Nat.le_ceil _
  have hk : 1 ≤ (k:ℝ) := ht.trans htk
  have hkt : (k:ℝ) < t+1 := Nat.ceil_lt_add_one (zero_le_one.trans ht)
  have hkρ : (k:ℝ)^(-ρ) ≤ e^(ρ/2) := by
    refine (Real.rpow_le_rpow_of_nonpos (zero_lt_one.trans_le ht) htk (neg_nonpos.mpr hρ.1.le)).trans_eq ?_
    unfold t
    rw [← Real.rpow_mul he.1.le]
    congr 1
    ring
  refine ⟨k,by exact_mod_cast hk,hkρ,?_,?_⟩
  · calc
      e*k ≤ e*(2*t) := mul_le_mul_of_nonneg_left (by linarith only [hkt,ht]) he.1.le
      _ = 2*e^(-(1/2:ℝ)+1) := by rw [Real.rpow_add_one he.1.ne']; unfold t; ring
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow_of_exponent_ge he.1 he.2 (by linarith only [hρ.2])) zero_le_two
  rw [one_div,← Real.rpow_neg_one]
  exact (Real.rpow_le_rpow_of_exponent_le hk (by linarith only [hρ.2] : (-1:ℝ) ≤ -ρ)).trans hkρ


end LPP.ReportRatio
