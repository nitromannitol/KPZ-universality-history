module

public import LPP.ReportRadius.Bands
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Separation across the two bands and uniform room for sublinear windows -/

@[expose] public section
noncomputable section
open Set MeasureTheory Real Filter

namespace LPP.ReportRadius
open Frequency Slab LowerTail ReportGrid

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α γ β : ℝ}

/-- Taking the backward shift large controls both the lateral-face error
and any fixed enlargement of the window in the tube test. -/
theorem choose_shift (hβ : β < 1) (C A D₀ : ℝ) :
    ∃ j : ℕ, D₀ ≤ (8:ℝ)^j ∧ ∀ D : ℝ, 8^j ≤ D → A + C * D^β < D := by
  obtain ⟨U,hU⟩ := eventually_atTop.1 ((tendsto_rpow_atTop (sub_pos.mpr hβ)).eventually
    (eventually_ge_atTop (2*C)))
  obtain ⟨j,hj⟩ := pow_unbounded_of_one_lt (max D₀ (max U (2*A))) (by norm_num : (1:ℝ)<8)
  obtain ⟨hd,hj⟩ := max_lt_iff.mp hj
  obtain ⟨hu,ha⟩ := max_lt_iff.mp hj
  refine ⟨j,hd.le,?_⟩
  intro D hD
  have hp : 0 < D := (pow_pos (by norm_num) j).trans_le hD
  have h := mul_le_mul_of_nonneg_right (hU D (hu.le.trans hD)) (rpow_pos_of_pos hp β).le
  rw [← rpow_add hp,sub_add_cancel,rpow_one] at h
  linarith only [h,ha,hD]

/-- The fixed radius on the fine band is allowed to be larger than the
minimum principal radius. The macroscopic gap still gives nested boxes. -/
theorem cross_bands (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hγ : 0 < γ) {D : ℝ} (hD : 0 < D) :
    ∀ᶠ N : ℕ in atTop, ∀ p ∈ Icc p₀ p₁, ∀ ζ ∈ Ioo (0:ℝ) (γ/16),
      ∀ {L : ℕ} {P Q : Finset ℕ}, Bands μ p α γ ζ N L P Q →
      ∀ i ∈ Q, ∀ j ∈ P, ∀ {D' : ℝ}, 1 ≤ D' → 8*(D*W μ p i) ≤ D'*W μ p j := by
  obtain ⟨B,hB,hb⟩ := record_of_mem hμ hp₀ hI
  obtain ⟨d,C,hd,hC,h⟩ := dyadic_record_upper hμ hp₀ hI hα hB
  obtain ⟨m,hm⟩ := pow_unbounded_of_one_lt (8*D*C)
    (Real.one_lt_rpow (by norm_num : (1:ℝ)<2) hd)
  filter_upwards [(tendsto_natCast_atTop_atTop (R := ℝ)).eventually
    (eventually_ge_atTop ((8*m:ℝ)/γ))] with N hN p hp ζ hζ L P Q b i hi j hj D' hD'
  have hu := (h p hp (hb p hp ⟨hα.1.le,hα.2.le⟩ (b.record j (Finset.mem_union_left _ hj)))
    i ((Nat.le_add_right ..).trans (b.cross _ hi _ hj))).2
  have hg : (m:ℝ) ≤ (j:ℝ)-i := by
    linarith only [(div_le_iff₀ hγ).mp hN,(b.low i hi).2,(b.high j hj).1,
      mul_le_mul_of_nonneg_right hζ.2.le (Nat.cast_nonneg N),
      mul_nonneg hγ.le (Nat.cast_nonneg N)]
  have hx : C*(2:ℝ)^(-d*((j:ℝ)-i)) ≤ 1/(8*D) := by
    rw [neg_mul,Real.rpow_neg (by norm_num),← div_eq_mul_inv,
      div_le_div_iff₀ (by positivity) (by positivity),one_mul,mul_comm]
    refine hm.le.trans ?_
    rw [← Real.rpow_mul_natCast (by norm_num)]
    exact Real.rpow_le_rpow_of_exponent_le (by norm_num) (mul_le_mul_of_nonneg_left hg hd.le)
  have hw := W_pos hμ (hp₀.trans_le hp.1) j
  have hh := (div_le_div_iff₀ hw (by positivity)).mp (hu.trans hx)
  refine le_trans ?_ (le_mul_of_one_le_left hw.le hD')
  linarith only [hh]

variable {W : ℕ → ℝ} {M : ℕ}

theorem Band.decrease (h : Band W M) {i k : ℕ} (hik : i < k) (hk : k < M) :
    8*W k ≤ W i := by
  have he := h.power (i := i) (j := k-i) (by omega)
  rw [Nat.add_sub_of_le hik.le] at he
  exact le_trans (mul_le_mul_of_nonneg_right
    (le_self_pow₀ (by norm_num : (1:ℝ) ≤ 8) (show k-i ≠ 0 by omega)) (h.pos hk).le) he

theorem Band.radius_decrease (h : Band W M) {i k j : ℕ} (hik : i < k)
    (hk : k < M) {D : ℝ} (hD : 8^j ≤ D) :
    8*(radius W j D k*W k) ≤ radius W j D i*W i :=
  (h.scaled hD).decrease hik hk

end LPP.ReportRadius
