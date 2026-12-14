module

public import LPP.Annulus.Tilt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Exponential moments at every fixed rate for large lags, p. 112 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Annulus
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open scoped Classical

open Real

variable {a ε χ B c D : ℝ}

theorem dyadic_large (he : 0 < ε) (B : ℝ) :
    ∀ᶠ l : ℕ in atTop, B ≤ ((2:ℝ)^(ε*l))^2 := by
  have hp : 1 < (2:ℝ)^ε := Real.one_lt_rpow (by norm_num) he
  filter_upwards [(tendsto_pow_atTop_atTop_of_one_lt hp).eventually
    (eventually_ge_atTop (max B 1))] with l hl
  rw [Real.rpow_mul_natCast (by norm_num : (0:ℝ) ≤ 2)]
  have hh := (le_max_right ..).trans hl
  nlinarith [(le_max_left ..).trans hl]

/-- The mesh cost is exponential in the lag. Each individual failure
probability is small enough to absorb that cost and any fixed linear rate. -/
theorem absorb (he : 0 < ε) (hχ : 0 < χ) (hc : 0 < c) (hD : 0 < D)
    (hB : 0 < B) (J a : ℝ) :
    ∀ᶠ l : ℕ in atTop,
      (B*((2:ℝ)^(J*l)*(2:ℝ)^(ε*l))) *
        (D * exp (-c * ((2:ℝ)^(ε*l))^χ)) ≤ exp (-a*l) := by
  let u := log 2*ε*χ/2
  have hu : 0 < u := by
    have := Real.log_pos (by norm_num : (1:ℝ)<2)
    unfold u
    positivity
  let K := |log B| + |log D| + log 2*(J+ε) + a
  filter_upwards [tendsto_natCast_atTop_atTop.eventually
    (eventually_ge_atTop (max (K/(c*u^2)) 1))] with l hl
  have ht : 1 ≤ (l:ℝ) := le_trans (le_max_right ..) hl
  have hk : K ≤ l*(c*u^2) := (div_le_iff₀ (by positivity)).mp ((le_max_left ..).trans hl)
  have hs : (u*l)^2 ≤ ((2:ℝ)^(ε*l))^χ := by
    rw [← Real.rpow_mul (by norm_num : (0:ℝ) ≤ 2), Real.rpow_def_of_pos (by norm_num : (0:ℝ)<2),
      show log 2 * (ε*l*χ) = u*l+u*l by unfold u; ring,Real.exp_add,← sq]
    apply pow_le_pow_left₀ (by positivity) _ 2
    linarith only [Real.add_one_le_exp (u*l)]
  have hh : K*l ≤ c*((2:ℝ)^(ε*l))^χ := by
    refine (mul_le_mul_of_nonneg_right hk (Nat.cast_nonneg _)).trans ?_
    convert mul_le_mul_of_nonneg_left hs hc.le using 1
    ring
  have hlog (x : ℝ) : log x ≤ |log x| *l :=
    (le_abs_self _).trans (le_mul_of_one_le_right (abs_nonneg _) ht)
  have htwo : (0:ℝ) < 2 := by norm_num
  rw [← Real.exp_log hB,← Real.exp_log hD, Real.rpow_def_of_pos htwo (J*l)]
  conv_lhs => lhs; rhs; rhs; rw [Real.rpow_def_of_pos htwo (ε*l)]
  rw [← Real.exp_add,← Real.exp_add,← Real.exp_add,← Real.exp_add,Real.exp_le_exp]
  unfold K at hh
  linarith only [hh,hlog B,hlog D]

end LPP.Annulus
