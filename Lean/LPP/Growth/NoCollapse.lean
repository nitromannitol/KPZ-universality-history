module

public import LPP.Growth.Repeat
public import LPP.Growth.FreeBlock
public import LPP.Growth.FreeBlockTail
public import LPP.Growth.Block

/-!
# Excluding a negative free maximum on intervals of one width, pp. 65–66

One width suffices. Conditioning at the first intermediate row makes
each fixed intermediate index a translated copy of the original problem.
The exponential moment estimate dominates the infinite sum over indices.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology

namespace LPP.Growth
open Contradiction LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]

theorem impossible_blocks (hμ : ConditionB μ) {p ξ : ℕ → ℝ} {m : ℕ → ℤ}
    {w : ℕ → ℕ} {j : ℕ → ℤ} {δ β C : ℝ}
    (hp : ∀ n, (∫ t, t ∂μ) < p n) (hm : ∀ n, 0 < m n) (hw : ∀ n, 0 < w n)
    (hξ : ∀ n, 0 ≤ ξ n) (hβ : 0 < β) (hδ : 0 < δ) (hC : 0 < C)
    (hb : ∀ n, weightedMass μ (hm n) (w n) (j n) (p n) (price μ (p n)) (2*ξ n) δ ≤
      ENNReal.ofReal C)
    (ht : ∀ i, Tendsto (fun n => iid μ {ω | mass (-β) <
      block (hm n) (w n) (j n) (p n) (price μ (p n)) (ξ n) i ω}) atTop (𝓝 0)) :
    False := by
  let F (n r : ℕ) (l : ℤ) : (Site → ℝ) → ℝ≥0∞ :=
    if h : 0 < r then block (mul_pos (Int.natCast_pos.mpr h) (hm n))
      (w n) (r*j n) (p n) (price μ (p n)) (ξ n) l else 0
  refine block_contradiction (μ := iid μ) (F := F) hβ hδ hC ?_ ?_ ?_ ?_
  · intro n r l
    unfold F
    split
    · exact measurable_block ..
    · exact measurable_const
  · intro n r hr
    simp only [F,dite_eq_left hr]
    exact one_le_sum_blockMass hμ (hp n) (mul_pos (Int.natCast_pos.mpr hr) (hm n))
      (hw n) (r*j n) (hξ n)
  · intro n r hr
    simp only [F,dite_eq_left hr]
    exact weighted_block_sq_le μ (hm n) (hw n) (j n) (p n) (price μ (p n))
      (hξ n) hδ.le hr (hb n)
  · intro r hr l
    simp only [F,dite_eq_left hr]
    exact repeat_tail (q := fun n => price μ (p n)) hm hw hξ hδ hb ht r hr l

theorem no_collapse (hμ : ConditionB μ) {p₀ p₁ : ℝ}
    (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    {b : ℝ} (hb : 0 < b) {p : ℕ → ℝ} {m : ℕ → ℤ}
    (hp : ∀ n, p n ∈ Icc p₀ p₁) (hm : ∀ n, 0 < m n)
    (hmax : Tendsto (fun n => iid μ {ω | -b * costScale μ (p n) (hm n) <
      freeStartMax (p n) (price μ (p n)) (hm n) (width μ (p n) (hm n)) ω}) atTop (𝓝 0)) :
    False := by
  obtain ⟨θ,δ,C,hθ,hδ,hC,hu⟩ := uniform_block hμ hp₀ hI
  have hp' (n) := hp₀.trans_le (hp n).1
  let j (n : ℕ) := (firstMin μ (p n) (hm n) : ℤ)
  have hw (n) : 0 < width μ (p n) (hm n) := widthAt_pos hμ (hp' n) le_rfl
  have hξ (n) := div_nonneg hθ.le (costScale_pos hμ (hp' n) (hm n)).le
  refine impossible_blocks (j := j) hμ hp' hm hw hξ (mul_pos hθ hb) hδ hC ?_ ?_
  · intro n
    rw [← mul_div_assoc]
    exact hu _ (hp n) (hm n)
  · intro i
    have hz (ω : Site → ℝ) : translate 0 ω = ω := by funext x; simp [translate]
    simpa only [neg_mul,hz,mass] using
      block_tail_tendsto hμ hp' hm hθ.le hmax j (fun _ => i) (fun _ => 0)

end LPP.Growth
