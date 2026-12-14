module

public import LPP.BrownianTilt.Basic
public import Mathlib.MeasureTheory.Integral.MeanInequalities
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The sixth moment and the five-sixths exponent in (14.6) -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BrownianTilt

open Evolution TwoSided BrownianSupport

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {T : ℝ → Ω → Ω} {X : Ω → ℝ} {D : ℝ}

theorem Tilt.mean (h : Tilt P T X D) (q : ℝ) :
    (∫⁻ w, weight q D (X w) ∂P) = 1 := by
  simpa using (h.law q (fun _ => 1) measurable_const).symm

theorem weight_power (q D x p : ℝ) :
    weight q D x ^ p = ENNReal.ofReal (Real.exp ((p^2-p)*q^2*D/2)) * weight (p*q) D x := by
  unfold weight
  rw [ENNReal.ofReal_rpow_of_pos (Real.exp_pos _),← Real.exp_mul,
    ← ENNReal.ofReal_mul (Real.exp_pos _).le,← Real.exp_add]
  congr 2
  ring

theorem Tilt.moment (h : Tilt P T X D) (q p : ℝ) :
    (∫⁻ w, weight q D (X w) ^ p ∂P) = ENNReal.ofReal (Real.exp ((p^2-p)*q^2*D/2)) := by
  simp_rw [weight_power]
  rw [lintegral_const_mul _ (f:=fun w => weight (p*q) D (X w)) ((measurable_weight ..).comp h.score),h.mean,mul_one]

theorem Tilt.bound (h : Tilt P T X D) (q : ℝ) {E : Set Ω} (hE : MeasurableSet E) :
    P.real (T q ⁻¹' E) ≤ Real.exp (5*q^2*D/2) * P.real E ^ (5/6:ℝ) := by
  have hpq : Real.HolderConjugate 6 (6/5) := Real.holderConjugate_iff.mpr (by norm_num)
  let F := E.indicator (fun _ : Ω => (1:ℝ≥0∞))
  have hF : Measurable F := measurable_const.indicator hE
  have he : (∫⁻ w, F w ^ (6/5:ℝ) ∂P) = P E := by
    have hpow (w : Ω) : F w ^ (6/5:ℝ) = F w := by
      by_cases h : w ∈ E
      · simp [F,h]
      simp [F,h,ENNReal.zero_rpow_of_pos (show 0 < (6/5:ℝ) by norm_num)]
    simp_rw [hpow]
    exact lintegral_indicator_one hE
  have hm : P (T q ⁻¹' E) = ∫⁻ w, F (T q w) ∂P := by
    rw [← Measure.map_apply (h.act q) hE,← lintegral_map hF (h.act q)]
    exact (lintegral_indicator_one hE).symm
  have hh := ENNReal.lintegral_mul_le_Lp_mul_Lq P hpq
    (f:=fun w => weight q D (X w)) (g:=F) ((measurable_weight q D).comp h.score).aemeasurable
    hF.aemeasurable
  rw [he,h.moment,show (1:ℝ) / (6 / 5) = 5/6 by norm_num,
    ENNReal.ofReal_rpow_of_pos (Real.exp_pos _),← Real.exp_mul,
    show ((6:ℝ)^2 - 6) * q^2 * D / 2 * (1/6) = 5*q^2*D/2 by ring,
    ← ofReal_measureReal (measure_ne_top P E),
    ENNReal.ofReal_rpow_of_nonneg measureReal_nonneg (by norm_num),
    ← ENNReal.ofReal_mul (Real.exp_pos _).le] at hh
  rw [← ENNReal.ofReal_le_ofReal_iff (by positivity),ofReal_measureReal,hm,h.law q F hF]
  exact hh

end LPP.BrownianTilt
