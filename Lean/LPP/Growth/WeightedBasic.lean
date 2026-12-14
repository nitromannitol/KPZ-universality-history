module

public import LPP.Growth.BlockBasic
import Mathlib.Tactic.Ring

/-! # Weighted masses for concatenation of blocks, p. 66 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Growth

/-- Exponential moment of the score between two specified blocks. -/
def blockMass (μ : Measure ℝ) [IsProbabilityMeasure μ] {m : ℤ} (hm : 0 < m)
    (w : ℕ) (j : ℤ) (p q ξ : ℝ) (l : ℤ) : ℝ≥0∞ :=
  ∫⁻ ω, block hm w j p q ξ l ω ∂iid μ

/-- Sum over terminal blocks with exponential tilt on the index displacement. -/
def weightedMass (μ : Measure ℝ) [IsProbabilityMeasure μ] {m : ℤ} (hm : 0 < m)
    (w : ℕ) (j : ℤ) (p q ξ δ : ℝ) : ℝ≥0∞ :=
  ∑' l : ℤ, ENNReal.ofReal (Real.exp (δ * |(l : ℝ)|)) * blockMass μ hm w j p q ξ l

theorem weightedMass_zero (μ : Measure ℝ) [IsProbabilityMeasure μ] {m : ℤ}
    (hm : 0 < m) (w : ℕ) (j : ℤ) (p q ξ : ℝ) :
    weightedMass μ hm w j p q ξ 0 = ∑' l : ℤ, blockMass μ hm w j p q ξ l := by
  simp [weightedMass]

private theorem sq_iSup_ennreal {ι : Sort*} (f : ι → ℝ≥0∞) :
    (⨆ i, f i) ^ 2 = ⨆ i, (f i) ^ 2 := by
  refine le_antisymm ?_ (iSup_le fun i => pow_le_pow_left' (le_iSup f i) 2)
  rw [sq, ENNReal.iSup_mul]
  refine iSup_le fun i => ?_
  rw [ENNReal.mul_iSup]
  refine iSup_le fun j => ?_
  rcases le_total (f i) (f j) with h | h
  · exact le_iSup_of_le j (by rw [sq]; exact mul_le_mul' h le_rfl)
  exact le_iSup_of_le i (by rw [sq]; exact mul_le_mul' le_rfl h)

private theorem sq_exp (ξ x : ℝ) :
    (ENNReal.ofReal (Real.exp (ξ * x))) ^ 2 = ENNReal.ofReal (Real.exp (2 * ξ * x)) := by
  rw [sq, ← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add, two_mul, add_mul]

/-- Doubling the coefficient squares the exponential maximum, including
the empty-block case. -/
theorem block_sq {m : ℤ} (hm : 0 < m) (w : ℕ) (j : ℤ) (p q ξ : ℝ) (l : ℤ)
    (ω : Site → ℝ) :
    (block hm w j p q ξ l ω) ^ 2 = block hm w j p q (2*ξ) l ω := by
  simp only [block, sq_iSup_ennreal, sq_exp]

theorem block_sq_le {m : ℤ} (hm : 0 < m) (w : ℕ) (j : ℤ) (p q ξ : ℝ) (l : ℤ)
    (ω : Site → ℝ) :
    (block hm w j p q ξ l ω) ^ 2 ≤ block hm w j p q (2*ξ) l ω :=
  (block_sq hm w j p q ξ l ω).le

/-- Convolution against a submultiplicative weight. The sums may be infinite. -/
theorem tsum_weighted_convolution_le {a b c W : ℤ → ℝ≥0∞}
    (h : ∀ l, c l ≤ ∑' i : ℤ, a i * b (l-i))
    (hW : ∀ l i, W l ≤ W i * W (l-i)) :
    (∑' l, W l * c l) ≤ (∑' i, W i * a i) * ∑' j, W j * b j := by
  calc
    _ ≤ ∑' l, ∑' i, W i * a i * (W (l-i) * b (l-i)) := by
      apply tsum_le_tsum
      intro l
      refine (mul_le_mul' le_rfl (h l)).trans ?_
      rw [← ENNReal.tsum_mul_left]
      apply tsum_le_tsum
      intro i
      dsimp only
      rw [mul_mul_mul_comm (W i)]
      exact mul_le_mul' (hW l i) le_rfl
    _ = _ := by
      rw [tsum_comm, ← ENNReal.tsum_mul_right]
      refine tsum_congr fun i => ?_
      rw [ENNReal.tsum_mul_left]
      exact congrArg (fun x => W i * a i * x)
        ((Equiv.subRight i).tsum_eq (fun j => W j * b j))

/-- Absolute displacement costs no more than the sum of the costs on
the two sides of a cut. -/
theorem weighted_convolution_le {a b c : ℤ → ℝ≥0∞} {δ : ℝ} (hδ : 0 ≤ δ)
    (h : ∀ l, c l ≤ ∑' i : ℤ, a i * b (l-i)) :
    (∑' l : ℤ, ENNReal.ofReal (Real.exp (δ * |(l : ℝ)|)) * c l) ≤
      (∑' i : ℤ, ENNReal.ofReal (Real.exp (δ * |(i : ℝ)|)) * a i) *
        ∑' j : ℤ, ENNReal.ofReal (Real.exp (δ * |(j : ℝ)|)) * b j := by
  apply tsum_weighted_convolution_le h
  intro l i
  rw [← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add, ← mul_add, Int.cast_sub]
  apply ENNReal.ofReal_le_ofReal
  apply Real.exp_le_exp.mpr
  apply mul_le_mul_of_nonneg_left _ hδ
  simpa only [show (i : ℝ) + ((l : ℝ) - i) = l by ring] using abs_add_le (i : ℝ) ((l : ℝ) - i)

end LPP.Growth
