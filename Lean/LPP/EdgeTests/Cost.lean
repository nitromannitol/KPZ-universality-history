module

public import LPP.EdgeTests.Low
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Absorption of the area of the Fourier inversion square -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.EdgeTests
open Landscape ParabolicBox Evolution HeightChange TwoSided
open StripLaw (Family)
open LocalChange (joint truncated)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r ε : ℝ} {hh : 0 < h} {S : Finset ℝ} {O : Finset ↥S} {x a b y : S}
    {Q : ProbabilityMeasure (Family S)}

variable {ψ : (↥O → ℝ) → ℂ} {C c A a₀ δ ξ ζ : ℝ}

theorem absorb_square (hr : 0 ≤ r) (hc : 0 < c) :
    Real.exp (-c*r) * r^2 ≤ (4/c)^2 * Real.exp (-(c/2)*r) := by
  have he : r ≤ 4/c * Real.exp (c*r/4) := by
    have hu := Real.add_one_le_exp (c*r/4)
    field_simp
    rw [mul_comm c r] at hu
    linarith
  refine (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hr he 2) (Real.exp_pos _).le).trans_eq ?_
  rw [mul_pow,sq (Real.exp _),← Real.exp_add,mul_left_comm,← Real.exp_add]
  congr 2
  ring

theorem absorb_cost {K k n : ℝ} (hK : 0 < K) (hk : 0 < k) (hr : 0 ≤ r) (hn : 1 ≤ n) :
    8*Real.exp (-(9/64)*r) + 8*Real.exp (-(9/64)*r) + 16*(n*(K*Real.exp (-k*r)))*(4*r)^2 ≤
      n * ((16+256*K*(4/k)^2) * Real.exp (-(min (9/64) (k/2))*r)) := by
  let u := min (9/64) (k/2)
  have h₁ := relax (show (0:ℝ) ≤ 16 by norm_num) (min_le_left (9/64) (k/2)) hr
  have h₂ := (absorb_square hr hk).trans (relax (sq_nonneg _) (min_le_right (9/64) (k/2)) hr)
  have hn' := zero_le_one.trans hn
  calc
    _ = 16*Real.exp (-(9/64)*r) + n*(256*K)*(Real.exp (-k*r)*r^2) := by ring
    _ ≤ n*(16*Real.exp (-u*r)) + n*(256*K)*((4/k)^2 * Real.exp (-u*r)) := by
      exact add_le_add (h₁.trans (le_mul_of_one_le_left (by positivity) hn))
        (mul_le_mul_of_nonneg_left h₂ (by positivity))
    _ = _ := by unfold u; ring

end LPP.EdgeTests
