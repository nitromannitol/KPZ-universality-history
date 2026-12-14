module

public import LPP.ReportGrid.Velocity
public import LPP.Frequency.RecordPowerBasic
public import LPP.Frequency.Index
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-! # Uniform grid validity and a fixed separation of dyadic records -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ReportGrid.Grid
open LowerTail Slab Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α : ℝ}

theorem level_valid (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) :
    ∃ x₀ : ℝ, 0 < x₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ (v : ℝ) (r J l : ℕ) (D : ℝ),
      4 ≤ r → 3 ≤ J → 1 ≤ l → 4*(2:ℝ)^l+10 ≤ D →
      ∀ x : ℝ, x₀ ≤ x → (r:ℝ) ≤ 9*x/20 → x/4 ≤ J →
      (level μ p r J l v D).Valid := by
  obtain ⟨C,hC,h⟩ := level_on_bands hμ hp₀ hI
  obtain ⟨k,hk⟩ := pow_unbounded_of_one_lt C (by norm_num : (1:ℝ)<2)
  refine ⟨40*k+1,by positivity,?_⟩
  intro p hp v r J l D hr hJ hl hD x hx hx₁ hx₂
  have hw : 0 < width μ p (dyadic_pos r) := widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl
  refine dyadic_valid hr hw hl ?_ hD
  have h₁ := h p hp v r J hJ x hx₁ hx₂
  have h₂ : C*(2:ℝ)^(-x/40) ≤ 1 := by
    rw [neg_div,Real.rpow_neg (by norm_num),mul_inv_le_iff₀ (by positivity),one_mul]
    refine hk.le.trans ?_
    rw [← Real.rpow_natCast]
    exact Real.rpow_le_rpow_of_exponent_le (by norm_num) (by linarith only [hx])
  exact (div_le_one (Nat.cast_pos.mpr hw : (0:ℝ) < _)).mp (h₁.trans h₂)


/-- Spacing independent of the level, the label and either band endpoint. -/
theorem level_spacing (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) :
    ∃ L : ℕ, 3 ≤ L ∧ ∀ p ∈ Icc p₀ p₁, ∀ r j : ℕ, r+L ≤ j →
      j ∈ records μ p α →
      8*width μ p (dyadic_pos r) ≤ width μ p (dyadic_pos j) := by
  obtain ⟨B,hB,hb⟩ := record_of_mem hμ hp₀ hI
  obtain ⟨d,C,hd,hC,h⟩ := dyadic_record_upper hμ hp₀ hI hα hB
  obtain ⟨n,hn⟩ := pow_unbounded_of_one_lt (8*C)
    (Real.one_lt_rpow (by norm_num : (1:ℝ)<2) hd)
  refine ⟨n+3,by omega,?_⟩
  intro p hp r j hgap hj
  have hw := (h p hp (hb p hp ⟨hα.1.le,hα.2.le⟩ hj) r (by omega)).2
  have hle : (n:ℝ) ≤ j-(r:ℝ) := by
    rw [le_sub_iff_add_le]
    exact_mod_cast (show n+r ≤ j by omega)
  have hpow : C*(2:ℝ)^(-d*((j:ℝ)-r)) ≤ 1/8 := by
    rw [neg_mul,Real.rpow_neg (by norm_num),mul_inv_le_iff₀ (by positivity)]
    have hle' : ((2:ℝ)^d)^n ≤ (2:ℝ)^(d*((j:ℝ)-r)) := by
      rw [← Real.rpow_mul_natCast (by norm_num)]
      exact Real.rpow_le_rpow_of_exponent_le (by norm_num)
        (mul_le_mul_of_nonneg_left hle hd.le)
    linarith only [hn,hle']
  have hW := Frequency.W_pos hμ (hp₀.trans_le hp.1) j
  have hbound := (div_le_iff₀ hW).mp (hw.trans hpow)
  have hp' : 8*Frequency.W μ p r ≤ Frequency.W μ p j := by
    linarith only [hbound]
  unfold Frequency.W at hp'
  exact_mod_cast hp'


/-- Nestedness even when the two bands use different radii. -/
theorem level_nested {r j J l : ℕ} {p v D D' : ℝ}
    (hg : (level μ p r J l v D).Valid) (hp : (level μ p j J l v D').Valid)
    (hr : r+3 ≤ j) (hw : 8*width μ p (dyadic_pos r) ≤ width μ p (dyadic_pos j))
    (hD : 4*(D*width μ p (dyadic_pos r)) ≤ D'*width μ p (dyadic_pos j)) :
    (level μ p r J l v D).Nested (level μ p j J l v D') :=
  dyadic_nested hg hp hr (by omega) hD

end LPP.ReportGrid.Grid

