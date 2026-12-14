module

public import LPP.Profile.GreenOutput
import Mathlib.Tactic.Linarith

/-!
# A one-dimensional slice of the Green identity

For an output which is the maximum of a constant and two affine terms,
integrate the derivative of the test up to the switch between terms.
The correction at this switch is the same in both coordinate orders.
-/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set Topology
open scoped NNReal Interval

namespace LPP.Profile

theorem du_roof (r p q u v : ℝ) :
    du (roof r p q) (u,v) = if r < u+p ∧ v+q < u+p then 1 else 0 := by
  simp only [du, roof]
  simp_rw [max_comm (_ + p) (v+q), ← max_assoc]
  simp only [deriv_clipped, max_lt_iff]

theorem dv_roof (r p q u v : ℝ) :
    dv (roof r p q) (u,v) = if r < v+q ∧ u+p < v+q then 1 else 0 := by
  simp only [dv, roof, ← max_assoc, deriv_clipped, max_lt_iff]

namespace Green

variable {L : ℝ≥0} {f : ℝ → ℝ} {F : ℝ × ℝ → ℝ} {a b c d : ℝ}

theorem cut_integral (hf : LipschitzWith L f) (hcd : c ≤ d) (k : ℝ) :
    (∫ v in c..d, if v < k then deriv f v else 0) =
      (if d < k then f d else 0) - (if c < k then f c else 0)
        + (if k ∈ Ioc c d then f k else 0) := by
  have hft (a b : ℝ) : (∫ t in a..b, deriv f t) = f b - f a :=
    hf.lipschitzOnWith.absolutelyContinuousOnInterval.integral_deriv_eq_sub
  by_cases h : c < k
  · by_cases hk : d < k
    · simp only [ite_eq_left h, ite_eq_left hk, mem_Ioc, not_le.mpr hk, and_false, ite_false, add_zero]
      refine Eq.trans (intervalIntegral.integral_congr_uIoo ?_) (hft c d)
      rw [uIoo_of_le hcd]
      intro v hv
      exact ite_eq_left (hv.2.trans hk)
    · have hkd := le_of_not_gt hk
      simp only [ite_eq_left h, ite_eq_right hk, ite_eq_left (show k ∈ Ioc c d from ⟨h,hkd⟩)]
      let g (v : ℝ) := if v < k then deriv f v else 0
      have hi (s t : ℝ) : IntervalIntegrable g volume s t := by
        have hd := (hf.lipschitzOnWith.absolutelyContinuousOnInterval :
          AbsolutelyContinuousOnInterval f s t).intervalIntegrable_deriv
        rw [intervalIntegrable_iff] at *
        exact hd.indicator measurableSet_Iio
      have h₁ : (∫ v in c..k, g v) = f k - f c := by
        refine Eq.trans (intervalIntegral.integral_congr_uIoo ?_) (hft c k)
        rw [uIoo_of_le h.le]
        intro v hv
        exact ite_eq_left hv.2
      have h₂ : (∫ v in k..d, g v) = 0 := by
        refine Eq.trans (intervalIntegral.integral_congr_uIoo (g := fun _ => (0:ℝ)) ?_) (by simp)
        rw [uIoo_of_le hkd]
        intro v hv
        exact ite_eq_right (not_lt.mpr hv.1.le)
      rw [← intervalIntegral.integral_add_adjacent_intervals (hi c k) (hi k d), h₁, h₂]
      ring
  · simp only [ite_eq_right (not_lt.mpr (le_trans (not_lt.mp h) hcd)),
      mem_Ioc, h, false_and, ite_false, sub_zero, add_zero]
    refine Eq.trans (intervalIntegral.integral_congr_uIoo (g := fun _ => (0:ℝ)) ?_) (by simp)
    rw [uIoo_of_le hcd]
    intro v hv
    exact ite_eq_right (not_lt.mpr ((not_lt.mp h).trans hv.1.le))

def diagonal (F : ℝ × ℝ → ℝ) (r p q c d : ℝ) (t : ℝ) :=
  (Ioc (c+q) (d+q) ∩ Ioi r).indicator (fun s => F (s-p,s-q)) t

theorem diagonal_integrable (hf : Continuous F) (r p q c d : ℝ) :
    Integrable (diagonal F r p q c d) := by
  have hc : Continuous (fun t => F (t-p,t-q)) := hf.comp (by fun_prop)
  exact (hc.continuousOn.integrableOn_Icc.mono_set
    (inter_subset_left.trans Ioc_subset_Icc_self)).integrable_indicator
      (measurableSet_Ioc.inter measurableSet_Ioi)

theorem slice_formula (hf : LipschitzWith L F) (hcd : c ≤ d) (r p q u : ℝ) :
    (∫ v in c..d, dv F (u,v) * du (roof r p q) (u,v)) =
      F (u,d) * du (roof r p q) (u,d) - F (u,c) * du (roof r p q) (u,c) +
        diagonal F r p q c d (u+p) := by
  have he := cut_integral (lipschitz_vertical hf u) hcd (u+p-q)
  by_cases h : r < u+p
  · simp only [dv, du_roof, h, true_and, ← lt_sub_iff_add_lt, mul_ite, mul_one, mul_zero,
      diagonal, indicator, mem_inter_iff, mem_Ioc, mem_Ioi, and_true, add_sub_cancel_right]
    simpa only [mem_Ioc, sub_le_iff_le_add] using he
  · simp only [du_roof, h, false_and, ite_false, mul_zero, intervalIntegral.integral_zero,
      sub_zero, diagonal, indicator, mem_inter_iff, mem_Ioi, and_false, add_zero]

end Green
end LPP.Profile
