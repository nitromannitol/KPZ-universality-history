module

public import LPP.TwoSided.Approximation
public import LPP.TwoSided.Moving
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Every continuous subsequential limit has the Brownian grid laws -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal NNReal

namespace LPP.TwoSided
open BrownianGrid
open GaussianMax (normal)
open RecoveryBox (Index)

variable {n N : ℕ} {L r : ℝ} {ν : ProbabilityMeasure C(ℝ,ℝ)}

variable {k : ℕ → ℕ}

theorem step_limit (hk : Tendsto k atTop atTop) (hL : 0 < L) :
    Tendsto (fun i => (⌊L⁻¹*(k i:ℝ)⌋₊:ℝ)/k i) atTop (𝓝 L⁻¹) :=
  (tendsto_nat_floor_mul_div_atTop (inv_nonneg.mpr hL.le)).comp
    (tendsto_natCast_atTop_atTop.comp hk)

theorem step_fits (hk : Tendsto k atTop atTop) (hL : 0 < L) (n : ℕ) :
    ∀ᶠ i in atTop, n*⌊L⁻¹*(k i:ℝ)⌋₊ ≤ (k i)^2 := by
  filter_upwards [(tendsto_natCast_atTop_atTop.comp hk).eventually
    (eventually_ge_atTop ((n:ℝ)*L⁻¹))] with i hi
  have he : (n:ℝ) * ⌊L⁻¹*(k i:ℝ)⌋₊ ≤ (k i:ℝ)^2 := by
    refine (mul_le_mul_of_nonneg_left (Nat.floor_le (by positivity : 0 ≤ L⁻¹*(k i:ℝ)))
      (Nat.cast_nonneg _)).trans ?_
    rw [← mul_assoc,pow_two]
    exact mul_le_mul_of_nonneg_right hi (by positivity)
  exact_mod_cast he

theorem brownian_of_limit (hk : Tendsto k atTop atTop)
    (hν : Tendsto (fun i => approx (k i)) atTop (𝓝 ν)) : IsBrownian ν := by
  intro L hL n
  have h₁ := moving_test hν (step_limit hk hL) (continuous_observe n)
  have h₂ := moving_test (P:=fun _ => gaussian n) (Q:=gaussian n) tendsto_const_nhds
    (step_limit hk hL) (continuous_scaled n)
  have he := tendsto_nhds_unique_of_eventuallyEq h₁ h₂ (by
    filter_upwards [hk.eventually (eventually_gt_atTop 0),step_fits hk hL n] with i hi h
    exact observe_approx hi h)
  have hg : (fun w => observe n (w,L⁻¹)) = grid L n := by
    funext w i
    rw [observe,grid,div_eq_inv_mul]
  have hw : (fun x => scaled n (x,L⁻¹)) = walk L n := by
    funext x i
    rw [scaled,walk,Real.sqrt_inv,div_eq_inv_mul]
  rw [hg,hw] at he
  exact congrArg ProbabilityMeasure.toMeasure he

end LPP.TwoSided
