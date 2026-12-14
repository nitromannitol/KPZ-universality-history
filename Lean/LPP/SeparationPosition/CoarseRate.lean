module

public import LPP.SeparationPosition.PairTail
public import LPP.SeparationLaw.Range
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Choosing a polynomial threshold for the whole segment, pp. 110–111 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter Real
open scoped Topology

namespace LPP.SeparationPosition

variable {B ω γ L P R K d c χ D : ℝ}

theorem score_threshold {ε : ℝ} (hε : 0 < ε) (hL : 0 < L) :
    ∀ᶠ n : ℝ in atTop, L*(1+log n) ≤ 2*n^ε := by
  have ht := (isLittleO_log_rpow_atTop hε).bound (show 0 < L⁻¹ from by positivity)
  filter_upwards [ht, (tendsto_rpow_atTop hε).eventually (eventually_ge_atTop L),
    eventually_ge_atTop 1] with n hn hl hn₁
  have h₁ := log_nonneg hn₁
  have h₂ : 0 ≤ n^ε := Real.rpow_nonneg (zero_le_one.trans hn₁) _
  rw [Real.norm_eq_abs,Real.norm_eq_abs,abs_of_nonneg h₁,abs_of_nonneg h₂,
    le_inv_mul_iff₀ hL] at hn
  linarith only [hl,hn]

theorem failure_threshold {ε : ℝ} (hε : 0 < ε) (hc : 0 < c)
    (hχ : 0 < χ) (D : ℝ) :
    ∀ᶠ n : ℝ in atTop, d*exp (-c*(n^ε)^χ) ≤ n^(-D) := by
  have he := mul_pos hε hχ
  have ht := ((tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero (D/(ε*χ)) c hc).comp
    (tendsto_rpow_atTop he)).const_mul d
  rw [mul_zero] at ht
  filter_upwards [ht.eventually (gt_mem_nhds zero_lt_one),eventually_gt_atTop 0]
    with n hn hn'
  simp only [Function.comp_apply,← Real.rpow_mul hn'.le,mul_div_cancel₀ _ he.ne'] at hn
  rw [← Real.rpow_mul hn'.le,Real.rpow_neg hn'.le,← one_div,le_div_iff₀ (by positivity)]
  exact le_trans (le_of_eq (by ring : d * exp (-c*n^(ε*χ)) * n^D =
    d * (n^D * exp (-c*n^(ε*χ))))) hn.le

theorem width_threshold {ε : ℝ} (hω : 0 < ω) (hγ : ε*P+γ < ω) :
    ∀ᶠ n : ℝ in atTop, ∀ T : ℝ, n ≤ 4*T →
      R*(n^ε)^P * (B*T^(1-ω)) ≤ T*n^(-γ) := by
  have ht := (tendsto_rpow_atTop (sub_pos.mpr hγ)).eventually
    (eventually_ge_atTop (R*B*4^ω))
  filter_upwards [ht,eventually_gt_atTop 0] with n hn hn' T hT
  have hT' : 0 < T := by linarith
  change R*B*4^ω ≤ n^(ω-(ε*P+γ)) at hn
  rw [rpow_sub hn',le_div_iff₀ (by positivity)] at hn
  have hu := hn.trans (Real.rpow_le_rpow hn'.le hT hω.le)
  rw [Real.mul_rpow (by norm_num) hT'.le,Real.rpow_add hn'] at hu
  rw [← Real.rpow_mul hn'.le,Real.rpow_sub hT',Real.rpow_one,Real.rpow_neg hn'.le]
  have h : R*B*n^(ε*P)*n^γ ≤ T^ω := by
    apply le_of_mul_le_mul_left _ (by positivity : (0:ℝ) < 4^ω)
    linarith only [hu]
  field_simp
  linarith only [h]

end LPP.SeparationPosition
