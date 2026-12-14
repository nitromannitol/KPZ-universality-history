module

public import LPP.Slab.Scale
import Mathlib.Tactic.Linarith

/-! # Two scales in the splitting of an increment on a layer, p. 74 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

/-- Both terms of the split at the first minimizing column have scales
bounded by the scale for the distance on the layer. -/
theorem layer_scales (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ B : ℝ, 0 < B ∧ ∀ p ∈ Icc p₀ p₁, ∀ {l : ℤ} (hl : 0 < l),
      costScale μ p hl ≤ B * Λ μ p l ∧
      Λ μ p ((l.toNat + firstMin μ p hl : ℕ) : ℝ) ≤ B * Λ μ p l := by
  obtain ⟨K,hK,hk⟩ := scales_linear hμ hp₀
  obtain ⟨D,hD,hd⟩ := height_bounds hμ hp₀ hI
  obtain ⟨C,β,hC,_,hpow⟩ := width_comparison hμ hp₀ hI
  let X := D*(1+K)
  have hX : 1 ≤ X := one_le_mul_of_one_le_of_one_le hD (le_add_of_nonneg_right hK.le)
  have hX' := zero_lt_one.trans_le hX
  have hC' := zero_lt_one.trans_le hC
  refine ⟨C*X^β,by positivity,?_⟩
  intro p hp l hl
  let n := l.toNat + firstMin μ p hl
  have hl' : (0:ℝ) < l := Int.cast_pos.mpr hl
  have hn : 1 ≤ (n:ℝ) := by exact_mod_cast (show 1 ≤ n by unfold n; omega)
  obtain ⟨hk',hw⟩ := hk p hp.1 hl
  have hu : (n:ℝ) ≤ (1+K)*l := by
    unfold n
    rw [Nat.cast_add, ← Int.cast_natCast l.toNat, Int.toNat_of_nonneg hl.le, add_mul,one_mul]
    exact add_le_add le_rfl hk'
  have hv := mul_le_mul_of_nonneg_left (le_width_height hμ (hp₀.trans_le hp.1) l) hX'.le
  have hD' := zero_lt_one.trans_le hD
  constructor
  · refine hpow p hp (height_pos μ p l) hl hX (hw.trans ?_)
    exact (mul_le_mul_of_nonneg_right
      ((le_add_of_nonneg_left (by norm_num : (0:ℝ) ≤ 1)).trans
        (le_mul_of_one_le_left (by positivity) hD)) hl'.le).trans hv
  · refine hpow p hp (height_pos μ p l) (height_pos μ p n) hX ?_
    refine (hd p hp n hn).2.2.trans ((mul_le_mul_of_nonneg_left hu hD'.le).trans ?_)
    rw [← mul_assoc]
    exact hv

end LPP.Slab
