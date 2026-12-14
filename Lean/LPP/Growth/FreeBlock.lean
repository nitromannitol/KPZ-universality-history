module
public import LPP.Growth.Mean
public import LPP.Growth.Weighted
public import LPP.Growth.FreeBlockTail

/-! Lower bound on the total exponential mass over terminal blocks, p. 66. -/

@[expose] public section
noncomputable section

open MeasureTheory Filter Set
open scoped Topology ENNReal

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ} {m : ℤ}

variable {w : ℕ} {ξ : ℝ}

/-- The winning free terminal belongs to one of the blocks. Its initial
column is zero, hence is among the admissible starts. -/
theorem free_exp_le_sum_blockMass (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hm : 0 < m) (hw : 0 < w) (j : ℤ) (ξ : ℝ) :
    (∫⁻ ω, ENNReal.ofReal (Real.exp (ξ * freeScore p (price μ p) hm ω)) ∂iid μ) ≤
      ∑' l : ℤ, blockMass μ hm w j p (price μ p) ξ l := by
  unfold blockMass
  rw [← lintegral_tsum fun l => (measurable_block hm w j p (price μ p) ξ l).aemeasurable]
  apply lintegral_mono_ae
  filter_upwards [freeScore_attained hμ hp hm] with ω hω
  obtain ⟨y,hy⟩ := hω
  obtain ⟨l,hl⟩ := locate hw j y
  have hx : (0 : ℤ) ∈ Ico (0 : ℤ) (w : ℤ) := ⟨le_rfl, Int.natCast_pos.mpr hw⟩
  rw [hy]
  exact (le_block hm p (price μ p) ξ ω hx hl (Int.natCast_nonneg y)).trans
    (le_tsum (fun l => block hm w j p (price μ p) ξ l ω) l)

/-- Iteration over any number of consecutive blocks and Jensen's
inequality force the sum of exponential moments to be at least one. -/
theorem one_le_sum_blockMass (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hm : 0 < m) (hw : 0 < w) (j : ℤ) (hξ : 0 ≤ ξ) :
    1 ≤ ∑' l : ℤ, blockMass μ hm w j p (price μ p) ξ l := by
  refine one_le_of_free_exp hμ hp hm ξ fun r hr => ?_
  exact (free_exp_le_sum_blockMass hμ hp (mul_pos (Int.natCast_pos.mpr hr) hm) hw
    (r * j) ξ).trans (sum_blockMass_mul_le μ hm hw j p (price μ p) hξ hr)

end LPP.Growth

