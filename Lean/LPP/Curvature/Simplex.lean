module

public import LPP.Curvature.Secants
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Uniform negative curvature and Hölder regularity of the simplex shape -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Curvature

variable {f : ℝ → ℝ} {x a b d e C R τ h : ℝ}

open Shape Contact Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v w : ℝ}
variable (hμ : ConditionB μ) (hr : LocalRatio (intercept (simplex μ)))
include hμ hr

omit hμ hr in
theorem reciprocal {c x y : ℝ} (hc : 0 < c) (hx : c ≤ x) (hy : c ≤ y) :
    |-x⁻¹ - -y⁻¹| ≤ |x-y|/c^2 := by
  have hp := hc.trans_le hx
  have hq := hc.trans_le hy
  rw [neg_sub_neg,show y⁻¹-x⁻¹ = (x-y)/(x*y) from by field_simp,
    abs_div,abs_of_pos (mul_pos hp hq)]
  exact div_le_div_of_nonneg_left (abs_nonneg _) (by positivity)
    ((sq c).trans_le (mul_le_mul hx hy hc.le hp.le))

theorem simplex_regular (ha : 0 < a) (hab : a ≤ b) (hb : b < 1) :
    ∃ c C γ : ℝ, 0 < c ∧ 0 < C ∧ γ ∈ Ioo (0:ℝ) 1 ∧
      (∀ v ∈ Icc a b, DifferentiableAt ℝ (deriv (simplex μ)) v ∧
        -deriv (deriv (simplex μ)) v ∈ Icc c C) ∧
      ∀ v ∈ Icc a b, ∀ w ∈ Icc a b,
        |deriv (deriv (simplex μ)) v - deriv (deriv (simplex μ)) w| ≤ C*|v-w|^γ := by
  let z := deriv (simplex μ)
  let q := deriv (deriv (intercept (simplex μ)))
  let R := max |z a| |z b|
  have hR : 0 ≤ R := (abs_nonneg _).trans (le_max_left ..)
  have HI {x : ℝ} (hx : x ∈ Icc a b) : x ∈ Ioo (0:ℝ) 1 :=
    ⟨ha.trans_le hx.1,hx.2.trans_lt hb⟩
  have hz {x : ℝ} (hx : x ∈ Icc a b) : |z x| ≤ R := by
    have hm := (strictAntiOn_deriv_simplex hμ).antitoneOn
    exact abs_le.mpr ⟨(neg_le_neg (le_max_right _ _)).trans
        ((neg_abs_le (z b)).trans (hm (HI hx) (HI (right_mem_Icc.mpr hab)) hx.2)),
      (hm (HI (left_mem_Icc.mpr hab)) (HI hx) hx.1).trans ((le_abs_self _).trans (le_max_left ..))⟩
  obtain ⟨c,C,γ,hc,hC,hγ,hq,hh⟩ := intercept_regular hμ hr hR
  let K := C*c⁻¹^γ/c^2
  have hk : 0 < K := by unfold K; positivity
  have hlo : ∀ d, |d| ≤ R → c ≤ q d := fun d hd => (hq d hd).2.1
  refine ⟨C⁻¹,max c⁻¹ K,γ,by positivity,lt_max_of_lt_right hk,hγ,?_,?_⟩
  · intro v hv
    have hu := (hq _ (hz hv)).2
    have hs := simplex_second hμ hr (HI hv)
    refine ⟨hs.differentiableAt,?_⟩
    rw [hs.deriv,neg_neg]
    exact ⟨inv_anti₀ (hc.trans_le hu.1) hu.2,
      (inv_anti₀ hc hu.1).trans (le_max_left ..)⟩
  intro v hv w hw
  have hn := velocity_lower hμ hr hlo (hz hv) (hz hw)
  unfold z at hn
  rw [velocity_deriv_simplex hμ (HI hv),velocity_deriv_simplex hμ (HI hw)] at hn
  have hn' : |z v-z w| ≤ c⁻¹ * |v-w| := by
    rw [le_inv_mul_iff₀ hc]
    exact hn
  rw [(simplex_second hμ hr (HI hv)).deriv,(simplex_second hμ hr (HI hw)).deriv]
  refine (reciprocal hc (hlo _ (hz hv)) (hlo _ (hz hw))).trans ?_
  have h₁ := (hh _ (hz hv) _ (hz hw)).trans
    (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow (abs_nonneg _) hn' hγ.1.le) hC.le)
  rw [Real.mul_rpow (by positivity : 0 ≤ c⁻¹) (abs_nonneg _)] at h₁
  exact (div_le_div_of_nonneg_right h₁ (sq_nonneg c)).trans
    ((show C * (c⁻¹^γ * |v-w|^γ)/c^2 = K * |v-w|^γ by unfold K; ring).trans_le
      (mul_le_mul_of_nonneg_right (le_max_right ..) (by positivity)))

end LPP.Curvature
