module

public import LPP.Record.TestBasic
import Mathlib.Tactic.Linarith

/-! # Second moments and centering of tube tests, pp. 81–82 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical

namespace LPP.Record

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {H : ℤ} (hH : 0 < H)
  (D F ρ R : ℝ) (l : ℕ) (z : ℤ)

theorem abs_test_le_one (ω : Site → ℝ) : |test μ p hH D F ρ R l z ω| ≤ 1 := by
  let E := testEvent μ p hH D F ρ R l z
  have hu : (iid μ).real E ≤ 1 := measureReal_le_one
  have hl : 0 ≤ (iid μ).real E := measureReal_nonneg
  change |E.indicator (fun _ => (1:ℝ)) ω - (iid μ).real E| ≤ 1
  rw [abs_le]
  by_cases hw : ω ∈ E <;> simp only [indicator_of_mem,indicator_of_notMem,hw,not_false_eq_true]
    <;> constructor <;> linarith only [hu,hl]

theorem abs_twinTest_le_one (w : Twin) : |twinTest μ p hH D F ρ R l z w| ≤ 1 :=
  abs_test_le_one ..

theorem memLp_test : MemLp (test μ p hH D F ρ R l z) 2 (iid μ) :=
  ((memLp_const (1:ℝ)).indicator (measurableSet_testEvent μ p hH D F ρ R l z).nullMeasurableSet).sub
    (memLp_const _)

theorem memLp_twinTest : MemLp (twinTest μ p hH D F ρ R l z) 2 ((iid μ).prod (iid μ)) :=
  (memLp_test μ p hH D F ρ R l z).comp_measurePreserving measurePreserving_fst

theorem integral_test : (∫ ω, test μ p hH D F ρ R l z ω ∂iid μ) = 0 := by
  have hm := measurableSet_testEvent μ p hH D F ρ R l z
  unfold test
  rw [integral_sub ((integrable_const _).indicator hm) (integrable_const _),
    integral_indicator_const _ hm,integral_const,probReal_univ,one_smul,smul_eq_mul,mul_one,sub_self]

theorem integral_twinTest :
    (∫ w, twinTest μ p hH D F ρ R l z w ∂(iid μ).prod (iid μ)) = 0 := by
  have h := integral_map_of_stronglyMeasurable (μ := (iid μ).prod (iid μ)) measurable_fst
    (measurable_test μ p hH D F ρ R l z).stronglyMeasurable
  rw [measurePreserving_fst.map_eq,integral_test] at h
  exact h.symm

theorem integral_twinTest_sq_le :
    (∫ w, twinTest μ p hH D F ρ R l z w ^ 2 ∂(iid μ).prod (iid μ)) ≤ 1 := by
  have hi := (memLp_twinTest μ p hH D F ρ R l z).integrable_sq
  refine (integral_mono hi (integrable_const (1:ℝ)) ?_).trans_eq ?_
  · intro w
    have hs := pow_le_pow_left₀ (abs_nonneg _) (abs_twinTest_le_one μ p hH D F ρ R l z w) 2
    simpa only [sq_abs,one_pow] using hs
  · simp

end LPP.Record

