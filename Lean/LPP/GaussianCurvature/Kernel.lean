module

public import LPP.GaussianCurvature.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Two kernel derivatives for bounded measurable input, p. 142 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.GaussianCurvature

open Support (heatKernel heatKernelX heatKernelXX)

variable {s : ℝ} {H : ℝ → ℝ} {L : ℝ≥0}

private theorem kernel_diff (hm : Measurable H) (hb : ∀ y, |H y| ≤ L)
    (x : ℝ) (F G : ℝ → ℝ → ℝ) (hF : ∀ z, Measurable (F z)) (hG : Measurable (G x))
    {D : ℝ → ℝ} (hD : Integrable D)
    (hbound : ∀ y z, |z-x| ≤ 1 → |F z y| ≤ D y ∧ |G z y| ≤ D y)
    (hd : ∀ y z, HasDerivAt (fun w => F w y) (G z y) z) :
    HasDerivAt (fun z => ∫ y, F z y * H y) (∫ y, G x y * H y) x := by
  have hf (z : ℝ) := ((hF z).mul hm).aestronglyMeasurable (μ:=volume)
  have hn {a y : ℝ} (h : |a| ≤ D y) : ‖a * H y‖ ≤ D y * L := by
    rw [Real.norm_eq_abs,abs_mul]
    exact mul_le_mul h (hb y) (abs_nonneg _) ((abs_nonneg _).trans h)
  have hi : Integrable (fun y => F x y * H y) :=
    (hD.mul_const _).mono' (hf x) (ae_of_all _ fun y => hn (hbound y x (by simp)).1)
  refine (hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (F:=fun z y => F z y * H y) (F':=fun z y => G z y * H y)
    (Metric.closedBall_mem_nhds x zero_lt_one) (Eventually.of_forall hf) hi
    (hG.mul hm).aestronglyMeasurable ?_ (hD.mul_const L.val)
    (ae_of_all _ fun y z _ => (hd y z).mul_const _)).2
  refine ae_of_all _ fun y z hz => hn (hbound y z ?_).2
  rw [← Real.dist_eq]
  exact Metric.mem_closedBall.mp hz

theorem bounded_first (hs : 0 < s) (hm : Measurable H) (hb : ∀ y, |H y| ≤ L) (p : ℝ) :
    HasDerivAt (smooth s H) (∫ y, heatKernelX (s^2) p y * H y) p := by
  rw [funext (kernel_eq hs hm)]
  have ht := sq_pos_of_pos hs
  obtain ⟨D,hD,h⟩ := Support.heatKernel_local_bound ht p
  refine kernel_diff hm hb p (heatKernel (s^2)) (heatKernelX (s^2)) ?_ ?_ hD ?_
    (fun y z => Support.heatKernel_space ht z y)
  · intro z; unfold heatKernel; fun_prop
  · unfold heatKernelX heatKernel; fun_prop
  intro y z hz
  have hh := h y (s^2) z ⟨by linarith only [ht],by linarith only [ht]⟩ hz
  exact ⟨hh.1,hh.2.1⟩

theorem bounded_second (hs : 0 < s) (hm : Measurable H) (hb : ∀ y, |H y| ≤ L) (p : ℝ) :
    HasDerivAt (deriv (smooth s H)) (∫ y, heatKernelXX (s^2) p y * H y) p := by
  rw [funext (fun z => (bounded_first hs hm hb z).deriv)]
  have ht := sq_pos_of_pos hs
  obtain ⟨D,hD,h⟩ := Support.heatKernel_local_bound ht p
  refine kernel_diff hm hb p (heatKernelX (s^2)) (heatKernelXX (s^2)) ?_ ?_ hD ?_
    (fun y z => Support.heatKernel_space_twice ht z y)
  · intro z; unfold heatKernelX heatKernel; fun_prop
  · unfold heatKernelXX heatKernel; fun_prop
  intro y z hz
  exact (h y (s^2) z ⟨by linarith only [ht],by linarith only [ht]⟩ hz).2

theorem second (hs : 0 < s) (hl : LipschitzWith L H) (p : ℝ) :
    HasDerivAt (deriv (smooth s H)) (deriv (deriv (smooth s H)) p) p := by
  rw [funext (fun z => (first hs hl z).deriv)]
  exact (bounded_first hs (measurable_deriv _) (deriv_bound hl) p).differentiableAt.hasDerivAt

theorem third (hs : 0 < s) (hl : LipschitzWith L H) (p : ℝ) :
    HasDerivAt (deriv (deriv (smooth s H))) (deriv (deriv (deriv (smooth s H))) p) p := by
  rw [funext (fun z => (first hs hl z).deriv)]
  exact (bounded_second hs (measurable_deriv _) (deriv_bound hl) p).differentiableAt.hasDerivAt

end LPP.GaussianCurvature
