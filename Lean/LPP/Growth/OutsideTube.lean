module

public import LPP.Growth.OutsideTubeBasic
public import LPP.Growth.FlatLimits
public import LPP.Tube.Comparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Removing the tube restriction at the original label, p. 69 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Growth.FlatSeq
open LowerTail Shape Tube

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ u : ℝ}
  (f : FlatSeq μ p₀ p₁) (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)

include hμ hp₀

/-- Uniform error for all heights at most 2m, before taking the limit in n. -/
theorem outside_tube_error {ε : ℝ} (hε : 0 < ε) :
    ∃ M : ℝ, 0 < M ∧ ∀ n : ℕ, ∀ {l : ℤ} (hl : 0 < l), l ≤ 2*f.m n →
      ∀ u : ℝ, 0 ≤ u →
      (iid μ).real {ω | u*f.A n < freeScore (f.p n) (price μ (f.p n)) hl ω} ≤
        (iid μ).real (originTube l (f.ρ n) (M*f.W n) (f.p n) (price μ (f.p n)) (u*f.A n)) + ε := by
  obtain ⟨B,c,C,hB,hc,hC,h⟩ := contact_estimates hμ hp₀ f.hI
  have ht : Tendsto (fun z : ℝ => C * Real.exp (-c*z)) atTop (𝓝 0) := by
    simpa only [neg_mul,mul_zero,Function.comp_def,id_eq] using
      (Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop hc)).const_mul C
  obtain ⟨z,hz,he⟩ := ((eventually_gt_atTop (0 : ℝ)).and (ht.eventually (gt_mem_nhds hε))).exists
  have he' : C * Real.exp (-c*z) < ε := he
  refine ⟨z*B/c,by positivity,?_⟩
  intro n l hl hlm u hu
  have ha := f.Apos hμ hp₀ n
  have hw : 0 < width μ (f.p n) (f.mpos n) := widthAt_pos hμ (f.label hp₀ n) le_rfl
  obtain ⟨hw',_,hh⟩ := h _ (f.hp n) (f.mpos n) le_rfl
  have hd := ((hh _ (f.hρ n)).2 0 z hz.le).trans he'.le
  refine (free_le_tube_add_deviation hμ (f.label hp₀ n) hl hlm hw (f.ρ n)
    ha hc hu ?_).trans (add_le_add le_rfl hd)
  have hwf : (width μ (f.p n) (f.mpos n) : ℝ) ≤ B * f.W n := by
    unfold W L
    change _ ≤ B * (f.A n * lengthRatio μ (f.p n) (scaleSlope μ (f.p n) (f.mpos n)))
    rw [lengthRatio_scaleSlope, ← show f.A n = costScale μ (f.p n) (f.mpos n) from rfl,
      mul_div_cancel₀ _ ha.ne']
    exact hw'
  refine (mul_le_mul_of_nonneg_left hwf hz.le).trans_eq ?_
  rw [← mul_assoc c, mul_div_cancel₀ _ hc.ne',mul_assoc]

theorem free_of_tube {l : ℕ → ℤ} (hl : ∀ n, 0 < l n)
    (hml : ∀ᶠ n in atTop, f.m n ≤ l n ∧ l n ≤ 2*f.m n) (hu : 0 < u)
    (htube : ∀ M : ℝ, 0 < M → Tendsto (fun n => iid μ
      (originTube (l n) (f.ρ n) (M*f.W n) (f.p n) (price μ (f.p n)) (u*f.A n))) atTop (𝓝 0)) :
    Tendsto (fun n => iid μ {ω | u*f.A n <
      freeScore (f.p n) (price μ (f.p n)) (hl n) ω}) atTop (𝓝 0) := by
  apply (ENNReal.tendsto_toReal_zero_iff (fun _ => measure_ne_top _ _)).mp
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨M,hM,h⟩ := f.outside_tube_error hμ hp₀ (half_pos hε)
  have ht := (ENNReal.tendsto_toReal_zero_iff (fun _ => measure_ne_top _ _)).mpr (htube M hM)
  filter_upwards [hml,ht.eventually (gt_mem_nhds (half_pos hε))] with n hn ht'
  rw [Real.dist_eq, sub_zero,abs_of_nonneg ENNReal.toReal_nonneg]
  refine (h n (hl n) hn.2 u hu.le).trans_lt ?_
  exact (add_lt_add_left ht' _).trans_eq (add_halves ε)

end LPP.Growth.FlatSeq
