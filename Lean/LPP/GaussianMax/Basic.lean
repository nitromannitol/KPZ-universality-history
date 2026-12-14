module

public import LPP.GaussianMax.Scalar
public import LPP.SmoothMax.Proposition
public import LPP.Disjoint.Swap
public import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Linear Gaussian vectors and one-coordinate resampling, p. 138 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.GaussianMax

open SmoothMax (U F π blend)
open Profile (testPartial)

variable {ι κ : Type*} [Fintype κ] {s t : ℝ}
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {Y : Ω → ι → ℝ}

abbrev normal (κ : Type*) [Fintype κ] : Measure (κ → ℝ) :=
  Measure.pi fun _ : κ => gaussianReal 0 1

def vector (L : ι → κ → ℝ) (x : κ → ℝ) (a : ι) : ℝ := ∑ i, L a i * x i

def cov (L : ι → κ → ℝ) (a b : ι) : ℝ := ∑ i, L a i * L b i

@[fun_prop] theorem continuous_vector (L : ι → κ → ℝ) : Continuous (vector L) := by
  unfold vector
  fun_prop

@[fun_prop] theorem measurable_vector [Fintype ι] (L : ι → κ → ℝ) : Measurable (vector L) :=
  (continuous_vector L).measurable

theorem integrable_eval (i : κ) : Integrable (fun x => x i) (normal κ) :=
  ((measurePreserving_eval (fun _ : κ => gaussianReal 0 1) i).integrable_comp
    integrable_normal.aestronglyMeasurable).mpr integrable_normal

theorem integrable_vector (L : ι → κ → ℝ) (a : ι) :
    Integrable (fun x => vector L x a) (normal κ) :=
  integrable_finsetSum _ (fun i _ => (integrable_eval i).const_mul (L a i))

section
variable [DecidableEq κ]

theorem update_preserving (i : κ) :
    MeasurePreserving (fun p : (κ → ℝ) × ℝ => Function.update p.1 i p.2)
      ((normal κ).prod (gaussianReal 0 1)) (normal κ) := by
  have he := Disjoint.swapAt_preserving (fun _ : κ => gaussianReal 0 1) i
  rw [Measure.infinitePi_eq_pi] at he
  have hi : MeasurePreserving id (normal κ) (normal κ) := ⟨measurable_id,Measure.map_id⟩
  have hp := hi.prod (measurePreserving_eval (fun _ : κ => gaussianReal 0 1) i)
  have hm : Measurable (fun p : (κ → ℝ) × ℝ => Function.update p.1 i p.2) := by
    apply Measurable.of_eval
    intro j
    by_cases h : j = i
    · subst j
      simp only [Function.update_self]
      exact measurable_snd
    simp only [Function.update_of_ne h]
    exact (measurable_pi_apply j).comp measurable_fst
  refine ⟨hm,?_⟩
  rw [← hp.map_eq,Measure.map_map hm hp.measurable]
  exact (measurePreserving_fst.comp he).map_eq

theorem integral_update (i : κ) {f : (κ → ℝ) → ℝ} (hi : Integrable f (normal κ)) :
    (∫ x, f x ∂normal κ) =
      ∫ x, ∫ q, f (Function.update x i q) ∂gaussianReal 0 1 ∂normal κ := by
  have hr := update_preserving i
  have he := integral_map (μ := (normal κ).prod (gaussianReal 0 1)) (f := f)
    hr.measurable.aemeasurable (by rw [hr.map_eq]; exact hi.aestronglyMeasurable)
  rw [hr.map_eq] at he
  exact he.trans (integral_prod _ ((hr.integrable_comp hi.aestronglyMeasurable).mpr hi))

theorem vector_update_deriv (L : ι → κ → ℝ) (i : κ) (x : κ → ℝ) (q : ℝ) :
    HasDerivAt (fun t => vector L (Function.update x i t)) (fun a => L a i) q := by
  apply hasDerivAt_pi.mpr
  intro a
  have he : (fun t => vector L (Function.update x i t) a) =
      fun t => L a i * t + ∑ j ∈ Finset.univ.erase i, L a j * x j := by
    funext t
    unfold vector
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i),Function.update_self]
    exact congrArg (_ + ·) (Finset.sum_congr rfl fun j hj =>
      by rw [Function.update_of_ne (Finset.mem_erase.mp hj).1])
  rw [he]
  simpa only [mul_one] using!
    (((hasDerivAt_id' q).const_mul (L a i)).add_const (∑ j ∈ Finset.univ.erase i, L a j*x j))

end
end LPP.GaussianMax
