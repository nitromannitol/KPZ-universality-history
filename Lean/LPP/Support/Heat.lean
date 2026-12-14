module

public import LPP.Support.HeatMajorant
public import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Tactic.Linarith

/-!
# Differentiation of the one-dimensional heat semigroup

For continuous initial data with values in [0,1], differentiate the
Lebesgue convolution at positive times. Only the density is differentiated.
The same second spatial derivative gives the time derivative.
-/

@[expose] public section
noncomputable section
open MeasureTheory Real Set Filter
open scoped Topology

namespace LPP.Support

variable {f : ℝ → ℝ} (hf : Continuous f) (hb : ∀ x, f x ∈ Icc (0:ℝ) 1)
    {t : ℝ}

include hf hb

private theorem hasDerivAt_kernelIntegral {x : ℝ} {S : Set ℝ} (hs : S ∈ 𝓝 x)
    (F G : ℝ → ℝ → ℝ) (hm : ∀ z, Measurable (F z)) (hg : Measurable (G x))
    {D : ℝ → ℝ} (hD : Integrable D)
    (hbound : ∀ y z, z ∈ S → |F z y| ≤ D y ∧ |G z y| ≤ D y)
    (hd : ∀ y z, z ∈ S → HasDerivAt (fun w => F w y) (G z y) z) :
    HasDerivAt (fun z => ∫ y, F z y * f y) (∫ y, G x y * f y) x := by
  have hm' (z : ℝ) : AEStronglyMeasurable (fun y => F z y * f y) volume :=
    ((hm z).mul hf.measurable).aestronglyMeasurable
  have hnorm (y u : ℝ) : ‖u * f y‖ ≤ |u| := by
    rw [Real.norm_eq_abs,abs_mul,abs_of_nonneg (hb y).1]
    exact mul_le_of_le_one_right (abs_nonneg _) (hb y).2
  have hi : Integrable (fun y => F x y * f y) :=
    hD.mono' (hm' x) (ae_of_all _ fun y => (hnorm y _).trans
      (hbound y x (mem_of_mem_nhds hs)).1)
  exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (F := fun z y => F z y * f y) hs (Eventually.of_forall hm') hi
    (F' := fun z y => G z y * f y) (hg.mul hf.measurable).aestronglyMeasurable
    (ae_of_all _ fun y z hz => (hnorm y _).trans (hbound y z hz).2) hD
    (ae_of_all _ fun y z hz => (hd y z hz).mul_const (f y))).2

theorem heat_space (ht : 0 < t) (x : ℝ) :
    HasDerivAt (heat f t) (∫ y, heatKernelX t x y * f y) x := by
  have he : heat f t = fun z => ∫ y, heatKernel t z y * f y :=
    funext (heat_eq_integral_kernel hf ht)
  rw [he]
  obtain ⟨D,hD,hd⟩ := heatKernel_local_bound ht x
  refine hasDerivAt_kernelIntegral hf hb (Metric.closedBall_mem_nhds x zero_lt_one)
    (heatKernel t) (heatKernelX t) ?_ ?_ hD ?_ (fun y z _ => heatKernel_space ht z y)
  · intro z
    unfold heatKernel
    fun_prop
  · unfold heatKernelX heatKernel
    fun_prop
  · intro y z hz
    have h := hd y t z ⟨by linarith, by linarith⟩ (by
      rw [← Real.dist_eq]
      exact Metric.mem_closedBall.mp hz)
    exact ⟨h.1,h.2.1⟩

theorem heat_space_twice (ht : 0 < t) (x : ℝ) :
    HasDerivAt (deriv (heat f t)) (∫ y, heatKernelXX t x y * f y) x := by
  have he : deriv (heat f t) = fun z => ∫ y, heatKernelX t z y * f y :=
    funext fun z => (heat_space hf hb ht z).deriv
  rw [he]
  obtain ⟨D,hD,hd⟩ := heatKernel_local_bound ht x
  refine hasDerivAt_kernelIntegral hf hb (Metric.closedBall_mem_nhds x zero_lt_one)
    (heatKernelX t) (heatKernelXX t) ?_ ?_ hD ?_ (fun y z _ => heatKernel_space_twice ht z y)
  · intro z
    unfold heatKernelX heatKernel
    fun_prop
  · unfold heatKernelXX heatKernel
    fun_prop
  · intro y z hz
    exact (hd y t z ⟨by linarith,by linarith⟩ (by
      rw [← Real.dist_eq]
      exact Metric.mem_closedBall.mp hz)).2

theorem heat_time (ht : 0 < t) (x : ℝ) :
    HasDerivAt (fun s => heat f s x) ((∫ y, heatKernelXX t x y * f y) / 2) t := by
  obtain ⟨D,hD,hd⟩ := heatKernel_local_bound ht x
  have hs : Icc (t/2) (2*t) ∈ 𝓝 t := Icc_mem_nhds (by linarith) (by linarith)
  have h : HasDerivAt (fun s => ∫ y, heatKernel s x y * f y)
      (∫ y, (heatKernelXX t x y / 2) * f y) t := by
    refine hasDerivAt_kernelIntegral hf hb hs
      (fun s y => heatKernel s x y) (fun s y => heatKernelXX s x y / 2)
      ?_ ?_ hD ?_ (fun y s hs => heatKernel_time ((half_pos ht).trans_le hs.1) x y)
    · intro s
      unfold heatKernel
      fun_prop
    · unfold heatKernelXX heatKernel
      fun_prop
    · intro y s hs
      have h := hd y s x hs (by simp)
      refine ⟨h.1,?_⟩
      rw [abs_div, abs_of_pos (by norm_num : (0:ℝ) < 2)]
      linarith only [h.2.2, abs_nonneg (heatKernelXX s x y)]
  refine (h.congr_deriv ?_).congr_of_eventuallyEq ?_
  · rw [← integral_div]
    exact integral_congr_ae (ae_of_all _ fun y => div_mul_eq_mul_div _ _ _)
  · filter_upwards [lt_mem_nhds ht] with s hs
    exact heat_eq_integral_kernel hf hs x

theorem heat_derivs (ht : 0 < t) (x : ℝ) :
    ∃ u v : ℝ, HasDerivAt (heat f t) u x ∧ HasDerivAt (deriv (heat f t)) v x ∧
      HasDerivAt (fun s => heat f s x) (v/2) t :=
  ⟨_, _, heat_space hf hb ht x, heat_space_twice hf hb ht x, heat_time hf hb ht x⟩

end LPP.Support
