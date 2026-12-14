module

public import LPP.Model.Density
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Nonuniform examples of condition (B), pp. 1–2 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace LPP.Examples


def power (a x : ℝ) := a * x^(a-1)

variable {a η : ℝ}

theorem power_density (ha : 0 < a) (ha' : a < 1) :
    Density (power a) (fun x => x^a) where
  measurable := by unfold power; fun_prop
  pos x hx := mul_pos ha (Real.rpow_pos_of_pos hx.1 _)
  int := (intervalIntegral.intervalIntegrable_rpow' (a := 0) (b := 1)
    (r := a-1) (by linarith)).1.const_mul a
  integral x hx := by
    rw [← intervalIntegral.integral_of_le hx.1]
    unfold power
    rw [intervalIntegral.integral_const_mul, integral_rpow (Or.inl (by linarith)),
      sub_add_cancel,Real.zero_rpow ha.ne',sub_zero,mul_div_cancel₀ _ ha.ne']
  one := Real.one_rpow a
  concave := (Real.concaveOn_rpow ha.le ha'.le).subset Icc_subset_Ici_self (convex_Icc _ _)

theorem power_memLp (ha : 0 < a) (ha' : a < 1) (hη : 0 < η) (hη' : η < a / (1-a)) :
    MemLp (power a) (ENNReal.ofReal (1+η)) (volume.restrict (Ioc 0 1)) := by
  have hp : 0 < 1+η := by positivity
  have he : -1 < (a-1)*(1+η) := by
    nlinarith [(lt_div_iff₀ (sub_pos.mpr ha')).mp hη']
  apply (integrable_norm_rpow_iff (power_density ha ha').measurable.aestronglyMeasurable
    (ENNReal.ofReal_pos.mpr hp).ne' ENNReal.ofReal_ne_top).mp
  rw [ENNReal.toReal_ofReal hp.le]
  refine ((intervalIntegral.intervalIntegrable_rpow' (a := 0) (b := 1) he).1.const_mul
    (a^(1+η))).congr ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with x hx
  dsimp [power]
  rw [abs_of_nonneg (mul_pos ha (Real.rpow_pos_of_pos hx.1 _)).le,
    Real.mul_rpow ha.le (Real.rpow_nonneg hx.1.le _),Real.rpow_mul hx.1.le]

theorem power_conditionB (ha : 0 < a) (ha' : a < 1) :
    letI := (power_density ha ha').probability
    ConditionB (law (power a)) := by
  let := (power_density ha ha').probability
  have h := div_pos ha (sub_pos.mpr ha')
  exact (power_density ha ha').conditionB (half_pos h)
    (power_memLp ha ha' (half_pos h) (half_lt_self h))

theorem power_cdf (ha : 0 < a) (ha' : a < 1) {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) :
    letI := (power_density ha ha').probability
    cdf (law (power a)) x = x^a := by
  let := (power_density ha ha').probability
  rw [(power_density ha ha').cdf_eq hx.1, min_eq_left hx.2]

end LPP.Examples
