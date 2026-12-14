module

public import LPP.FourierBox.Smear
public import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Gaussian smoothing of tests continuous in the two observed positions -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology

namespace LPP.FourierBox

variable {E : Type*} [MeasurableSpace E] {P Q : Measure ((ℝ × ℝ) × E)}
  {δ r : ℝ}

variable {F : ((ℝ × ℝ) × E) → ℝ}

theorem square_area (hr : 0 ≤ r) : plane.real (square r) = 4*r^2 := by
  rw [square,plane,measureReal_prod_prod,Real.volume_real_Icc_of_le (by linarith : -r ≤ r)]
  ring

theorem square_finite (r : ℝ) : plane (square r) ≠ ⊤ := by
  rw [square,plane,Measure.prod_prod]
  exact ENNReal.mul_ne_top measure_Icc_lt_top.ne measure_Icc_lt_top.ne

private theorem rescale {R : ℝ} (hR : 0 < R) (x : ℝ × ℝ) (f : ℝ × ℝ → ℝ) :
    (∫ s, R^2 * bell (R^2) (x-s) * f s ∂plane) =
      ∫ u, bell 1 u * f (x - R⁻¹ • u) ∂plane := by
  have he := plane.integral_comp_inv_smul_of_nonneg
    (fun u => bell (R^2) u * f (x-u)) hR.le
  rw [Module.finrank_prod, Module.finrank_self, one_add_one_eq_two, smul_eq_mul] at he
  have ht (u : ℝ × ℝ) : bell (R^2) (R⁻¹ • u) = bell 1 u := by
    simp only [bell,Prod.smul_fst,Prod.smul_snd,smul_eq_mul]
    congr 1
    field_simp
  simp_rw [ht] at he
  rw [he,← integral_const_mul, ← integral_sub_left_eq_self _ plane x]
  simp only [sub_sub_cancel, mul_assoc]

variable [IsProbabilityMeasure P] [IsProbabilityMeasure Q]

def average (P : Measure ((ℝ × ℝ) × E)) (F : ((ℝ × ℝ) × E) → ℝ) (R : ℝ) :=
  ∫ s, smear P (fun z => F (s,z)) R s ∂plane

private theorem integrable_spatial (P : Measure ((ℝ × ℝ) × E)) [IsProbabilityMeasure P]
    (hm : Measurable F) (hb : ∀ w, |F w| ≤ 1)
    (hs : ∀ w, w.1 ∉ square r → F w = 0) (R : ℝ) :
    Integrable (Function.uncurry (fun s w => R^2 * bell (R^2) (w.1-s) * F (s,w.2)))
      (plane.prod P) := by
  have hi : Integrable ((square r).indicator (fun _ => R^2)) plane :=
    (integrable_indicator_iff (measurableSet_square _)).mpr (integrableOn_const (square_finite _))
  refine (hi.comp_fst P).mono' (by unfold Function.uncurry bell; fun_prop)
    (ae_of_all _ fun z => ?_)
  dsimp only [Function.uncurry]
  by_cases hz : z.1 ∈ square r
  · rw [indicator_of_mem hz _,Real.norm_eq_abs,abs_mul,abs_mul,abs_of_nonneg (sq_nonneg _),
        abs_of_pos (bell_pos _ _)]
    exact (mul_le_of_le_one_right (by have := bell_pos (R^2) (z.2.1-z.1); positivity)
      (hb _)).trans (mul_le_of_le_one_right (sq_nonneg _) (bell_le (sq_nonneg _) _))
  rw [indicator_of_notMem hz _, hs _ hz,mul_zero,norm_zero]

private theorem avg_limit (P : Measure ((ℝ × ℝ) × E)) [IsProbabilityMeasure P]
    (hm : Measurable F) (hb : ∀ w, |F w| ≤ 1)
    (hs : ∀ w, w.1 ∉ square r → F w = 0)
    (hc : ∀ z, Continuous (fun s => F (s,z))) :
    Tendsto (average P F) atTop (𝓝 (Real.pi * ∫ w, F w ∂P)) := by
  let f (R : ℝ) (w : (ℝ × ℝ) × E) := ∫ u, bell 1 u * F (w.1 - R⁻¹ • u,w.2) ∂plane
  have he {R : ℝ} (hR : 0 < R) : average P F R = ∫ w, f R w ∂P := by
    unfold average smear
    rw [integral_integral_swap (integrable_spatial P hm hb hs R)]
    exact integral_congr_ae (ae_of_all _ fun w => rescale hR w.1 fun s => F (s,w.2))
  have hb' (R : ℝ) (w : (ℝ × ℝ) × E) (u : ℝ × ℝ) :
      ‖bell 1 u * F (w.1 - R⁻¹ • u,w.2)‖ ≤ bell 1 u := by
    rw [Real.norm_eq_abs,abs_mul,abs_of_pos (bell_pos _ _)]
    exact mul_le_of_le_one_right (bell_pos _ _).le (hb _)
  rw [← integral_const_mul]
  refine Tendsto.congr' ((eventually_gt_atTop (0:ℝ)).mono fun R hR => (he hR).symm) ?_
  refine tendsto_integral_filter_of_dominated_convergence (fun _ => Real.pi) ?_ ?_
    (integrable_const _) (ae_of_all _ fun w => ?_)
  · refine Eventually.of_forall fun R => ?_
    have hv : StronglyMeasurable (Function.uncurry (fun w : (ℝ × ℝ) × E =>
        fun u : ℝ × ℝ => bell 1 u * F (w.1 - R⁻¹ • u,w.2))) := by
      unfold Function.uncurry bell
      fun_prop
    exact hv.integral_prod_right.aestronglyMeasurable
  · refine Eventually.of_forall fun R => ae_of_all _ fun w => ?_
    exact (norm_integral_le_of_norm_le (integrable_bell zero_lt_one)
      (ae_of_all _ (hb' R w))).trans_eq integral_bell
  rw [← integral_bell,← integral_mul_const]
  refine tendsto_integral_filter_of_dominated_convergence (bell 1)
    (.of_forall fun R => by unfold bell; fun_prop)
    (.of_forall fun R => ae_of_all _ (hb' R w))
    (integrable_bell zero_lt_one) (ae_of_all _ fun u => ?_)
  have hu : Tendsto (fun R : ℝ => w.1 - R⁻¹ • u) atTop (𝓝 w.1) := by
    simpa using (tendsto_const_nhds (x:=w.1)).sub
      ((tendsto_inv_atTop_zero (𝕜:=ℝ)).smul_const u)
  exact tendsto_const_nhds.mul (((hc w.2).tendsto w.1).comp hu)

theorem Compares.compact (h : Compares P Q δ) (hδ : 0 ≤ δ) (hr : 0 ≤ r)
    (hm : Measurable F) (hb : ∀ w, |F w| ≤ 1)
    (hs : ∀ w, w.1 ∉ square r → F w = 0)
    (hc : ∀ z, Continuous (fun s => F (s,z))) :
    |(∫ w, F w ∂P) - (∫ w, F w ∂Q)| ≤ 4*δ*r^2 := by
  have ha := ((avg_limit P hm hb hs hc).sub (avg_limit Q hm hb hs hc)).abs
  rw [← mul_sub,abs_mul,abs_of_pos Real.pi_pos] at ha
  apply le_trans (le_mul_of_one_le_left (abs_nonneg _) (by linarith [Real.one_le_pi_div_two] : 1 ≤ Real.pi))
  refine le_of_tendsto ha ?_
  filter_upwards [eventually_gt_atTop (0:ℝ)] with R hR
  dsimp only [average]
  have hi : Integrable ((square r).indicator (fun _ => δ)) plane :=
    (integrable_indicator_iff (measurableSet_square _)).mpr (integrableOn_const (square_finite _))
  have hfi (P : Measure ((ℝ × ℝ) × E)) [IsProbabilityMeasure P] :
      Integrable (fun s => smear P (fun z => F (s,z)) R s) plane :=
    (integrable_spatial P hm hb hs R).integral_prod_left
  rw [← integral_sub (hfi P) (hfi Q),← Real.norm_eq_abs]
  refine (norm_integral_le_of_norm_le hi (ae_of_all _ fun s => ?_)).trans ?_
  · rw [Real.norm_eq_abs]
    by_cases ha : s ∈ square r
    · rw [indicator_of_mem ha _]
      exact h.smear_le hδ (hm.comp (measurable_const.prodMk measurable_id))
        (fun z => hb (s,z)) hR s
    simp [ha,smear,show ∀ z, F (s,z) = 0 from fun z => hs (s,z) ha]
  · rw [integral_indicator (measurableSet_square _),setIntegral_const,smul_eq_mul,square_area hr]
    exact le_of_eq (by ring)

end LPP.FourierBox
