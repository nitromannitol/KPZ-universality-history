module

public import LPP.Growth.WidthRatioBasic
public import LPP.Growth.Subadd
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Uniform upper bound for the scale per unit height, p. 68

Cover N by pieces of height m, including the last partial piece.
The argument applies whenever N is at least half of m.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ} {m N : ℤ}

def slopeFactor : ℝ := 6 * (shortCost+2)

theorem slopeFactor_one : 1 ≤ slopeFactor := by
  unfold slopeFactor
  linarith only [shortCost_one]

theorem slopeFactor_pos : 0 < slopeFactor := zero_lt_one.trans_le slopeFactor_one

theorem costScale_le_of_le_twice (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hm : 0 < m) (hN : 0 < N) (h : m ≤ 2*N) :
    costScale μ p hN ≤ slopeFactor * ((N : ℝ) / m) * costScale μ p hm := by
  have hm' : 0 < (m : ℝ) := Int.cast_pos.mpr hm
  have hN' : 0 < (N : ℝ) := Int.cast_pos.mpr hN
  let k := ⌊(N : ℝ) / m⌋₊ + 1
  have hk : 0 < k := Nat.succ_pos _
  have hbig : N ≤ k*m := by
    have ht : (N : ℝ) / m < k := by
      simpa only [k, Nat.cast_add, Nat.cast_one] using Nat.lt_floor_add_one ((N : ℝ) / m)
    exact_mod_cast ((div_lt_iff₀ hm').mp ht).le
  have hsmall : (k : ℝ) ≤ 3 * ((N : ℝ) / m) := by
    have ht : 1 ≤ 2 * ((N : ℝ) / m) := by
      rw [← mul_div_assoc, le_div_iff₀ hm', one_mul]
      exact_mod_cast h
    simp only [k,Nat.cast_add,Nat.cast_one]
    linarith only [ht,Nat.floor_le (div_nonneg hN'.le hm'.le)]
  have hu := (lossScale_le_maxScale μ p hN (mul_pos (Int.natCast_pos.mpr hk) hm) hbig).trans
    (maxScale_mul hμ hp hm hk)
  have hb := (costScale_half_le_lossScale hμ hp hN).trans (hu.trans
    (mul_le_mul hsmall (maxScale_le_costScale hμ hp hm) (maxScale_pos hμ hp hm).le
      (by positivity)))
  unfold slopeFactor
  linarith only [hb]

theorem scaleSlope_le_of_le_twice (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hm : 0 < m) (hN : 0 < N) (h : m ≤ 2*N) :
    scaleSlope μ p hN ≤ slopeFactor * scaleSlope μ p hm := by
  rw [scaleSlope,scaleSlope,div_le_iff₀ (Int.cast_pos.mpr hN)]
  refine (costScale_le_of_le_twice hμ hp hm hN h).trans_eq ?_
  simp only [div_eq_mul_inv]
  ring

theorem scaleSlope_le (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hm : 0 < m) (hN : 0 < N) (h : m ≤ N) :
    scaleSlope μ p hN ≤ slopeFactor * scaleSlope μ p hm :=
  scaleSlope_le_of_le_twice hμ hp hm hN (by omega)

end LPP.Growth
