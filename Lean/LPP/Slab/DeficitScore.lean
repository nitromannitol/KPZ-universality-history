module

public import LPP.Slab.DeficitTilt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Deterministic score changes on a slab under a tilt, pp. 76–77 -/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Slab
open Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p b x D : ℝ} {H i j : ℤ}

/-- Express the score gain from p to b directly by the two shape deficits.
The identity holds for every path with the prescribed endpoints. -/
theorem rowScore_deficit_change (μ : Measure ℝ) [IsProbabilityMeasure μ] (p b : ℝ)
    (hH : 0 < H) (ω : Site → ℝ) (a : Path (i,0) (j,H-1)) :
    a.rowScore ω b (price μ b) - a.rowScore ω p (price μ p) =
      H * (deficit μ p (((j:ℝ)-i)/H) - deficit μ b (((j:ℝ)-i)/H)) := by
  have h : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  simp only [Path.rowScore,deficit,Int.cast_zero,Int.cast_sub,Int.cast_one,sub_add_cancel,
    sub_zero]
  field_simp
  ring

theorem endpointValue_deficit_change (μ : Measure ℝ) [IsProbabilityMeasure μ] (p b : ℝ)
    (hH : 0 < H) (ω : Site → ℝ) (hij : i ≤ j) :
    endpointValue ω b (price μ b) hH hij - endpointValue ω p (price μ p) hH hij =
      H * (deficit μ p (((j:ℝ)-i)/H) - deficit μ b (((j:ℝ)-i)/H)) := by
  have h : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  simp only [endpointValue,rowValue,deficit,Int.cast_zero,Int.cast_sub,Int.cast_one,
    sub_add_cancel,sub_zero]
  field_simp
  ring

/-- Cost of switching back at the minimizing displacement of the tilted label.
The bound is uniform over the realized weights. -/
theorem tilt_firstMin (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hx : 0 < x) (hmid : b = (p + deriv (crossSection μ) x)/2)
    (hH : 0 < H) (hd : H * deficit μ p x ≤ D * costScale μ p hH) (ω : Site → ℝ) :
    let j := firstMin μ b hH
    |endpointValue ω p (price μ p) hH (Int.natCast_nonneg j) -
      endpointValue ω b (price μ b) hH (Int.natCast_nonneg j)| ≤
      costScale μ b hH + 2*D * costScale μ p hH := by
  intro j
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hb := mean_lt_tilt hμ hp hx hmid
  have hj : (H:ℝ) * deficit μ b ((j:ℝ)/H) ≤ costScale μ b hH := by
    have h := (cost_deficit hμ hb hH (Int.natCast_nonneg j)).2
    rw [Int.cast_natCast] at h
    exact h.trans ((firstMin_spec hμ hb hH).le.trans (minCost_le_scale hμ hb hH))
  rw [abs_sub_comm,endpointValue_deficit_change,Int.cast_zero,Int.cast_natCast,sub_zero,
    abs_mul,abs_of_pos hH']
  refine (mul_le_mul_of_nonneg_left (tilt_transfer hμ hp hx hmid
    (div_nonneg (Nat.cast_nonneg j) hH'.le)) hH'.le).trans ?_
  linarith only [hj,hd]

end LPP.Slab
