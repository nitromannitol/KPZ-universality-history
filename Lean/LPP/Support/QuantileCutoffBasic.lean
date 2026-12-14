module

public import LPP.Support.QuantileGaussian
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Two-sided Gaussian tails and the probability of leaving a box -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set

namespace LPP.Support

theorem gaussian_abs_tail {R : ℝ} (hR : 0 ≤ R) :
    (gaussianReal 0 1).real {x | R ≤ |x|} ≤ 2 * Real.exp (-(R^2)/2) := by
  have hi := measure_ge_le_exp_mul_mgf (μ := gaussianReal 0 1) (X := id) R hR
    (integrable_exp_mul_gaussianReal _)
  have lo := measure_le_le_exp_mul_mgf (μ := gaussianReal 0 1) (X := id) (-R)
    (neg_nonpos.mpr hR) (integrable_exp_mul_gaussianReal _)
  rw [mgf_id_gaussianReal, ← Real.exp_add] at hi lo
  have he : {x : ℝ | R ≤ |x|} = {x | R ≤ id x} ∪ {x | id x ≤ -R} := by
    ext x
    simp only [mem_ofPred,mem_union,id_eq,le_abs]
    exact or_congr Iff.rfl (by constructor <;> intro <;> linarith)
  rw [he]
  refine (measureReal_union_le _ _).trans ((add_le_add hi lo).trans_eq ?_)
  norm_num
  ring_nf

theorem gaussian_box_tail (n : ℕ) {R : ℝ} (hR : 0 ≤ R) :
    (Measure.pi (fun _ : Fin n => gaussianReal 0 1)).real {x | ∃ i, R ≤ |x i|} ≤
      n * (2 * Real.exp (-(R^2)/2)) := by
  let E (i : Fin n) := (Function.eval i : (Fin n → ℝ) → ℝ) ⁻¹' {x | R ≤ |x|}
  have he : {x : Fin n → ℝ | ∃ i, R ≤ |x i|} = ⋃ i, E i := by
    ext x
    rw [mem_iUnion]
    rfl
  have hm : MeasurableSet {x : ℝ | R ≤ |x|} :=
    measurableSet_le measurable_const (continuous_id'.abs.measurable)
  have hp (i : Fin n) :
      (Measure.pi (fun _ : Fin n => gaussianReal 0 1)).real (E i) ≤
        2 * Real.exp (-(R^2)/2) :=
    ((measurePreserving_eval (fun _ : Fin n => gaussianReal 0 1) i).measureReal_preimage
      hm.nullMeasurableSet).le.trans (gaussian_abs_tail hR)
  rw [he]
  exact (measureReal_iUnion_fintype_le E).trans
    ((Finset.sum_le_sum fun i _ => hp i).trans_eq (by simp))

end LPP.Support
