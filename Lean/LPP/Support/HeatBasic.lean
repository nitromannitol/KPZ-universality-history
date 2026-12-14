module

public import Mathlib.Probability.Distributions.Gaussian.Real

/-!
# The one-dimensional heat semigroup for Lemma 5.1

Time is the variance parameter. The standard normal representation gives
joint continuity, including at time zero, and preserves the range of
bounded continuous functions.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set

namespace LPP.Support

def heat (f : ℝ → ℝ) (t x : ℝ) : ℝ :=
  ∫ z, f (x + Real.sqrt t * z) ∂gaussianReal 0 1

@[simp] theorem heat_zero (f : ℝ → ℝ) (x : ℝ) : heat f 0 x = f x := by
  simp [heat]

variable {f : ℝ → ℝ} {ε : ℝ}

theorem heat_integrable (hf : Continuous f) (hb : ∀ x, f x ∈ Icc ε 1) (t x : ℝ) :
    Integrable (fun z => f (x + Real.sqrt t * z)) (gaussianReal 0 1) :=
  integrable_of_le_of_le (by fun_prop) (ae_of_all _ fun _ => (hb _).1)
    (ae_of_all _ fun _ => (hb _).2) (integrable_const ε) (integrable_const 1)

theorem heat_bounds (hf : Continuous f) (hb : ∀ x, f x ∈ Icc ε 1) (t x : ℝ) :
    heat f t x ∈ Icc ε 1 := by
  have hi := heat_integrable hf hb t x
  constructor
  · simpa only [heat, integral_const, probReal_univ, one_smul] using
      integral_mono (integrable_const ε) hi (fun _ => (hb _).1)
  · simpa only [heat, integral_const, probReal_univ, one_smul] using
      integral_mono hi (integrable_const 1) (fun _ => (hb _).2)

theorem heat_continuous (hf : Continuous f) (hb : ∀ x, f x ∈ Icc (0:ℝ) 1) :
    Continuous (fun p : ℝ × ℝ => heat f p.1 p.2) := by
  unfold heat
  apply continuous_of_dominated
    (F := fun p : ℝ × ℝ => fun z => f (p.2 + Real.sqrt p.1 * z))
    (bound := fun _ => 1)
  · intro p
    exact (heat_integrable hf hb _ _).aestronglyMeasurable
  · intro p
    filter_upwards with z
    rw [Real.norm_eq_abs, abs_of_nonneg (hb _).1]
    exact (hb _).2
  · exact integrable_const _
  · filter_upwards with z
    fun_prop

end LPP.Support
