module
public import LPP.Growth.FirstHeightBasic
import Mathlib.Tactic.Linarith

/-! A reference height bounds both the first-crossing height and its cost. -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Growth
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a N : ℤ} {p K : ℝ} {i j : ℕ}

theorem firstHeight_bounds (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (ha : 0 < a) (hN : 0 < N) (haN : a ≤ N) (hK : 1 < K)
    (hj : K ^ j * costScale μ p ha ≤ firstConstant * costScale μ p hN) :
    a ≤ firstHeight μ p ha K j ∧ firstHeight μ p ha K j ≤ 2 * N ∧
    K ^ j * costScale μ p ha ≤ costScale μ p (firstHeight_pos μ p ha K j) ∧
    costScale μ p (firstHeight_pos μ p ha K j) ≤ 4 * K ^ j * costScale μ p ha := by
  obtain ⟨n,hn,hn'⟩ := exists_doubled ha haN
  have hd := short_scale_le hμ hp (doubled_pos ha n) hN hn
  have he : K ^ j * costScale μ p ha ≤ costScale μ p (doubled_pos ha n) := by
    refine hj.trans ?_
    rw [firstConstant, inv_mul_le_iff₀ (by linarith [shortCost_nonneg])]
    exact hd
  refine ⟨le_firstHeight μ p ha K j, ?_, ?_, firstHeight_upper hμ hp ha hK j⟩
  · exact (mul_le_mul_of_nonneg_right
      (pow_le_pow_right₀ (by norm_num : (1 : ℤ) ≤ 2) (firstExponent_le he)) ha.le).trans hn'
  · exact Nat.sInf_mem
      (s := {r : ℕ | K ^ j * costScale μ p ha ≤ costScale μ p (doubled_pos ha r)}) ⟨n,he⟩

theorem firstHeight_mono (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (ha : 0 < a) (hN : 0 < N) (haN : a ≤ N) (hK : 1 < K)
    (hj : K ^ j * costScale μ p ha ≤ firstConstant * costScale μ p hN) (hij : i ≤ j) :
    firstHeight μ p ha K i ≤ firstHeight μ p ha K j := by
  have h := (firstHeight_bounds hμ hp ha hN haN hK hj).2.2.1
  have he : firstExponent μ p ha K i ≤ firstExponent μ p ha K j :=
    firstExponent_le ((mul_le_mul_of_nonneg_right
      (pow_le_pow_right₀ hK.le hij) (costScale_pos hμ hp ha).le).trans h)
  exact mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num) he) ha.le

end LPP.Growth

