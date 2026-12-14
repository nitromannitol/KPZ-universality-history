module

public import LPP.Switching.Tests
public import LPP.Switching.Construction
public import LPP.EdgeTests.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Summing the exceptional events and the cost of all switches, p. 164 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.Switching
open Landscape ParabolicBox Evolution HeightChange TwoSided EdgeTests
open StripLaw (Family)
open LocalChange (joint)

variable {h r ε a b Δ C c : ℝ} {hh : 0 < h} {S O : Finset ℝ}
    {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {Q Q' : ProbabilityMeasure (Family S)}

def cost (a b : ℝ) (O : Finset ℝ) := (b-a+2)^2 * (O.card + 3*(b-a+2))

theorem cost_bounds (N : ℕ)
    (hn : (N:ℝ) ≤ b-a+1) (hs : (S.card:ℝ) ≤ O.card + 3*(b-a+2)) :
    (S.card:ℝ) ≤ cost a b O ∧ ((N:ℝ)+1)^2 * S.card ≤ cost a b O := by
  have hb : ((N:ℝ)+1)^2 * S.card ≤ cost a b O := by
    exact mul_le_mul (pow_le_pow_left₀ (by positivity) (by linarith) 2) hs
      (by positivity) (sq_nonneg _)
  exact ⟨(le_mul_of_one_le_left (by positivity) (one_le_pow₀ (by simp))).trans hb,hb⟩

theorem combine {X Y Z T n q D A B K α β k : ℝ}
    (hr : 0 ≤ r) (hn : 0 ≤ n) (hn' : n ≤ D) (_hq : 0 ≤ q) (hq' : q ≤ D)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hK : 0 ≤ K)
    (hx : |Y-X| ≤ n * (A*Real.exp (-α*r)))
    (hy : |Y-Z| ≤ q * (K*Real.exp (-k*r)))
    (hz : |Z-T| ≤ n * (B*Real.exp (-β*r))) :
    |X-T| ≤ D * ((A+K+B)*Real.exp (-(min (min α k) β)*r)) := by
  let m := min (min α k) β
  have ha : m ≤ α := (min_le_left ..).trans (min_le_left ..)
  have hk : m ≤ k := (min_le_left ..).trans (min_le_right ..)
  have hb : m ≤ β := min_le_right ..
  have hd := hn.trans hn'
  rw [abs_sub_comm] at hx
  refine (abs_sub_le X Z T).trans ((add_le_add (abs_sub_le X Y Z) le_rfl).trans ?_)
  simp only [add_mul,mul_add]
  exact add_le_add (add_le_add
    (hx.trans (mul_le_mul hn' (relax hA ha hr) (by positivity) hd))
    (hy.trans (mul_le_mul hq' (relax hK hk hr) (by positivity) hd)))
    (hz.trans (mul_le_mul hn' (relax hB hb hr) (by positivity) hd))

end LPP.Switching
