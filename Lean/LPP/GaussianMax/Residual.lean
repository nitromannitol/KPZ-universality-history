module

public import LPP.GaussianMax.Parts
public import LPP.GaussianMax.Angle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Cancellation of covariance terms along the angle interpolation, p. 138 -/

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

variable [DecidableEq ι] {Z : Ω → ι → ℝ}

/-- The pointwise integrand of the integration by parts error. -/
def residual (s : ℝ) (u : ι → ℝ) (L : ι → κ → ℝ) (t : ℝ)
    (a : ι) (y z : ι → ℝ) : ℝ :=
  y a * F s u a t z y - ∑ b, cov L a b * testPartial (F s u a t z) b y

omit [Fintype ι] [DecidableEq ι] in
theorem mix_sin {θ : ℝ} (hs : 0 ≤ Real.sin θ) (hc : 0 ≤ Real.cos θ)
    (y z : ι → ℝ) : blend (Real.sin θ ^ 2) z y = mix θ y z := by
  ext i
  rw [blend,mix,Real.sqrt_sq hs,
    show 1 - Real.sin θ ^ 2 = Real.cos θ ^ 2 by linarith only [Real.sin_sq_add_cos_sq θ],
    Real.sqrt_sq hc]

omit [Fintype ι] [DecidableEq ι] in
theorem mix_cos {θ : ℝ} (hs : 0 ≤ Real.sin θ) (hc : 0 ≤ Real.cos θ)
    (y z : ι → ℝ) : blend (Real.cos θ ^ 2) y z = mix θ y z := by
  ext i
  rw [blend,mix,Real.sqrt_sq hc,
    show 1 - Real.cos θ ^ 2 = Real.sin θ ^ 2 by linarith only [Real.sin_sq_add_cos_sq θ],
    Real.sqrt_sq hs,add_comm]

theorem cancellation (s : ℝ) (u : ι → ℝ) (L : ι → κ → ℝ) (a : ι)
    {θ : ℝ} (hs : 0 ≤ Real.sin θ) (hc : 0 ≤ Real.cos θ) (y z : ι → ℝ) :
    term s u θ a y z =
      Real.cos θ * residual s u L (Real.sin θ ^ 2) a y z -
      Real.sin θ * residual s u L (Real.cos θ ^ 2) a z y := by
  simp only [term,residual,SmoothMax.partial_F,F,mix_sin hs hc,mix_cos hs hc,
    Real.sqrt_sq hs,Real.sqrt_sq hc]
  rw [mul_sub,mul_sub]
  have he : Real.cos θ * (∑ b, cov L a b * (Real.sin θ *
        testPartial (π s u a) b (mix θ y z))) =
      Real.sin θ * ∑ b, cov L a b * (Real.cos θ *
        testPartial (π s u a) b (mix θ y z)) := by
    rw [Finset.mul_sum,Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by ring
  rw [he]
  ring

omit [DecidableEq ι] in
theorem abs_F (s : ℝ) (u : ι → ℝ) (a : ι) (t : ℝ) (z y : ι → ℝ) :
    |F s u a t z y| ≤ 1 := by
  have h := SmoothMax.π_mem s u a (blend t z y)
  rw [F,abs_of_nonneg h.1]
  exact h.2

omit [Fintype ι] [DecidableEq ι] in
theorem measurable_blend (t : ℝ) (hy : Measurable Y) (hz : Measurable Z) :
    Measurable (fun ω => blend t (Z ω) (Y ω)) :=
  Measurable.of_eval fun a =>
    (((measurable_pi_apply a).comp hy).const_mul _).add
      (((measurable_pi_apply a).comp hz).const_mul _)

theorem integrable_terms (hs : 0 < s) (u : ι → ℝ) (L : ι → κ → ℝ) (a : ι)
    (ht : t ∈ Icc (0:ℝ) 1) (hy : Measurable Y) (hz : Measurable Z)
    (hi : Integrable (fun ω => Y ω a) P) :
    Integrable (fun ω => Y ω a * F s u a t (Z ω) (Y ω)) P ∧
    ∀ b, Integrable (fun ω => cov L a b * testPartial (F s u a t (Z ω)) b (Y ω)) P := by
  have hm := measurable_blend t hy hz
  have hp := (SmoothMax.contDiff_π (n:=1) s u a).continuous.measurable.comp hm
  refine ⟨integrable_product hi hp (fun _ => abs_F ..),fun b => ?_⟩
  have hd : Measurable (fun ω => testPartial (F s u a t (Z ω)) b (Y ω)) := by
    simp only [SmoothMax.partial_F]
    exact ((measurable_partial (SmoothMax.contDiff_π s u a) b).comp hm).const_mul _
  exact (Integrable.of_bound hd.aestronglyMeasurable s
    (ae_of_all _ fun ω => (Real.norm_eq_abs _).le.trans
      (SmoothMax.partial_F_bound hs u a ht (Z ω) b (Y ω)))).const_mul _

theorem integrable_residual (hs : 0 < s) (u : ι → ℝ) (L : ι → κ → ℝ) (a : ι)
    (ht : t ∈ Icc (0:ℝ) 1) (hy : Measurable Y) (hz : Measurable Z)
    (hi : Integrable (fun ω => Y ω a) P) :
    Integrable (fun ω => residual s u L t a (Y ω) (Z ω)) P := by
  obtain ⟨h₁,h₂⟩ := integrable_terms hs u L a ht hy hz hi
  exact h₁.sub (integrable_finsetSum _ fun b _ => h₂ b)

theorem residual_mean (hs : 0 < s) (u : ι → ℝ) (L : ι → κ → ℝ) (a : ι)
    (ht : t ∈ Icc (0:ℝ) 1) (hy : Measurable Y)
    (hi : Integrable (fun ω => Y ω a) P) (z : ι → ℝ) :
    (∫ ω, residual s u L t a (Y ω) z ∂P) =
      (∫ ω, Y ω a * F s u a t z (Y ω) ∂P) -
      ∑ b, cov L a b * (∫ ω, testPartial (F s u a t z) b (Y ω) ∂P) := by
  obtain ⟨h₁,h₂⟩ := integrable_terms hs u L a ht hy (measurable_const (a:=z)) hi
  unfold residual
  rw [integral_sub h₁ (integrable_finsetSum _ fun b _ => h₂ b),
    integral_finsetSum _ (fun b _ => h₂ b)]
  simp_rw [integral_const_mul]

theorem residual_normal (hs : 0 < s) (u : ι → ℝ) (L : ι → κ → ℝ) (a : ι)
    (ht : t ∈ Icc (0:ℝ) 1) (z : ι → ℝ) :
    (∫ x, residual s u L t a (vector L x) z ∂normal κ) = 0 := by
  rw [residual_mean hs u L a ht (measurable_vector L) (integrable_vector L a)]
  exact sub_eq_zero.mpr (vector_parts L a (SmoothMax.contDiff_F ..)
    (abs_F s u a t z) (SmoothMax.partial_F_bound hs u a ht z))

end LPP.GaussianMax
