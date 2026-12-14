module

public import LPP.Slab.RecordLarge
public import LPP.Slab.RecordCompare
public import LPP.LowerTail.Double
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The first dyadic height at a prescribed cost threshold, pp. 74–75 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p p₀ p₁ T δ c : ℝ} {s l H : ℤ}

/-- Among dyadic heights, s first reaches cost T. This definition does
not presume monotonicity of the cost with the height. -/
def FirstDyadic (μ : Measure ℝ) [IsProbabilityMeasure μ] (p T : ℝ) {s : ℤ}
    (hs : 0 < s) : Prop :=
  (∃ j : ℕ, s = 2^j) ∧ T ≤ costScale μ p hs ∧
    ∀ j : ℕ, (2:ℤ)^j < s → costScale μ p (dyadic_pos j) < T

/-- The dyadic predecessor bounds the cost overshoot by (3.10). -/
theorem FirstDyadic.upper {hs : 0 < s} (h : FirstDyadic μ p T hs)
    (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hs' : 1 < s) :
    costScale μ p hs ≤ 4*T := by
  obtain ⟨⟨j,rfl⟩,_,hj⟩ := h
  cases j with
  | zero => simp at hs'
  | succ i =>
    have he : (2:ℤ)^(i+1) = 2^i + 2^i := by rw [pow_succ',two_mul]
    have hi := dyadic_pos i
    have hh := hj i (by rw [he]; omega)
    simpa only [he] using (costScale_double hμ hp hi).trans
      (mul_le_mul_of_nonneg_left hh.le (by norm_num))

/-- Testing at the largest dyadic height no greater than l/2 ensures
that the first crossing lies at or below that height. -/
theorem firstDyadic_exists (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hl : 0 < l)
    (hfirst : costScale μ p (show (0:ℤ) < 1 by decide) < T)
    (hT : 4 * Growth.slopeFactor * T ≤ costScale μ p hl) :
    ∃ s : ℤ, ∃ hs : 0 < s, FirstDyadic μ p T hs ∧ 1 < s ∧ 2*s ≤ l ∧
      T ≤ costScale μ p hs ∧ costScale μ p hs ≤ 4*T := by
  have ht := (costScale_pos hμ hp (show (0:ℤ) < 1 by decide)).trans hfirst
  have hF := Growth.slopeFactor_one
  have hF' := Growth.slopeFactor_pos
  have hl' : 2 ≤ l := by
    by_contra! h
    have he : l = 1 := by omega
    subst l
    exact hfirst.not_ge ((le_mul_of_one_le_left ht.le (by linarith : 1 ≤ 4*Growth.slopeFactor)).trans hT)
  have hl'' : 1 ≤ (l:ℝ)/2 := by
    rw [le_div_iff₀ (by norm_num),one_mul]
    exact_mod_cast hl'
  obtain ⟨j,hlo,hhi⟩ := exists_nat_pow_near hl'' (by norm_num : 1 < (2:ℝ))
  have h₁ : 2 * (2:ℤ)^j ≤ l := by exact_mod_cast (le_div_iff₀' (by norm_num)).mp hlo
  have h₂ : l ≤ 4 * (2:ℤ)^j := by
    rw [pow_succ] at hhi
    have hv : (l:ℝ) ≤ 4 * (2:ℝ)^j := by linarith only [hhi]
    exact_mod_cast hv
  have hj := dyadic_pos j
  have hr : (l:ℝ) / ((2:ℤ)^j:ℤ) ≤ 4 :=
    (div_le_iff₀ (Int.cast_pos.mpr hj)).mpr (by exact_mod_cast h₂)
  have htest : T ≤ costScale μ p hj := by
    have hm := Growth.costScale_le_of_le_twice hμ hp hj hl (by omega)
    refine le_of_mul_le_mul_left (hT.trans (hm.trans ?_)) (by positivity)
    exact mul_le_mul_of_nonneg_right ((mul_le_mul_of_nonneg_left hr hF'.le).trans_eq
      (mul_comm ..)) (costScale_pos hμ hp hj).le
  let E := {i : ℕ | T ≤ costScale μ p (dyadic_pos i)}
  have hjE : j ∈ E := htest
  have h₀ : 0 ∉ E := by
    intro h
    change T ≤ costScale μ p (dyadic_pos 0) at h
    exact hfirst.not_ge (by simpa only [pow_zero] using h)
  have hi : sInf E ∈ E := Nat.sInf_mem ⟨j,hjE⟩
  have hi' : 0 < sInf E := Nat.pos_of_ne_zero (fun h => h₀ (h ▸ hi))
  have hh : FirstDyadic μ p T (dyadic_pos (sInf E)) := by
    refine ⟨⟨sInf E,rfl⟩,hi,?_⟩
    intro k hk
    by_contra! h
    exact hk.not_ge (pow_le_pow_right₀ (by norm_num) (Nat.sInf_le (show k ∈ E from h)))
  have hs : 1 < (2:ℤ)^(sInf E) := one_lt_pow₀ (by norm_num) hi'.ne'
  refine ⟨_,dyadic_pos (sInf E),hh,hs,?_,hh.2.1,hh.upper hμ hp hs⟩
  exact (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num) (Nat.sInf_le hjE))
    (by norm_num : (0:ℤ) ≤ 2)).trans h₁

end LPP.Slab
