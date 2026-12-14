module

public import LPP.Variation.Entropy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Discarding high variation and bounding the number of retained lists -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Variation
open Record

theorem select_lists {a : ℝ} (ha : 0 < a) (P : ℝ) :
    ∃ D C : ℝ, 1 ≤ D ∧ 0 < C ∧ ∀ M : ℕ, 0 < M →
    ∃ S : Finset (Fin (M+1) → ℤ), (S.card:ℝ) ≤ Real.exp (C*M) ∧
      (∀ k ∈ S, variation k ≤ D*M) ∧
      ∀ {Ω : Type*} [MeasurableSpace Ω] (ν : Measure Ω) [IsProbabilityMeasure ν]
        (E : (Fin (M+1) → ℤ) → Set Ω),
        (∀ k, ν.real (E k) ≤ Real.exp (P*M-a*cost k)) →
        ν.real (⋃ k, {ω | ω ∈ E k ∧ k ∉ S}) ≤ Real.exp (-(M:ℝ)) := by
  let b := a/2
  have hb : 0 < b := half_pos ha
  obtain ⟨L,hL,h⟩ := index_sum hb
  let D := max 1 ((P+L+1)/b)
  have hD : 1 ≤ D := le_max_left ..
  have hd := zero_lt_one.trans_le hD
  have h₀ : P+L+1 ≤ b*D := (div_le_iff₀' hb).mp (le_max_right ..)
  refine ⟨D,L+b*D,hD,by positivity,?_⟩
  intro M hM
  obtain ⟨hs,hb'⟩ := h M hM
  obtain ⟨S,hcard,hmem⟩ := bounded_lists (D:=D) hb hs hb'
  refine ⟨S,hcard,fun k hk => (le_add_of_nonneg_left (abs_nonneg _)).trans
    ((hmem k).mp hk),?_⟩
  intro Ω inst ν hi E hp
  let U := Real.exp ((P-b*D)*M)
  have hU : 0 < U := Real.exp_pos _
  have h' (k : Fin (M+1) → ℤ) : ν.real {ω | ω ∈ E k ∧ k ∉ S} ≤ U*Real.exp (-b*cost k) := by
    by_cases hk : k ∈ S
    · simp only [hk,not_true_eq_false,and_false,ofPred_false,measureReal_empty]
      positivity
    refine (measureReal_mono (s₁:={ω | ω ∈ E k ∧ k ∉ S}) (s₂:=E k)
      (fun _ hw => hw.1) (measure_ne_top _ _)).trans ((hp k).trans ?_)
    unfold U
    rw [← Real.exp_add,Real.exp_le_exp]
    have hc := (lt_of_not_ge (mt (hmem k).mpr hk)).le
    unfold b
    linarith only [mul_le_mul_of_nonneg_left hc ha.le]

  refine le_trans (b:=U*(∑' k : Fin (M+1) → ℤ, Real.exp (-b*cost k))) ?_ ?_
  · have hn : 0 ≤ ∑' k : Fin (M+1) → ℤ, Real.exp (-b*cost k) :=
      tsum_nonneg (fun _ => (Real.exp_pos _).le)
    apply (ENNReal.ofReal_le_ofReal_iff (mul_nonneg hU.le hn)).mp
    rw [ofReal_measureReal,← tsum_mul_left,ENNReal.ofReal_tsum_of_nonneg
      (fun _ => mul_nonneg hU.le (Real.exp_pos _).le) (hs.mul_left U)]
    refine (measure_iUnion_le _).trans (tsum_le_tsum fun k => ?_)
    rw [← ofReal_measureReal (measure_ne_top _ _)]
    exact ENNReal.ofReal_le_ofReal (h' k)
  · refine (mul_le_mul_of_nonneg_left hb' hU.le).trans ?_
    unfold U
    rw [← Real.exp_add,Real.exp_le_exp]
    linarith only [mul_le_mul_of_nonneg_right h₀ (Nat.cast_nonneg M)]

end LPP.Variation
