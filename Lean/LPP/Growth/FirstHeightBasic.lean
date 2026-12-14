module
public import LPP.LowerTail.ScaleBounds
public import LPP.LowerTail.Double
import Mathlib.Tactic.Linarith

/-! First crossing of a prescribed cost level at a dyadic multiple of the base. -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Growth
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a N : ℤ} {p K : ℝ} {i j : ℕ}

abbrev firstConstant : ℝ := (shortCost + 2)⁻¹

theorem firstConstant_pos : 0 < firstConstant :=
  inv_pos.mpr (by linarith [shortCost_nonneg])

theorem firstConstant_le_one : firstConstant ≤ 1 :=
  inv_le_one_of_one_le₀ (by linarith [shortCost_nonneg])

theorem doubled_pos (ha : 0 < a) (n : ℕ) : 0 < (2 : ℤ)^n * a :=
  mul_pos (by positivity) ha

/-- The first exponent whose dyadic height reaches level `j`. -/
def firstExponent (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (ha : 0 < a) (K : ℝ) (j : ℕ) : ℕ :=
  sInf {n : ℕ | K ^ j * costScale μ p ha ≤ costScale μ p (doubled_pos ha n)}

def firstHeight (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (ha : 0 < a) (K : ℝ) (j : ℕ) : ℤ :=
  2 ^ firstExponent μ p ha K j * a

theorem firstHeight_pos (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (ha : 0 < a) (K : ℝ) (j : ℕ) : 0 < firstHeight μ p ha K j :=
  doubled_pos ha _

theorem le_firstHeight (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (ha : 0 < a) (K : ℝ) (j : ℕ) : a ≤ firstHeight μ p ha K j :=
  le_mul_of_one_le_left ha.le (one_le_pow₀ (by norm_num))

theorem firstExponent_le {ha : 0 < a} {n : ℕ}
    (h : K ^ j * costScale μ p ha ≤ costScale μ p (doubled_pos ha n)) :
    firstExponent μ p ha K j ≤ n :=
  Nat.sInf_le (s := {r : ℕ | K ^ j * costScale μ p ha ≤ costScale μ p (doubled_pos ha r)}) h

@[simp] theorem firstHeight_zero (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (ha : 0 < a) (K : ℝ) : firstHeight μ p ha K 0 = a := by
  have he : firstExponent μ p ha K 0 = 0 :=
    Nat.eq_zero_of_le_zero (firstExponent_le (by simp))
  simp [firstHeight, he]

theorem firstHeight_upper (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (ha : 0 < a) (hK : 1 < K) (j : ℕ) :
    costScale μ p (firstHeight_pos μ p ha K j) ≤ 4 * K ^ j * costScale μ p ha := by
  change costScale μ p (doubled_pos ha (firstExponent μ p ha K j)) ≤ _
  cases he : firstExponent μ p ha K j with
  | zero =>
    have hu : 1 ≤ 4 * K ^ j := one_le_mul_of_one_le_of_one_le
      (by norm_num) (one_le_pow₀ hK.le)
    simpa only [pow_zero, one_mul] using
      le_mul_of_one_le_left (costScale_pos hμ hp ha).le hu
  | succ n =>
    have hprev : costScale μ p (doubled_pos ha n) < K ^ j * costScale μ p ha := by
      by_contra! h
      have hn := firstExponent_le h
      omega
    have hd := costScale_double hμ hp (doubled_pos ha n)
    have hb := hd.trans (mul_le_mul_of_nonneg_left hprev.le (by norm_num))
    have hmul : (2 : ℤ) ^ (n + 1) * a = 2 ^ n * a + 2 ^ n * a := by
      rw [pow_succ', mul_assoc, two_mul]
    simpa only [hmul, mul_assoc] using hb

/-- Dyadic bracketing of any height at or above the base. -/
theorem exists_doubled (ha : 0 < a) (haN : a ≤ N) :
    ∃ n : ℕ, N ≤ (2 : ℤ) ^ n * a ∧ (2 : ℤ) ^ n * a ≤ 2 * N := by
  have ha' : (0 : ℝ) < a := Int.cast_pos.mpr ha
  have hr : 1 ≤ (N : ℝ) / a := (one_le_div ha').mpr (Int.cast_le.mpr haN)
  obtain ⟨r,hl,hu⟩ := exists_nat_pow_near hr (by norm_num : 1 < (2 : ℝ))
  refine ⟨r+1,?_,?_⟩
  · exact_mod_cast ((div_lt_iff₀ ha').mp hu).le
  · have h : (2 : ℤ)^r * a ≤ N := by exact_mod_cast (le_div_iff₀ ha').mp hl
    rw [pow_succ', mul_assoc]
    exact mul_le_mul_of_nonneg_left h (by norm_num)

end LPP.Growth

