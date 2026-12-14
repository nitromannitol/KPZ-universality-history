module

public import LPP.Record.EntropyBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Exponential sums over anchored lists of integers, pp. 80–81 -/

@[expose] public section
noncomputable section
open MeasureTheory
open scoped ENNReal

namespace LPP.Record

private theorem step_product (f : ℤ → ℝ≥0∞) (q : ℕ) :
    (∑' a : Fin q → ℤ, ∏ i, f (a i)) = (∑' j : ℤ, f j)^q := by
  induction q with
  | zero => simp
  | succ q ih =>
    rw [← (Fin.consEquiv (fun _ : Fin (q+1) => ℤ)).tsum_eq,tsum_prod']
    simp only [Fin.prod_univ_succ,Fin.consEquiv_apply,Fin.cons_zero,Fin.cons_succ,
      ENNReal.tsum_mul_left,ih,ENNReal.tsum_mul_right,pow_succ']

/-- Summing a weight for each deterministic list costs a constant to
the power of the number of slabs. -/
theorem variation_sum {δ : ℝ} (hδ : 0 < δ) :
    ∃ K : ℝ, 1 ≤ K ∧ ∀ q : ℕ,
      (∑' k : IndexList q, ENNReal.ofReal (Real.exp (-δ * variation k.val))) ≤
        ENNReal.ofReal (K^q) := by
  obtain ⟨K,hK,hs⟩ := Tube.exists_tsum_exp_int hδ
  let f (j : ℤ) := ENNReal.ofReal (Real.exp (-δ * |(j:ℝ)|))
  have hf : (∑' j, f j) ≤ ENNReal.ofReal K := by
    refine le_trans (tsum_le_tsum fun j => ?_) hs
    exact ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr (by linarith only [hδ]))
  refine ⟨K,hK,?_⟩
  intro q
  have he (k : IndexList q) :
      ENNReal.ofReal (Real.exp (-δ * variation k.val)) = ∏ i, f (steps k i) := by
    rw [variation,Finset.mul_sum,Real.exp_sum,ENNReal.ofReal_prod_of_nonneg
      (fun _ _ => (Real.exp_pos _).le)]
    simp [f,steps]
  simp_rw [he]
  refine (tsum_comp_le_tsum_of_injective (steps_injective q)
    (fun a : Fin q → ℤ => ∏ i, f (a i))).trans ?_
  rw [step_product,ENNReal.ofReal_pow (zero_le_one.trans hK)]
  exact pow_le_pow_left' hf _

end LPP.Record
