module

public import LPP.Growth.FirstHeight
public import LPP.Growth.Doubling
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Flat blocks of normalized sublevel lengths, p. 68 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology
namespace LPP.Growth
open LowerTail Shape

/-- A block with r levels on each side of its centre. The increment of the
normalized length on the whole block is at most D/r times its initial value. -/
structure FlatRow (μ : Measure ℝ) [IsProbabilityMeasure μ] (p₀ p₁ K D : ℝ) where
  p : ℝ
  hp : p ∈ Icc p₀ p₁
  ρ : ℝ
  hρ : ρ ∈ contacts μ p
  r : ℕ
  hr : 0 < r
  m : ℕ → ℤ
  hm : ∀ j, 0 < m j
  mono : ∀ {j k}, j ≤ k → k ≤ 2*r → m j ≤ m k
  growth : ∀ j i, j+i ≤ 2*r →
    K ^ i * costScale μ p (hm j) ≤ 4 * costScale μ p (hm (j+i)) ∧
    costScale μ p (hm (j+i)) ≤ 4 * K ^ i * costScale μ p (hm j)
  half : ∀ j, j < 2*r → scaleSlope μ p (hm (j+1)) ≤ scaleSlope μ p (hm j) / 2
  variation : lengthRatio μ p (scaleSlope μ p (hm (2*r))) -
      lengthRatio μ p (scaleSlope μ p (hm 0)) ≤
      D / r * lengthRatio μ p (scaleSlope μ p (hm 0))

/-- Split into r blocks of length 2r. An additive bound on the increments
suffices because every value has a common positive lower bound. -/
theorem exists_flat_interval {r : ℕ} (hr : 0 < r) {u : ℕ → ℝ} {B D : ℝ} (hD : 0 < D)
    (hu : ∀ j, j ≤ 2*r*r → B ≤ u j ∧ u j ≤ D * B) (hB : 0 < B) :
    ∃ l : ℕ, l + 2*r ≤ 2*r*r ∧ u (l + 2*r) - u l ≤ D / r * u l := by
  have hr' : (0 : ℝ) < r := by exact_mod_cast hr
  by_contra! h
  have step : ∀ i : ℕ, i ≤ r → u 0 + i * (D / r * B) ≤ u (2*r*i) := by
    intro i hi
    induction i with
    | zero => simp
    | succ i ih =>
      have he : 2*r*i + 2*r ≤ 2*r*r := by
        rw [← Nat.mul_succ]
        exact Nat.mul_le_mul_left _ hi
      have hb := mul_le_mul_of_nonneg_left (hu (2*r*i) (by omega)).1 (div_pos hD hr').le
      rw [Nat.mul_succ, Nat.cast_succ, add_mul, one_mul]
      linarith only [ih (by omega), hb, h _ he]
  have hh := step r le_rfl
  rw [← mul_assoc, mul_div_cancel₀ _ hr'.ne'] at hh
  linarith only [hh, (hu _ le_rfl).2, (hu 0 (Nat.zero_le _)).1, hB]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ K : ℝ}

theorem exists_bad_window (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (h : ¬ RatioDoubling μ p₀ p₁) (hK : 1 < K) (J : ℕ) :
    ∃ p ∈ Icc p₀ p₁, ∃ a N : ℤ, ∃ (ha : 0 < a) (hN : 0 < N), a ≤ N ∧
      K ^ J * costScale μ p ha ≤ firstConstant * costScale μ p hN ∧
      widthRatio μ p hN ≤ 2 * widthRatio μ p ha := by
  unfold RatioDoubling at h
  push Not at h
  have hc := firstConstant_pos
  have hkp : 0 < K ^ J := pow_pos (zero_lt_one.trans hK) _
  obtain ⟨p,hp,a,N,ha,hN,haN,hg,hq⟩ := h (K^J / firstConstant + 1)
    (lt_add_of_pos_left _ (div_pos hkp hc))
  refine ⟨p,hp,a,N,ha,hN,haN,?_,hq.le⟩
  have hle := (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one)
    (costScale_pos hμ (hp₀.trans_le hp.1) ha).le).trans hg
  rw [div_mul_eq_mul_div, div_le_iff₀ hc, mul_comm (costScale μ p hN)] at hle
  exact hle

end LPP.Growth
