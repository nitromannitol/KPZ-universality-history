module

public import LPP.Growth.Convolution

/-!
# Iterating weighted moments across independent slabs, p. 66

The same convolution argument gives both the exponentially weighted
second-moment estimate and the unweighted estimate for grouping slabs.
-/

@[expose] public section
noncomputable section
open MeasureTheory
open scoped ENNReal

namespace LPP.Growth

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] {m n : ℤ} {w r : ℕ} {ξ δ : ℝ}

/-- Concatenation of two bundles of slabs. -/
theorem weightedMass_add_le (hm : 0 < m) (hn : 0 < n) (hw : 0 < w)
    (j k : ℤ) (p q : ℝ) (hξ : 0 ≤ ξ) (hδ : 0 ≤ δ) :
    weightedMass μ (add_pos hm hn) w (j+k) p q ξ δ ≤
      weightedMass μ hm w j p q ξ δ * weightedMass μ hn w k p q ξ δ :=
  weighted_convolution_le hδ (blockMass_add_le μ hm hn hw j k p q hξ)

/-- Keep the same block width while multiplying the height and centering
displacement by the number of slabs. -/
theorem weightedMass_mul_le (hm : 0 < m) (hw : 0 < w) (j : ℤ) (p q : ℝ)
    (hξ : 0 ≤ ξ) (hδ : 0 ≤ δ) (hr : 0 < r) :
    weightedMass μ (mul_pos (Int.natCast_pos.mpr hr) hm) w (r*j) p q ξ δ ≤
      weightedMass μ hm w j p q ξ δ ^ r := by
  induction r, hr using Nat.le_induction with
  | base => simp
  | succ r hr ih =>
    have h := weightedMass_add_le μ (mul_pos (Int.natCast_pos.mpr hr) hm) hm hw
      (r*j) j p q hξ hδ
    simpa only [Nat.cast_succ, add_mul, one_mul, pow_succ] using
      h.trans (mul_le_mul' ih le_rfl)

/-- The unweighted version for grouping several consecutive blocks. -/
theorem sum_blockMass_mul_le (hm : 0 < m) (hw : 0 < w) (j : ℤ) (p q : ℝ)
    (hξ : 0 ≤ ξ) (hr : 0 < r) :
    (∑' l : ℤ, blockMass μ (mul_pos (Int.natCast_pos.mpr hr) hm) w (r*j) p q ξ l) ≤
      (∑' l : ℤ, blockMass μ hm w j p q ξ l) ^ r := by
  simpa only [weightedMass_zero] using weightedMass_mul_le μ hm hw j p q hξ le_rfl hr

/-- The form used with the lower bound and the truncation argument. -/
theorem weighted_block_sq_le (hm : 0 < m) (hw : 0 < w) (j : ℤ) (p q : ℝ)
    (hξ : 0 ≤ ξ) (hδ : 0 ≤ δ) (hr : 0 < r) {B : ℝ≥0∞}
    (hB : weightedMass μ hm w j p q (2*ξ) δ ≤ B) :
    (∑' l : ℤ, ENNReal.ofReal (Real.exp (δ * |(l : ℝ)|)) *
      ∫⁻ ω, (block (mul_pos (Int.natCast_pos.mpr hr) hm) w (r*j) p q ξ l ω)^2 ∂iid μ)
        ≤ B ^ r := by
  simp only [block_sq]
  exact (weightedMass_mul_le μ hm hw j p q (show 0 ≤ 2*ξ by positivity)
    hδ hr).trans (pow_le_pow_left' hB r)

end LPP.Growth
