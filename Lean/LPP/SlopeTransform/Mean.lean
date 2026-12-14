module

public import LPP.SlopeTransform.Real
public import LPP.NormalizedEquilibrium.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-! # Passage to the mean of the full height change on the diagonal, p. 161 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.SlopeTransform
open Landscape ParabolicBox Evolution HeightChange LocalChange TwoSided BrownianSupport BrownianTilt

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r s y z l ε : ℝ} {K : Sheet} {f : Curve} {hh : 0 < h}

private theorem limit_of_error {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {X : Ω → ℝ} {Y : ℝ → Ω → ℝ} {C c : ℝ}
    (hx : Integrable X P) (hy : ∀ r ≥ (1:ℝ), Measurable (Y r))
    (hb : ∀ r ≥ (1:ℝ), ∀ w, |Y r w| ≤ r) (hc : 0 < c)
    (he : ∀ r ≥ (1:ℝ), P.real {w | Y r w ≠ X w} ≤ C * Real.exp (-c*r)) :
    Tendsto (fun r => ∫ w, Y r w ∂P) atTop (𝓝 (∫ w, X w ∂P)) := by
  let E (r : ℝ) := {w | Y r w ≠ X w}
  have h₀ : Tendsto (fun r => C * Real.exp (-c*r)) atTop (𝓝 0) := by
    simpa only [Function.comp_def,neg_mul,mul_zero,id_eq] using
      (Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop hc)).const_mul C
  have h₁ : Tendsto (fun r => P.real (E r)) atTop (𝓝 0) :=
    squeeze_zero' (.of_forall fun _ => measureReal_nonneg)
      ((eventually_ge_atTop 1).mono he) h₀
  have h₂ : Tendsto (P ∘ E) atTop (𝓝 0) := by
    simpa only [Function.comp_def,ofReal_measureReal (measure_ne_top _ _),ENNReal.ofReal_zero]
      using ENNReal.tendsto_ofReal h₁
  have h₃ : Tendsto (fun r => r * (C * Real.exp (-c*r))) atTop (𝓝 0) := by
    simpa only [Real.rpow_one,mul_left_comm C,mul_zero] using
      (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero 1 c hc).const_mul C
  have h₄ : Tendsto (fun r => ∫ w in E r, Y r w ∂P) atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    refine squeeze_zero' (.of_forall fun _ => norm_nonneg _) ?_ h₃
    filter_upwards [eventually_ge_atTop 1] with r hr
    exact (norm_setIntegral_le_of_norm_le_const (measure_lt_top _ _)
      (fun w _ => (Real.norm_eq_abs _).trans_le (hb r hr w))).trans
        (mul_le_mul_of_nonneg_left (he r hr) (zero_le_one.trans hr))
  rw [← tendsto_sub_nhds_zero_iff]
  have hi := h₄.sub (hx.tendsto_setIntegral_nhds_zero h₂)
  rw [sub_zero] at hi
  refine hi.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with r hr
  have hY : Integrable (Y r) P := Integrable.of_bound (hy r hr).aestronglyMeasurable r
    (.of_forall fun w => (Real.norm_eq_abs _).trans_le (hb r hr w))
  rw [← integral_sub hY.integrableOn hx.integrableOn,← integral_sub hY hx]
  exact setIntegral_eq_integral_of_forall_compl_eq_zero fun w hw => sub_eq_zero.mpr (not_not.mp hw)

theorem limit_mean (hW : IsBrownian W) (hT : T2 ν) (ht : T3 ν) (hh : 0 < h) (m : ℝ) :
    Tendsto (fun r => ∫ w, value hh r (line m) 0 w ∂WK W ν) atTop (𝓝 (m^2/4)) := by
  obtain ⟨C,c,htail⟩ := tails hW hT |m|
  obtain ⟨hi,hm⟩ := NormalizedEquilibrium.mean_change ht hW hh m 0
  have he (w : Curve) : input m w = input 0 w + line m := by ext x; simp [line]
  simp_rw [he] at hi hm
  rw [← hm]
  exact limit_of_error hi (fun r hr => measurable_value hh (zero_le_one.trans hr) _ _)
    (fun r hr _ => abs_truncated (zero_le_one.trans hr) _ _ _) htail.rate
    (fun _ hr => htail.error hh (lipschitz_line m) 0 hr)

end LPP.SlopeTransform
