module
public import LPP.Support.TensorBasic

/-! Removing all but the first normal coordinate of a bounded continuous function. -/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set
open scoped Topology NNReal ENNReal

namespace LPP.Support.Interpolation

namespace Tensor

variable {n : ℕ} {ε : ℝ} {f : (Fin (n + 1) → ℝ) → ℝ}

abbrev joint (n : ℕ) : Measure (Fin n → ℝ) :=
  Measure.pi fun _ => gaussianReal 0 1

def slice (f : (Fin (n + 1) → ℝ) → ℝ) (t : ℝ) (x : Fin n → ℝ) : ℝ :=
  f (Fin.cons t x)

def marginal (f : (Fin (n + 1) → ℝ) → ℝ) (t : ℝ) : ℝ :=
  ∫ x, slice f t x ∂joint n

theorem continuous_slice (hf : Continuous f) (t : ℝ) : Continuous (slice f t) :=
  hf.comp (continuous_const.finCons (n := n) (A := fun _ => ℝ) continuous_id)

theorem slice_mem (h : ∀ x, f x ∈ Icc ε 1) (t : ℝ) (x : Fin n → ℝ) :
    slice f t x ∈ Icc ε 1 :=
  h (Fin.cons t x)

private theorem slice_bound (hε : 0 < ε) (h : ∀ x, f x ∈ Icc ε 1)
    (t : ℝ) (x : Fin n → ℝ) : ‖slice f t x‖ ≤ 1 := by
  have hx := slice_mem h t x
  rw [Real.norm_eq_abs, abs_of_nonneg (hε.le.trans hx.1)]
  exact hx.2

theorem continuous_marginal (hε : 0 < ε) (hf : Continuous f) (h : ∀ x, f x ∈ Icc ε 1) :
    Continuous (marginal f) :=
  continuous_of_dominated (F := slice f) (μ := joint n) (bound := fun _ => 1)
    (fun t => (continuous_slice hf t).aestronglyMeasurable)
    (fun t => ae_of_all _ (slice_bound hε h t)) (integrable_const _)
    (ae_of_all _ fun _x =>
      hf.comp (continuous_id.finCons (n := n) (A := fun _ => ℝ) continuous_const))

theorem marginal_mem (hε : 0 < ε) (hf : Continuous f) (h : ∀ x, f x ∈ Icc ε 1) (t : ℝ) :
    marginal f t ∈ Icc ε 1 := by
  have hi : Integrable (slice f t) (joint n) :=
    (integrable_const (1 : ℝ)).mono' (continuous_slice hf t).aestronglyMeasurable
      (ae_of_all _ (slice_bound hε h t))
  constructor
  · simpa [marginal] using integral_mono (integrable_const ε) hi
      (fun x => (slice_mem h t x).1)
  · simpa [marginal] using integral_mono hi (integrable_const (1 : ℝ))
      (fun x => (slice_mem h t x).2)

theorem integral_eq_integral_marginal (hε : 0 < ε) (hf : Continuous f)
    (h : ∀ x, f x ∈ Icc ε 1) :
    (∫ x, f x ∂joint (n + 1)) = ∫ t, marginal f t ∂gaussianReal 0 1 := by
  let F (z : ℝ × (Fin n → ℝ)) := slice f z.1 z.2
  have hF : Continuous F :=
    hf.comp (continuous_fst.finCons (n := n) (A := fun _ => ℝ) continuous_snd)
  have hi : Integrable F ((gaussianReal 0 1).prod (joint n)) :=
    (integrable_const (1 : ℝ)).mono' hF.aestronglyMeasurable
      (ae_of_all _ fun z => slice_bound hε h z.1 z.2)
  refine Eq.trans ?_ (integral_prod F hi)
  rw [← ((measurePreserving_piFinSuccAbove (fun _ : Fin (n + 1) => gaussianReal 0 1)
    0).symm).integral_comp' f]
  simp only [MeasurableEquiv.piFinSuccAbove_symm_apply, Fin.insertNthEquiv,
    Fin.insertNth_zero, Equiv.coe_fn_mk, Fin.zero_succAbove, cast_eq, F, slice, joint]

end Tensor

end LPP.Support.Interpolation

