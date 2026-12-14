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


def step (x : ℝ) := 1/2 + (Ioc (0:ℝ) (1/2)).indicator (fun _ => (1:ℝ)) x

theorem step_left {x : ℝ} (hx : x ∈ Ioc (0:ℝ) (1/2)) : step x = 3/2 := by
  simp only [step,indicator_of_mem hx]
  norm_num

theorem step_right {x : ℝ} (hx : 1/2 < x) : step x = 1/2 := by
  have h : x ∉ Ioc (0:ℝ) (1/2) := fun hx' => hx.not_ge hx'.2
  rw [step,indicator_of_notMem h,add_zero]

theorem step_bounds (x : ℝ) : 1/2 ≤ step x ∧ step x ≤ 3/2 := by
  by_cases hx : x ∈ Ioc (0:ℝ) (1/2)
  · rw [step_left hx]
    norm_num
  rw [step,indicator_of_notMem hx,add_zero]
  norm_num

theorem step_density : Density step (fun x => x/2 + min x (1/2)) where
  measurable := measurable_const.add (measurable_const.indicator measurableSet_Ioc)
  pos x _ := lt_of_lt_of_le (by norm_num) (step_bounds x).1
  int := by
    exact (integrableOn_const (measure_Ioc_lt_top.ne)).add
      ((integrableOn_const (measure_Ioc_lt_top.ne)).indicator measurableSet_Ioc)
  integral x hx := by
    have h₁ : IntegrableOn (fun _ : ℝ => (1:ℝ)/2) (Ioc 0 x) :=
      integrableOn_const (measure_Ioc_lt_top.ne)
    have h₂ : IntegrableOn ((Ioc (0:ℝ) (1/2)).indicator (fun _ => (1:ℝ))) (Ioc 0 x) :=
      (integrableOn_const (measure_Ioc_lt_top.ne)).indicator measurableSet_Ioc
    unfold step
    rw [integral_add h₁ h₂,setIntegral_indicator measurableSet_Ioc,Ioc_inter_Ioc,
      max_self,setIntegral_const,setIntegral_const,Real.volume_real_Ioc,Real.volume_real_Ioc,
      sub_zero,sub_zero,max_eq_left hx.1,max_eq_left (le_min hx.1 (by norm_num))]
    simp only [smul_eq_mul]
    ring
  one := by norm_num
  concave := by
    refine ⟨convex_Icc _ _,?_⟩
    intro x hx y hy a b ha hb hab
    simp only [smul_eq_mul]
    have h₁ := mul_le_mul_of_nonneg_left (min_le_left x (1/2)) ha
    have h₂ := mul_le_mul_of_nonneg_left (min_le_left y (1/2)) hb
    have h₃ := mul_le_mul_of_nonneg_left (min_le_right x (1/2)) ha
    have h₄ := mul_le_mul_of_nonneg_left (min_le_right y (1/2)) hb
    rcases le_total (a*x+b*y) (1/2) with h|h
    · rw [min_eq_left h]
      linarith only [h₁,h₂]
    · rw [min_eq_right h]
      linarith only [hab,h₃,h₄]

instance : IsProbabilityMeasure (law step) := step_density.probability

theorem step_conditionB : ConditionB (law step) := by
  apply step_density.conditionB zero_lt_one
  apply MemLp.of_bound step_density.measurable.aestronglyMeasurable (3/2)
  refine Eventually.of_forall (fun x => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (le_trans (by norm_num) (step_bounds x).1)]
  exact (step_bounds x).2

end LPP.Examples
