module

public import LPP.SeparationPosition.SegmentCutoff
public import LPP.SeparationPosition.Coarse
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The coarse bound implies the final annulus condition -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter

namespace LPP.SeparationPosition
open Frequency Layer SeparationLaw Stationary

variable {γ c : ℝ} {n r : ℕ}

theorem segment_radius (hγ : 0 < γ) (hn : 0 < n)
    (hr : (r:ℝ) ≤ γ*Nat.log 2 n/2) : (2:ℝ)^r ≤ (n:ℝ)^(γ/2) := by
  have he : (2:ℝ)^(Nat.log 2 n) ≤ n := by exact_mod_cast Nat.pow_log_le_self 2 hn.ne'
  apply le_trans _ (Real.rpow_le_rpow (by positivity) he (half_pos hγ).le)
  rw [← Real.rpow_natCast,← Real.rpow_natCast,← Real.rpow_mul (by norm_num : (0:ℝ) ≤ 2)]
  exact Real.rpow_le_rpow_of_exponent_le (by norm_num) (by linarith only [hr])

theorem segment_terminal (hγ : 0 < γ) (hc : 0 < c) :
    ∀ᶠ n : ℕ in atTop, ∀ r k τ : ℕ, (r:ℝ) ≤ γ*Nat.log 2 n/2 → τ < 8*2^k →
      4*((τ:ℝ)*(n:ℝ)^(-γ))*2^r < c*2^k := by
  have ht := (tendsto_rpow_atTop (half_pos hγ)).comp tendsto_natCast_atTop_atTop
  filter_upwards [eventually_gt_atTop (0:ℕ), ht.eventually (eventually_gt_atTop (32/c))]
    with n hn hu
  intro r k τ hr hτ
  have hu' : 32 < (n:ℝ)^(γ/2)*c := (div_lt_iff₀ hc).mp hu
  have hτ' : (τ:ℝ) ≤ 8*2^k := by exact_mod_cast hτ.le
  have h := segment_radius hγ hn hr
  calc
    _ ≤ 4*((8*2^k)*(n:ℝ)^(-γ))*(n:ℝ)^(γ/2) := by gcongr
    _ = 32*2^k/((n:ℝ)^(γ/2)) := by
      rw [mul_assoc, mul_assoc, ← Real.rpow_add (by positivity : 0 < (n:ℝ)),
        show -γ+γ/2 = -(γ/2) by ring, Real.rpow_neg (by positivity : 0 ≤ (n:ℝ))]
      ring
    _ < _ := by
      rw [div_lt_iff₀ (by positivity)]
      linarith only [mul_lt_mul_of_pos_right hu' (by positivity : (0:ℝ) < 2^k)]

end LPP.SeparationPosition
