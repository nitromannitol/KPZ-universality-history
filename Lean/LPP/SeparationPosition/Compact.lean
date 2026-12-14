module

public import LPP.SeparationPosition.Deterministic
public import LPP.Frequency.Ratio
public import LPP.Frequency.RecordPower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Dyadic scale inputs from the compact label estimates of §6 -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.SeparationPosition
open Frequency Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p a a₀ M : ℝ}

theorem last_idem (μ : Measure ℝ) [IsProbabilityMeasure μ] (p a : ℝ) (j : ℕ) :
    lastIndex μ p a (lastIndex μ p a j) = lastIndex μ p a j :=
  le_antisymm (lastIndex_le ..) (le_lastIndex μ p a le_rfl (lastIndex_mem μ p a j))

theorem W_one (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (j : ℕ) :
    1 ≤ W μ p j := by
  unfold W
  exact_mod_cast (show 1 ≤ width μ p (dyadic_pos j) from widthAt_pos hμ hp le_rfl)

theorem compare_widths (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ M₀ : ℝ, 1 ≤ M₀ ∧ ∀ M ≥ M₀, ∀ p ∈ Icc p₀ p₁, ∀ r j : ℕ,
      W μ p r ≤ (2:ℝ)^(M+|(j:ℝ)-r|) * W μ p j := by
  obtain ⟨C,hC,h⟩ := Growth.short_width_le hμ hp₀ hI
  obtain ⟨B,hB,h'⟩ := Growth.width_linear_growth hμ hp₀ hI
  obtain ⟨k,hk⟩ := pow_unbounded_of_one_lt (max C B) (by norm_num : (1:ℝ)<2)
  refine ⟨max 1 k,le_max_left ..,?_⟩
  intro M hM p hp r j
  have hp' := hp₀.trans_le hp.1
  have hm : max C B ≤ (2:ℝ)^M :=
    hk.le.trans (by
      rw [← Real.rpow_natCast]
      exact Real.rpow_le_rpow_of_exponent_le (by norm_num) ((le_max_right ..).trans hM))
  rcases le_total r j with hr|hr
  · have hh := h p hp (dyadic_pos r) (dyadic_pos j) (pow_le_pow_right₀ (by norm_num) hr)
    exact hh.trans (mul_le_mul_of_nonneg_right (((le_max_left ..).trans hm).trans
      (Real.rpow_le_rpow_of_exponent_le (by norm_num) (le_add_of_nonneg_right (abs_nonneg _))))
      (W_pos hμ hp' j).le)
  have hh := h' p hp (dyadic_pos j) (dyadic_pos r) (pow_le_pow_right₀ (by norm_num) hr)
  rw [dyadic_ratio_eq] at hh
  rw [Real.rpow_add (by norm_num : (0:ℝ)<2),abs_sub_comm,
    abs_of_nonneg (sub_nonneg.mpr (Nat.cast_le.mpr hr))]
  exact hh.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
    ((le_max_right ..).trans hm) (by positivity)) (W_pos hμ hp' j).le)

theorem compact_scales (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (ha₀ : a₀ ∈ Ioo (0:ℝ) 1) :
    ∃ κ M₀ : ℝ, κ ∈ Ioc (0:ℝ) 1 ∧ 1 ≤ M₀ ∧ ∀ a ∈ Ioo (0:ℝ) 1,
    ∃ B : ℝ, 1 ≤ B ∧ ∀ M ≥ M₀, ∀ C ≥ B, ∀ p ∈ Icc p₀ p₁, ∀ r ∈ records μ p a₀,
    ∀ ξ : ℝ, (∀ u ≤ r, 2*a*gap μ p a u ≤ ξ*((r:ℝ)-u)) →
    Scales (W μ p) (lastIndex μ p a) r κ ξ M C ∧ 2 ≤ C*size (W μ p r) (κ/2) r 0 := by
  obtain ⟨M₀,hM₀,hcompare⟩ := compare_widths hμ hp₀ hI
  obtain ⟨B,hB,hrec⟩ := record_of_mem hμ hp₀ hI
  obtain ⟨κ,_,G,hκ,_,hG,hpow⟩ := record_power hμ hp₀ hI ha₀ hB
  obtain ⟨_,_,hratio⟩ := ratio_bounds hμ hp₀ hI
  refine ⟨κ,M₀,⟨hκ.1,by linarith only [hκ.2]⟩,hM₀,?_⟩
  intro a ha
  obtain ⟨E,hE,hR⟩ := hratio a ha
  refine ⟨max 1 (max (2*G) E),le_max_left ..,?_⟩
  intro M hM C hC p hp r hr ξ hgap
  have hp' := hp₀.trans_le hp.1
  have h₂ : 2*G ≤ C := (le_max_left ..).trans ((le_max_right ..).trans hC)
  have h₃ : E ≤ C := (le_max_right ..).trans ((le_max_right ..).trans hC)
  have hd (u : ℕ) (hu : u ≤ r) :
      W μ p u ≤ G * (2:ℝ)^(-κ*((r:ℝ)-u)) * W μ p r :=
    (div_le_iff₀ (W_pos hμ hp' r)).mp
      (hpow p hp (hrec p hp ⟨ha₀.1.le,ha₀.2.le⟩ hr) u hu).2.2
  refine ⟨⟨W_pos hμ hp',lastIndex_le μ p a,hcompare M hM p hp r,?_,?_⟩,?_⟩
  · exact fun u hu => (hd u hu).trans (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (by linarith only [h₂,hG] : G ≤ C) (by positivity))
      (W_pos hμ hp' r).le)
  · intro u hu
    have hw : 0 < rate (W μ p) u := div_pos (W_pos hμ hp' u) (by positivity)
    rw [← div_le_iff₀ hw]
    exact (hR p hp u u le_rfl).2.trans (mul_le_mul h₃
      (Real.rpow_le_rpow_of_exponent_le (by norm_num) (hgap _ hu)) (by positivity)
      (hE.le.trans h₃))
  have h₄ : 1 ≤ G * size (W μ p r) (κ/2) r 0 := by
    apply (W_one hμ hp' 0).trans
    apply (hd _ (Nat.zero_le r)).trans
    rw [size,mul_assoc,mul_comm (W μ p r)]
    refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right ?_ (W_pos hμ hp' r).le) hG.le
    apply Real.rpow_le_rpow_of_exponent_le (by norm_num)
    apply le_trans _ (le_max_left ..)
    rw [Nat.cast_zero]
    linarith only [mul_nonneg hκ.1.le (Nat.cast_nonneg (α := ℝ) r)]
  linarith only [h₄,mul_le_mul_of_nonneg_right h₂ (size_pos (W_pos hμ hp' r) (κ/2) r 0).le]

end LPP.SeparationPosition
