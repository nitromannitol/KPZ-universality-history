module

public import LPP.Deficit.ClipBasic
public import LPP.Vendor.Rhone.ExponentialMomentFromTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Exponential moments and the distant-window bound in (7.14) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Deficit
open Layer

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {s T : ℤ} {w : ℕ} {v c₀ d q A a₀ c C y b r : ℝ} {I J : Finset ℤ}

/-- The upper tail gains the displacement penalty before the integration.
We will use b = 0 for an exponential moment and b = 1 for the far windows. -/
theorem clip_positive_exp (hc : 0 < c) (hC : 0 < C)
    (ht : ∀ z : ℝ, 0 ≤ z → (iid μ).real (layerAlarm s T v c₀ w d q A c z) ≤
      C*Real.exp (-c*z))
    (hi : ∀ i ∈ I, |x v c₀ w (site i s)| ≤ 1)
    (hj : ∀ j ∈ J, |x v c₀ w (site j (s+T))-y| ≤ 1)
    (hb : b ≤ a₀) (hr : 0 ≤ r) (hd : b+r ≤ c*max 0 (|y|-2)) :
    let X := fun ω => Real.exp (c/2 * max 0 (clip s (s+T) d q A a₀ I J ω + b))
    Integrable X (iid μ) ∧ (∫ ω, X ω ∂iid μ) ≤
      1+C*Real.exp (-(c*r))*(c/2)/(c-c/2) := by
  refine Rhone.Probability.integrable_exp_mul_of_tail (iid μ)
    (measurable_const.max ((measurable_clip ..).add measurable_const))
    (.of_forall fun _ => le_max_left ..) (half_pos hc) (half_lt_self hc) (by positivity) ?_
  intro z hz
  rw [mul_assoc C,← Real.exp_add,show -(c*r)+-(c*z) = -c*(z+r) by ring]
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans (ht (z+r) (add_nonneg hz.le hr))
  intro ω hω
  have hy : z-b < clip s (s+T) d q A a₀ I J ω := sub_lt_iff_lt_add.mpr
    ((lt_max_iff.mp hω).resolve_left hz.not_gt)
  obtain ⟨i,hi',j,hj',h,hscore⟩ := lt_clip (by linarith only [hb,hz]) hy
  obtain ⟨π,hπ⟩ := exists_geodesic ω h
  refine ⟨site i s,site j (s+T),π,(layer_site ..).ge,(layer_site ..).le,
    .inl (hi i hi'),?_⟩
  rw [← K_eq_geodesic_score ω d q h (show π.IsGeodesic ω from hπ)]
  have hdiam : max 0 (|y|-2) ≤ diam v w π := by
    refine max_le (diam_nonneg ..) ?_
    have h₁ := abs_sub_le_diam v c₀ w π π.visits_start π.visits_end
    rw [abs_le] at h₁
    have h₂ := abs_le.mp (hi i hi')
    have h₃ := abs_le.mp (hj j hj')
    rw [sub_le_iff_le_add,abs_le]
    constructor <;> linarith only [h₁,h₂,h₃]
  linarith only [hd.trans (mul_le_mul_of_nonneg_left hdiam hc.le),hscore]

theorem clip_exp (hc : 0 < c) (hC : 0 < C)
    (ht : ∀ z : ℝ, 0 ≤ z → (iid μ).real (layerAlarm s T v c₀ w d q A c z) ≤
      C*Real.exp (-c*z))
    (hi : ∀ i ∈ I, |x v c₀ w (site i s)| ≤ 1)
    (hj : ∀ j ∈ J, |x v c₀ w (site j (s+T))-y| ≤ 1)
    (ha : 0 ≤ a₀) {κ : ℝ} (hκ : 0 < κ) (hκ' : κ ≤ c/2) :
    let Y := clip s (s+T) d q A a₀ I J
    Integrable Y (iid μ) ∧ Integrable (fun ω => Real.exp (κ*|Y ω|)) (iid μ) ∧
    (∫ ω, Real.exp (κ*|Y ω|) ∂iid μ) ≤ Real.exp (c/2*a₀)*(1+C) := by
  intro Y
  let X := fun ω => Real.exp (c/2 * max 0 (Y ω + 0))
  obtain ⟨hx,hx'⟩ := clip_positive_exp hc hC ht hi hj ha (le_refl (0:ℝ))
    (by rw [zero_add]; exact mul_nonneg hc.le (le_max_left ..))
  have hb (ω : Site → ℝ) : Real.exp (κ*|Y ω|) ≤ Real.exp (c/2*a₀)*X ω := by
    unfold X
    rw [← Real.exp_add,← mul_add,Real.exp_le_exp]
    refine (mul_le_mul_of_nonneg_right hκ' (abs_nonneg _)).trans
      (mul_le_mul_of_nonneg_left ?_ (half_pos hc).le)
    have hf : -a₀ ≤ Y ω := floor_le_clip
    rw [abs_le]
    constructor <;> linarith only [hf,ha,le_max_left 0 (Y ω+0),le_max_right 0 (Y ω+0)]
  have hm : Measurable Y := measurable_clip ..
  have he : Integrable (fun ω => Real.exp (κ*|Y ω|)) (iid μ) := by
    refine (hx.const_mul (Real.exp (c/2*a₀))).mono'
      (Real.continuous_exp.measurable.comp
        (measurable_const.mul (continuous_abs.measurable.comp hm))).aestronglyMeasurable (.of_forall fun ω => ?_)
    rw [Real.norm_eq_abs,abs_of_pos (Real.exp_pos _)]
    exact hb ω
  refine ⟨?_,he,(integral_mono he (hx.const_mul _) hb).trans ?_⟩
  · refine (he.div_const κ).mono' hm.aestronglyMeasurable (.of_forall fun ω => ?_)
    rw [Real.norm_eq_abs,le_div_iff₀ hκ,mul_comm]
    exact (le_add_of_nonneg_right zero_le_one).trans (Real.add_one_le_exp _)
  · change (∫ ω, Real.exp (c/2*a₀)*X ω ∂iid μ) ≤ _
    rw [integral_const_mul]
    refine mul_le_mul_of_nonneg_left (hx'.trans_eq ?_) (Real.exp_pos _).le
    rw [mul_zero,neg_zero,Real.exp_zero,mul_one,show c-c/2 = c/2 by ring,
      mul_div_cancel_right₀ _ (half_pos hc).ne']

theorem clip_far (hc : 0 < c) (hC : 0 < C)
    (ht : ∀ z : ℝ, 0 ≤ z → (iid μ).real (layerAlarm s T v c₀ w d q A c z) ≤
      C*Real.exp (-c*z))
    (hi : ∀ i ∈ I, |x v c₀ w (site i s)| ≤ 1)
    (hj : ∀ j ∈ J, |x v c₀ w (site j (s+T))-y| ≤ 1)
    (ha : 1 ≤ a₀) (hr : 0 ≤ r) (hd : 1+r ≤ c*max 0 (|y|-2))
    (he : C*Real.exp (-(c*r)) ≤ c/4) :
    (∫ ω, clip s (s+T) d q A a₀ I J ω ∂iid μ) ≤ -(1/2) := by
  let Y := clip s (s+T) d q A a₀ I J
  let X := fun ω => Real.exp (c/2 * max 0 (Y ω + 1))
  obtain ⟨hx,hx'⟩ := clip_positive_exp hc hC ht hi hj ha hr hd
  have hy : Integrable Y (iid μ) := (clip_exp hc hC ht hi hj (zero_le_one.trans ha) (half_pos hc) le_rfl).1
  have h : (∫ ω, c/2*(Y ω+1)+1 ∂iid μ) ≤ (∫ ω, X ω ∂iid μ) := by
    refine integral_mono (((hy.fun_add (integrable_const 1)).const_mul (c/2)).add (integrable_const 1))
      hx (fun ω => ?_)
    exact (add_le_add (mul_le_mul_of_nonneg_left (le_max_right ..)
      (half_pos hc).le) le_rfl).trans (Real.add_one_le_exp _)
  rw [integral_add ((hy.fun_add (integrable_const 1)).const_mul (c/2)) (integrable_const 1),
    integral_const_mul,integral_add hy (integrable_const 1),integral_const,probReal_univ,
    one_smul] at h
  rw [show c-c/2 = c/2 by ring,mul_div_cancel_right₀ _ (half_pos hc).ne'] at hx'
  change (∫ ω, X ω ∂iid μ) ≤ _ at hx'
  change (∫ ω, Y ω ∂iid μ) ≤ _
  apply le_of_mul_le_mul_left _ hc
  linarith only [h.trans hx',he]

end LPP.Deficit
