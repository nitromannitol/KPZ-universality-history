module

public import LPP.LandscapeBounds.Penalty
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Corrected score tails simultaneous over a strip and all subintervals -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.LandscapeBounds
open Landscape ParabolicBox

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h s t u v x y z r a c C : ℝ} {hh : 0 < h}

open Real

theorem corrected_tail (hb : Bounds ν) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ r : ℝ, 1 ≤ r → ∀ a : ℝ, 0 < a →
      (ν : Measure Landscape.Field).real {M | ¬ corrected r a M} ≤
        C * exp (-c*a^(3/2:ℝ)) := by
  obtain ⟨C,c,hC,hc,he⟩ := hb.tail
  refine ⟨C,c/100^(3/2:ℝ),hC,by positivity,?_⟩
  intro r hr a ha
  have hp : 0 < a/100 := by positivity
  refine le_trans (measureReal_mono ?_) ((he _ hp).trans_eq ?_)
  · intro M hM h
    apply hM
    convert bounded.corrected h hp.le hr using 1
    ring
  rw [div_rpow ha.le (by norm_num)]
  congr 2
  ring

theorem exponential_corrected_tail (hb : Bounds ν) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ r : ℝ, 1 ≤ r → ∀ a : ℝ, 0 < a →
      (ν : Measure Landscape.Field).real {M | ¬ corrected r a M} ≤
        C * exp (-c*a) := by
  obtain ⟨C,c,hC,hc,he⟩ := corrected_tail hb
  refine ⟨C*exp c,c,by positivity,hc,?_⟩
  intro r hr a ha
  refine (he r hr a ha).trans ?_
  have hp : a-1 ≤ a^(3/2:ℝ) := by
    rcases le_total a 1 with h|h
    · exact (sub_nonpos.mpr h).trans (by positivity)
    exact (sub_le_self _ zero_le_one).trans
      (self_le_rpow_of_one_le h (by norm_num))
  rw [mul_assoc,← exp_add]
  apply mul_le_mul_of_nonneg_left _ hC.le
  rw [exp_le_exp]
  linarith only [mul_le_mul_of_nonneg_left hp hc.le]

end LPP.LandscapeBounds
