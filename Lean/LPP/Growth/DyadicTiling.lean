module
public import LPP.Growth.DyadicBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! Tiling a near-maximizing height by pieces of one fixed length. -/

@[expose] public section
noncomputable section

open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Growth
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

private theorem tile_ratio {k r B M : ℝ} (hk : 0 < k) (hM : 0 < M)
    (hb : r * k * ((k ^ 2 - 1) * M) ≤ k ^ 2 * B + (r * k) ^ 2 * M) :
    r * ((k ^ 2 - 1) / k ^ 2) - r ^ 2 / k ≤ B / (k * M) := by
  apply le_of_mul_le_mul_left _ (show 0 < k ^ 3 * M by positivity)
  field_simp
  apply le_of_mul_le_mul_left _ hk
  linarith only [hb]

theorem dyadic_tile_lower (hμ : ConditionB μ) {p : ℝ} (hp : (∫ x, x ∂μ) < p)
    {a : ℤ} (ha : 0 < a) {k g : ℕ} (hk : 0 < k) (hg : 0 < g) {r : ℝ}
    (he : (g : ℝ) = r * k)
    (hb : ((k : ℝ)^2 - 1) * maxScale μ p ha <
      maxScale μ p (mul_pos (Int.natCast_pos.mpr (pow_pos hk 2)) ha)) :
    r * (((k : ℝ)^2 - 1) / (k : ℝ)^2) - r ^ 2 / k ≤
      lossScale μ p (mul_pos (Int.natCast_pos.mpr hg) ha) / (k * maxScale μ p ha) := by
  let t : ℕ := k ^ 2 / g
  have h₁ : ((k ^ 2 : ℕ) : ℤ) ≤ (t : ℤ) * g + g := by
    exact_mod_cast (show k ^ 2 ≤ t * g + g from (Nat.lt_div_mul_add hg).le)
  have h₂ : (g : ℝ) * t ≤ (k : ℝ) ^ 2 := by
    rw [mul_comm]
    exact_mod_cast (show t * g ≤ k ^ 2 from Nat.div_mul_le_self _ _)
  have hn := mul_pos (Int.natCast_pos.mpr (pow_pos hk 2)) ha
  have hm := mul_pos (Int.natCast_pos.mpr hg) ha
  have htile := maxScale_tiling hμ hp hm hn t (by
    simpa only [add_mul, mul_assoc] using mul_le_mul_of_nonneg_right h₁ ha.le)
  have hu := (hb.le.trans htile).trans (add_le_add le_rfl (maxScale_mul hμ hp ha hg))
  apply tile_ratio (Nat.cast_pos.mpr hk) (maxScale_pos hμ hp ha)
  rw [← he]
  have hlow := mul_le_mul_of_nonneg_left hu (Nat.cast_nonneg (α := ℝ) g)
  have hup := mul_le_mul_of_nonneg_right h₂ (lossScale_pos hμ hp hm).le
  linarith only [hlow,hup]

end LPP.Growth

