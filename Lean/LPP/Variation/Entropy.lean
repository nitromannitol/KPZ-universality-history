module

public import LPP.Variation.Basic
public import LPP.Record.EntropySum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Summing the cost of recorded indices, p. 101 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.Variation
open Record

variable {M : ℕ} {a : ℝ}

/-- Charging the first index as a jump from zero lets us sum over all
integer lists, including those not starting at the origin. -/
def cost (k : Fin (M+1) → ℤ) : ℝ := |(k 0:ℝ)| + variation k

def anchor (k : Fin (M+1) → ℤ) : IndexList (M+1) :=
  ⟨Fin.cons (α:=fun _ => ℤ) 0 k,by simp⟩

theorem anchor_injective (M : ℕ) : Function.Injective (anchor (M:=M)) := by
  intro k l he
  funext i
  have hh := congrArg (fun z : IndexList (M+1) => z.val i.succ) he
  simpa only [anchor,Fin.cons_succ] using hh

theorem anchor_variation (k : Fin (M+1) → ℤ) : variation (anchor k).val = cost k := by
  rw [variation,Fin.sum_univ_succ]
  simp [cost,variation,anchor,Fin.castSucc_succ]

theorem index_sum (ha : 0 < a) :
    ∃ L : ℝ, 0 < L ∧ ∀ M : ℕ, 0 < M →
      Summable (fun k : Fin (M+1) → ℤ => Real.exp (-a*cost k)) ∧
      (∑' k : Fin (M+1) → ℤ, Real.exp (-a*cost k)) ≤ Real.exp (L*M) := by
  obtain ⟨K,hK,h⟩ := variation_sum ha
  have hK' := zero_lt_one.trans_le hK
  refine ⟨2*K,by positivity,?_⟩
  intro M hM
  have he := (tsum_comp_le_tsum_of_injective (anchor_injective M) (fun k : IndexList (M+1) =>
    ENNReal.ofReal (Real.exp (-a * variation k.val)))).trans (h (M+1))
  simp only [anchor_variation] at he
  have hs : Summable (fun k : Fin (M+1) → ℤ => Real.exp (-a*cost k)) := by
    simpa only [ENNReal.toReal_ofReal (Real.exp_pos _).le] using
      ENNReal.summable_toReal (he.trans_lt ENNReal.ofReal_lt_top).ne
  refine ⟨hs,?_⟩
  rw [← ENNReal.ofReal_tsum_of_nonneg (fun _ => (Real.exp_pos _).le) hs] at he
  refine ((ENNReal.ofReal_le_ofReal_iff (by positivity)).mp he).trans ?_
  have hm : (1:ℝ) ≤ M := by exact_mod_cast hM
  refine (pow_le_pow_left₀ hK'.le ((le_add_of_nonneg_right zero_le_one).trans
    (Real.add_one_le_exp K)) (M+1)).trans ?_
  rw [← Real.exp_nat_mul,Real.exp_le_exp,Nat.cast_succ]
  linarith only [mul_le_mul_of_nonneg_left hm hK'.le]

theorem bounded_lists {D L : ℝ} (ha : 0 < a)
    (hs : Summable (fun k : Fin (M+1) → ℤ => Real.exp (-a*cost k)))
    (hb : (∑' k : Fin (M+1) → ℤ, Real.exp (-a*cost k)) ≤ Real.exp (L*M)) :
    ∃ S : Finset (Fin (M+1) → ℤ), (S.card:ℝ) ≤ Real.exp ((L+a*D)*M) ∧
      ∀ k, k ∈ S ↔ cost k ≤ D*M := by
  let E := {k : Fin (M+1) → ℤ | cost k ≤ D*M}
  have hf : E.Finite := by
    have he := hs.tendsto_cofinite_zero.eventually (Iio_mem_nhds (Real.exp_pos (-a*(D*M))))
    refine (Filter.mem_cofinite.mp he).subset ?_
    intro k hk he'
    exact not_lt_of_ge (Real.exp_le_exp.mpr
      (mul_le_mul_of_nonpos_left hk (neg_nonpos.mpr ha.le))) he'
  refine ⟨hf.toFinset,?_,fun _ => hf.mem_toFinset⟩
  have hsum := (hs.sum_le_tsum hf.toFinset (fun _ _ => (Real.exp_pos _).le)).trans hb
  have he : (∑ _k ∈ hf.toFinset, Real.exp (-a*(D*M))) ≤ Real.exp (L*M) := by
    refine (Finset.sum_le_sum ?_).trans hsum
    intro k hk
    exact Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left
      (show cost k ≤ D*M from hf.mem_toFinset.mp hk) (neg_nonpos.mpr ha.le))
  rw [Finset.sum_const,nsmul_eq_mul] at he
  apply le_of_mul_le_mul_right _ (Real.exp_pos (-a*(D*M)))
  refine he.trans_eq ?_
  rw [← Real.exp_add]
  congr 1
  ring

end LPP.Variation
