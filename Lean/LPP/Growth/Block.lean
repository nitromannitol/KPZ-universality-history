module

public import LPP.Growth.BlockBasic
public import LPP.Tube.Iteration
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Weighted one-slab exponential moments, p. 66

The strip bound already uses the slope through the least-cost endpoint.
Every terminal column of block `l` is at least `|l| - 1` widths from that
line. Use half the available transverse tilt for the weight on the index
and sum the remaining geometric series.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Growth

open LowerTail Shape Tube

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {m j : ℤ} {w : ℕ}
  {ν δ p₀ p₁ : ℝ}

/-- Charge the index displacement to the tilt on the terminal column. -/
theorem block_le_stripPeak (hm : 0 < m) (hw : 0 < w) (hj : (m : ℝ)*ν = (j : ℝ))
    (p q ξ : ℝ) (hδ : 0 ≤ δ) (l : ℤ) (ω : Site → ℝ) :
    block hm w j p q ξ l ω ≤ ENNReal.ofReal (Real.exp (δ * (1 - |(l : ℝ)|))) *
      stripPeak hm ν 0 w p q ξ δ ω := by
  refine iSup_le fun x => iSup_le fun hx => iSup_le fun y => iSup_le fun hy =>
    iSup_le fun hxy => ?_
  have hx' : |(x : ℝ) - 0| ≤ w := by
    rw [sub_zero, abs_of_nonneg (show (0 : ℝ) ≤ x by exact_mod_cast hx.1)]
    exact_mod_cast hx.2.le
  have hi : |(y : ℝ) - (0 + m*ν + l*(w : ℝ))| ≤ w := by
    have hlo : (j : ℝ) + l*(w : ℝ) ≤ (y : ℝ) := by exact_mod_cast hy.1
    have hhi : (y : ℝ) < (j : ℝ) + ((l : ℝ)+1)*w := by exact_mod_cast hy.2
    rw [hj, abs_le]
    constructor <;> linarith only [hlo, hhi, Nat.cast_nonneg (α := ℝ) w]
  have hd : δ * (|(l : ℝ)| - 1) ≤ δ * |(y : ℝ) - 0 - m*ν| / w := by
    apply (le_div_iff₀ (Nat.cast_pos.mpr hw)).mpr
    rw [mul_assoc]
    apply mul_le_mul_of_nonneg_left _ hδ
    linarith only [stripIndex_distance hi]
  refine le_trans ?_ (mul_le_mul' le_rfl (le_stripPeak hm ν p q ξ δ ω hx' hxy))
  rw [← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add]
  exact ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr (by linarith only [hd]))

/-- Uniform exponential decay in the block index for one slab. -/
theorem uniform_block_single (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ θ δ B : ℝ, 0 < θ ∧ 0 < δ ∧ 0 < B ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m) (l : ℤ),
        (∫⁻ ω, block hm (width μ p hm) (firstMin μ p hm) p (price μ p)
          (2*θ / costScale μ p hm) l ω ∂iid μ) ≤
          ENNReal.ofReal (Real.exp (2*δ * (1 - |(l : ℝ)|))) * ENNReal.ofReal B := by
  obtain ⟨R, _, hν⟩ := exists_outerSlope_bound hμ hp₀
  obtain ⟨θ, c, hθ, hc, ht⟩ := uniform_deviation hμ hp₀ hI
  let δ := θ*c/2
  have hδ : 0 < δ := by unfold δ; positivity
  have he : 2*δ = θ*c := by unfold δ; ring
  refine ⟨θ/2, δ, Real.exp (2*δ*R)*(restBound*12), by positivity, hδ,
    mul_pos (Real.exp_pos _) (mul_pos restBound_pos (by norm_num)), ?_⟩
  intro p hp m hm l
  have hw : 0 < width μ p hm := widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl
  have hj : (m : ℝ) * outerSlope μ p hm = ((firstMin μ p hm : ℤ) : ℝ) := by
    rw [outerSlope, mul_div_cancel₀ _ (Int.cast_pos.mpr hm).ne', Int.cast_natCast]
  have hb := (ht p hp hm (A := costScale μ p hm) le_rfl).2
  rw [← he] at hb
  have hs := strip_first_mean hm hw hδ.le (hν p hp.1 hm) hb 0
  rw [show 2*(θ/2) = θ by ring]
  refine (lintegral_mono (block_le_stripPeak hm hw hj p (price μ p)
    (θ / costScale μ p hm) (show 0 ≤ 2*δ by positivity) l)).trans ?_
  rw [lintegral_const_mul _ (measurable_stripPeak ..)]
  exact mul_le_mul' le_rfl hs

/-- The weighted bound for the first slab in the proof of §5.3. -/
theorem uniform_block (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ θ δ C : ℝ, 0 < θ ∧ 0 < δ ∧ 0 < C ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
        (∑' l : ℤ, ENNReal.ofReal (Real.exp (δ * |(l : ℝ)|)) *
          (∫⁻ ω, block hm (width μ p hm) (firstMin μ p hm) p (price μ p)
            (2*θ / costScale μ p hm) l ω ∂iid μ)) ≤ ENNReal.ofReal C := by
  obtain ⟨θ, δ, B, hθ, hδ, hB, hb⟩ := uniform_block_single hμ hp₀ hI
  obtain ⟨K, hK, hs⟩ := exists_tsum_exp_int hδ
  have hk := zero_lt_one.trans_le hK
  refine ⟨θ, δ, K * B, hθ, hδ, mul_pos hk hB, ?_⟩
  intro p hp m hm
  rw [ENNReal.ofReal_mul hk.le]
  refine le_trans ?_ (mul_le_mul' hs (le_refl (ENNReal.ofReal B)))
  rw [← ENNReal.tsum_mul_right]
  apply tsum_le_tsum
  intro l
  refine (mul_le_mul' le_rfl (hb p hp hm l)).trans_eq ?_
  rw [← mul_assoc, ← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add,
    show δ * |(l : ℝ)| + 2*δ * (1 - |(l : ℝ)|) = δ * (2 - |(l : ℝ)|) by ring]

end LPP.Growth
