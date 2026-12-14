module

public import LPP.GaussianMax.Maximum
public import Mathlib.Analysis.Calculus.ParametricIntegral
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Differentiating the Gaussian interpolation parametrized by angle, p. 138 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.GaussianMax

open SmoothMax (U F π blend)
open Profile (testPartial)

variable {ι κ : Type*} [Fintype ι] [Fintype κ] {s t : ℝ}
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {Y : Ω → ι → ℝ}

def mix (θ : ℝ) (y z : ι → ℝ) : ι → ℝ := fun a => Real.sin θ * y a + Real.cos θ * z a

def term (s : ℝ) (u : ι → ℝ) (θ : ℝ) (a : ι) (y z : ι → ℝ) : ℝ :=
  Real.cos θ * (y a * π s u a (mix θ y z)) - Real.sin θ * (z a * π s u a (mix θ y z))

omit [Fintype ι] in
theorem deriv_mix (θ : ℝ) (y z : ι → ℝ) :
    HasDerivAt (fun r => mix r y z) (fun a => Real.cos θ*y a + -Real.sin θ*z a) θ := by
  refine hasDerivAt_pi.mpr fun a => ?_
  exact ((Real.hasDerivAt_sin θ).mul_const (y a)).add ((Real.hasDerivAt_cos θ).mul_const (z a))

theorem deriv_U_mix [Nonempty ι] (hs : 0 < s) (u : ι → ℝ) (θ : ℝ) (y z : ι → ℝ) :
    HasDerivAt (fun r => U s u (mix r y z)) (∑ a, term s u θ a y z) θ := by
  classical
  have h := ((SmoothMax.contDiff_U (n:=1) s u).differentiable one_ne_zero _).hasFDerivAt
    |>.comp_hasDerivAt θ (deriv_mix θ y z)
  rw [Profile.derivative_as_sum] at h
  convert! h using 1
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [SmoothMax.partial_U hs]
  unfold term
  ring

theorem term_abs (s : ℝ) (u : ι → ℝ) (θ : ℝ) (a : ι) (y z : ι → ℝ) :
    |term s u θ a y z| ≤ |y a| + |z a| := by
  have hp := SmoothMax.π_mem s u a (mix θ y z)
  refine (abs_sub _ _).trans (add_le_add ?_ ?_)
  · rw [abs_mul,abs_mul,abs_of_nonneg hp.1]
    exact (mul_le_of_le_one_left (mul_nonneg (abs_nonneg _) hp.1)
      (Real.abs_cos_le_one θ)).trans (mul_le_of_le_one_right (abs_nonneg _) hp.2)
  rw [abs_mul,abs_mul,abs_of_nonneg hp.1]
  exact (mul_le_of_le_one_left (mul_nonneg (abs_nonneg _) hp.1)
    (Real.abs_sin_le_one θ)).trans (mul_le_of_le_one_right (abs_nonneg _) hp.2)

variable {Z : Ω → ι → ℝ}

omit [Fintype ι] in
theorem measurable_mix (θ : ℝ) (hy : Measurable Y) (hz : Measurable Z) :
    Measurable (fun ω => mix θ (Y ω) (Z ω)) :=
  Measurable.of_eval fun a =>
    (((measurable_pi_apply a).comp hy).const_mul _).add
      (((measurable_pi_apply a).comp hz).const_mul _)

theorem measurable_mix_π (s : ℝ) (u : ι → ℝ) (θ : ℝ) (a : ι)
    (hy : Measurable Y) (hz : Measurable Z) :
    Measurable (fun ω => π s u a (mix θ (Y ω) (Z ω))) :=
  (SmoothMax.contDiff_π (n:=1) s u a).continuous.measurable.comp (measurable_mix θ hy hz)

omit [IsProbabilityMeasure P] in
theorem integrable_term (s : ℝ) (u : ι → ℝ) (θ : ℝ) (a : ι)
    (hy : Measurable Y) (hz : Measurable Z)
    (hi : Integrable (fun ω => Y ω a) P) (hj : Integrable (fun ω => Z ω a) P) :
    Integrable (fun ω => term s u θ a (Y ω) (Z ω)) P := by
  have hm := measurable_mix_π s u θ a hy hz
  have hb (ω : Ω) : |π s u a (mix θ (Y ω) (Z ω))| ≤ 1 := by
    have hp := SmoothMax.π_mem s u a (mix θ (Y ω) (Z ω))
    rw [abs_of_nonneg hp.1]
    exact hp.2
  exact ((integrable_product hi hm hb).const_mul _).sub ((integrable_product hj hm hb).const_mul _)

theorem expectation_derivative [Nonempty ι] (hs : 0 < s) (u : ι → ℝ) (θ : ℝ)
    (hy : Measurable Y) (hz : Measurable Z)
    (hi : ∀ a, Integrable (fun ω => Y ω a) P) (hj : ∀ a, Integrable (fun ω => Z ω a) P) :
    HasDerivAt (fun r => ∫ ω, U s u (mix r (Y ω) (Z ω)) ∂P)
      (∑ a, ∫ ω, term s u θ a (Y ω) (Z ω) ∂P) θ := by
  let f (r : ℝ) (ω : Ω) := U s u (mix r (Y ω) (Z ω))
  let f' (r : ℝ) (ω : Ω) := ∑ a, term s u r a (Y ω) (Z ω)
  let b (ω : Ω) := ∑ a, (|Y ω a| + |Z ω a|)
  have hf (r : ℝ) : Integrable (f r) P :=
    integrable_U hs u (measurable_mix r hy hz) fun a =>
      ((hi a).const_mul _).add ((hj a).const_mul _)
  have ht (a : ι) := integrable_term s u θ a hy hz (hi a) (hj a)
  have hd : Integrable (f' θ) P := integrable_finsetSum _ fun a _ => ht a
  have hb : Integrable b P := integrable_finsetSum _ fun a _ => (hi a).abs.add (hj a).abs
  rw [← integral_finsetSum _ (fun a _ => ht a)]
  refine (hasDerivAt_integral_of_dominated_loc_of_deriv_le (F:=f) (F':=f')
    (x₀:=θ) univ_mem (Eventually.of_forall fun r => (hf r).aestronglyMeasurable)
    (hf θ) hd.aestronglyMeasurable ?_ hb ?_).2
  · refine ae_of_all _ fun ω r _ => ?_
    unfold f' b
    rw [Real.norm_eq_abs]
    exact (Finset.abs_sum_le_sum_abs _ _).trans
      (Finset.sum_le_sum fun _ _ => term_abs ..)
  exact ae_of_all _ fun ω r _ => deriv_U_mix hs u r (Y ω) (Z ω)

end LPP.GaussianMax
