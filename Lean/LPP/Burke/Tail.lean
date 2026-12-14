module

public import Mathlib.Probability.Distributions.Exponential
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Exponential residual lifetimes -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

theorem tail_ext {μ ν : Measure ℝ} [IsFiniteMeasure μ]
    (h1 : μ univ = ν univ) (h : ∀ t : ℝ, μ (Ioi t) = ν (Ioi t)) : μ = ν := by
  have : IsFiniteMeasure ν := ⟨by rw [← h1]; exact measure_lt_top μ _⟩
  refine Measure.ext_of_Iic _ _ fun t => ?_
  rw [← compl_Ioi, measure_compl measurableSet_Ioi (measure_ne_top μ _),
    measure_compl measurableSet_Ioi (measure_ne_top ν _), h1, h]

theorem survival (hp : 0 < p) (t : ℝ) :
    expMeasure p (Ioi t) = ENNReal.ofReal (Real.exp (-(p * max t 0))) := by
  have := isProbabilityMeasure_expMeasure hp
  rw [← ofReal_measureReal, ← compl_Iic, probReal_compl_eq_one_sub measurableSet_Iic,
    ← cdf_eq_real, cdf_expMeasure_eq hp]
  by_cases ht : 0 ≤ t
  · rw [ite_eq_left ht, max_eq_left ht, sub_sub_cancel]
  · simp [ite_eq_right ht, max_eq_right (le_of_not_ge ht)]

/-- Conditional on exceeding a threshold, the residual lifetime is exponential. -/
theorem residual (hp : 0 < p) {t : ℝ} (ht : 0 ≤ t) :
    ((expMeasure p).restrict (Ioi t)).map (fun x => x-t) =
      ENNReal.ofReal (Real.exp (-(p*t))) • expMeasure p := by
  have := isProbabilityMeasure_expMeasure hp
  refine tail_ext ?_ fun x => ?_
  · simp [Measure.map_apply (by fun_prop : Measurable (fun x : ℝ => x-t)) MeasurableSet.univ,
      survival hp t, max_eq_left ht]
  have he : (fun y => y-t) ⁻¹' Ioi x ∩ Ioi t = Ioi (max x 0+t) := by
    ext y
    simp only [mem_inter_iff, mem_preimage, mem_Ioi, ← lt_sub_iff_add_lt, max_lt_iff]
    simp [sub_pos]
  rw [Measure.map_apply (by fun_prop) measurableSet_Ioi,
    Measure.restrict_apply (measurableSet_Ioi.preimage (by fun_prop)), he, survival hp,
    max_eq_left (by positivity), smul_apply, smul_eq_mul, survival hp,
    ← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add]
  congr 2
  ring


theorem expMeasure_div (hp : 0 < p) :
    (expMeasure 1).map (fun x => x/p) = expMeasure p := by
  have := isProbabilityMeasure_expMeasure hp
  have := isProbabilityMeasure_expMeasure zero_lt_one
  refine tail_ext (by rw [Measure.map_apply (by fun_prop) MeasurableSet.univ,
    preimage_univ,measure_univ,measure_univ]) fun t => ?_
  have he : (fun y => y/p) ⁻¹' Ioi t = Ioi (p*t) := by
    ext y
    simp only [mem_preimage,mem_Ioi,lt_div_iff₀ hp,mul_comm t]
  rw [Measure.map_apply (by fun_prop) measurableSet_Ioi,he,survival zero_lt_one,
    one_mul,survival hp,mul_max_of_nonneg _ _ hp.le,mul_zero]

end LPP.Burke
