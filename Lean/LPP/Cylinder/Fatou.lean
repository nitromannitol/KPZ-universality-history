module

public import LPP.Cylinder.Tests
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Recovering two-profile cylinders from averaged barrier tests, pp. 169–170 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Cylinder
open Landscape Evolution ProfileMeasure
open scoped ENNReal

variable {ν reference : ProbabilityMeasure Landscape.Field} {h : ℝ} {W : ProbabilityMeasure Curve}


variable {P Q : ProbabilityMeasure Curve} {A B : Data} {n : ℕ}

/-- Averaging over the two independent initial barriers factors. -/
def prob (P Q : ProbabilityMeasure Curve) (z : Pair) := test P z.1 * R (test Q) z.2

theorem measurable_prob (P Q : ProbabilityMeasure Curve) : Measurable (prob P Q) :=
  ((measurable_test P).comp measurable_fst).mul
    ((measurable_R (measurable_test Q)).comp measurable_snd)

theorem bound (hp : At A n P) (hq : At B n Q) (z : Pair) :
    prob P Q z ≤ (event A B).indicator 1 z := by
  rw [prob,R]
  by_cases he : z ∈ event A B
  · rw [indicator_of_mem he,Pi.one_apply]
    exact (mul_le_mul' (test_le_one P _) (test_le_one Q _)).trans_eq (one_mul _)
  rw [indicator_of_notMem he]
  by_cases ha : passes A z.1
  · rw [hq.zero (show ¬passes B (-z.2) from fun hb => he ⟨ha,hb⟩),mul_zero]
  rw [hp.zero ha,zero_mul]

private theorem sublinear_neg {f : Curve} (hf : Sublinear f) : Sublinear (-f) := by
  intro ε hε
  obtain ⟨C,hC,h⟩ := hf ε hε
  exact ⟨C,hC,fun x => by simpa only [ContinuousMap.neg_apply,abs_neg] using h x⟩

/-- Each test is bounded by the strict cylinder indicator, and is eventually
one on its interior. Fatou therefore suffices even for infinite total mass. -/
theorem recover (hW : TwoSided.IsBrownian W) (hT : ParabolicBox.T2 ν)
    (h : ℝ) {P Q : ℕ → ProbabilityMeasure Curve}
    (hp : ∀ n, At A n (P n)) (hq : ∀ n, At B n (Q n)) :
    joint W ν h (event A B) =
      liminf (fun n => ∫⁻ z, prob (P n) (Q n) z ∂joint W ν h) atTop := by
  rw [← lintegral_indicator_one (measurable_event A B)]
  refine le_antisymm ?_ ?_
  · refine le_trans (lintegral_mono_ae ?_)
      (lintegral_liminf_le (fun n => measurable_prob (P n) (Q n)))
    filter_upwards [sublinear_joint hW hT h] with z hz
    by_cases he : z ∈ event A B
    · rw [indicator_of_mem he,Pi.one_apply]
      refine le_of_eq (Tendsto.liminf_eq ?_).symm
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [test_eventually hp hz.1 he.1,test_eventually hq
        (sublinear_neg hz.2) he.2] with n h₁ h₂
      simp only [prob,R,h₁,h₂,one_mul]
    rw [indicator_of_notMem he]
    exact bot_le
  refine liminf_le_of_le (by isBoundedDefault) fun b hb => ?_
  obtain ⟨n,hn⟩ := hb.exists
  exact hn.trans (lintegral_mono (bound (hp n) (hq n)))

end LPP.Cylinder
