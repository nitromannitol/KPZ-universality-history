module
public import LPP.Support.TensorMarginal
import Mathlib.Tactic.Linarith

/-! Tensorization of the scalar Gaussian comparison over finite products. -/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set
open scoped Topology NNReal ENNReal

namespace LPP.Support.Interpolation

open Tensor

private theorem cons_affine {n : ℕ} (t u : ℝ) (z y : Fin n → ℝ) :
    (fun i => 2 * Fin.cons (α := fun _ => ℝ) t z i - Fin.cons (α := fun _ => ℝ) u y i) =
      Fin.cons (α := fun _ => ℝ) (2 * t - u) (fun i => 2 * z i - y i) := by
  funext i
  cases i using Fin.cases <;> simp

/-- The scalar bound tensorizes without any dependence on the dimension.
Keep the head coordinate fixed and absorb its squared distance into the
additive error in the induction hypothesis. -/
theorem ScalarComparison.tensor (hs : ScalarComparison) {n : ℕ}
    {ε : ℝ} (hε : 0 < ε) {f g h : (Fin n → ℝ) → ℝ} {b : ℝ}
    (hf : Continuous f) (hg : Continuous g) (hh : Continuous h)
    (hf' : ∀ x, f x ∈ Icc ε 1) (hg' : ∀ x, g x ∈ Icc ε 1) (hh' : ∀ x, h x ∈ Icc ε 1)
    (hbound : ∀ z y, 128 * (Real.log (g z) + Real.log (h y)) ≤
      Real.log (f (fun i => 2 * z i - y i)) + (∑ i, (z i - y i) ^ 2) + b) :
    128 * (Real.log (∫ z, g z ∂Measure.pi fun _ => gaussianReal 0 1) +
      Real.log (∫ y, h y ∂Measure.pi fun _ => gaussianReal 0 1)) ≤
      Real.log (∫ x, f x ∂Measure.pi fun _ => gaussianReal 0 1) + b := by
  induction n generalizing b with
  | zero =>
    have he : (fun i => 2 * (default : Fin 0 → ℝ) i - (default : Fin 0 → ℝ) i) = default :=
      Subsingleton.elim _ _
    have hb := hbound default default
    rw [he] at hb
    have hint (p : (Fin 0 → ℝ) → ℝ) :
        (∫ x, p x ∂joint 0) = p default := by
      calc
        _ = ∫ _x : Fin 0 → ℝ, p default ∂joint 0 :=
          integral_congr_ae (ae_of_all _ fun x => congrArg p (Subsingleton.elim x default))
        _ = _ := by simp
    rw [hint, hint, hint]
    simpa using hb
  | succ n ih =>
    rw [integral_eq_integral_marginal hε hg hg', integral_eq_integral_marginal hε hh hh',
      integral_eq_integral_marginal hε hf hf']
    refine hs hε (continuous_marginal hε hf hf') (continuous_marginal hε hg hg')
      (continuous_marginal hε hh hh') (marginal_mem hε hf hf') (marginal_mem hε hg hg')
      (marginal_mem hε hh hh') ?_
    intro t u
    rw [add_assoc _ ((t - u) ^ 2) b]
    refine ih (b := (t - u) ^ 2 + b)
      (continuous_slice hf (2 * t - u)) (continuous_slice hg t) (continuous_slice hh u)
      (slice_mem hf' _) (slice_mem hg' _) (slice_mem hh' _) ?_
    intro z y
    have hb := hbound (Fin.cons t z) (Fin.cons u y)
    rw [cons_affine, Fin.sum_univ_succ] at hb
    simp only [Fin.cons_zero, Fin.cons_succ] at hb
    unfold slice
    linarith only [hb]

end LPP.Support.Interpolation

