module

public import LPP.Profile.SeparationSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Separation of fractions for nearby supporting slopes, p. 57 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.Profile
open Shape Directional

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {δ K e e' v w ε : ℝ}

private theorem fraction_gap (hμ : ConditionB μ) (hδ : 0 < δ) (hK : 0 < K)
    (hreg : ∀ x ∈ Icc δ (1 - δ), ∀ y ∈ Icc δ (1 - δ),
      |deriv (simplex μ) x - deriv (simplex μ) y| ≤ K * √|x - y|)
    (hv : v ∈ Icc δ (1 - δ)) (hw : w ∈ Icc δ (1 - δ))
    (hε : 0 < ε) (he : e + ε ≤ e')
    (hd : |deriv (simplex μ) v - e| ≤ ε / 4)
    (hd' : |deriv (simplex μ) w - e'| ≤ ε / 4) :
    (4 * K ^ 2)⁻¹ * ε ^ 2 ≤ v - w := by
  have hm : ε / 2 ≤ deriv (simplex μ) w - deriv (simplex μ) v := by
    linarith only [he, (abs_le.mp hd).2, (abs_le.mp hd').1]
  have hwv : w < v := by
    by_contra! hvw
    have hi {x : ℝ} (hx : x ∈ Icc δ (1 - δ)) : x ∈ Ioo (0 : ℝ) 1 :=
      ⟨hδ.trans_le hx.1, hx.2.trans_lt (sub_lt_self _ hδ)⟩
    have hl {x : ℝ} (hx : x ∈ Icc δ (1 - δ)) : x ∈ Icc (0 : ℝ) 1 :=
      ⟨(hi hx).1.le, (hi hx).2.le⟩
    rcases hvw.eq_or_lt with rfl | hvw
    · linarith only [hm, hε]
    have h := simplex_concave hμ
    have hdiff := (simplex_regular hμ).1
    have ha := (h.deriv_le_slope (hl hv) (hl hw) hvw (hdiff w (hi hw))).trans
      (h.slope_le_deriv (hl hv) (hl hw) hvw (hdiff v (hi hv)))
    linarith only [hm, hε, ha]
  have hb := hm.trans ((le_abs_self _).trans (hreg w hw v hv))
  rw [abs_sub_comm, abs_of_pos (sub_pos.mpr hwv)] at hb
  have hs := pow_le_pow_left₀ (half_pos hε).le hb 2
  rw [mul_pow, Real.sq_sqrt (sub_nonneg.mpr hwv.le)] at hs
  rw [inv_mul_le_iff₀ (by positivity)]
  linarith only [hs]

/-- The two errors of order `n^(-1/9)` consume at most half the slope
difference. A larger difference only strengthens the conclusion. -/
theorem fraction_separation (hμ : ConditionB μ) (e₀ e₁ : ℝ) {D : ℝ} (hD : 0 < D) :
    ∃ c : ℝ, 0 < c ∧ ∀ᶠ n : ℕ in atTop,
      ∀ e ∈ Icc e₀ e₁, ∀ e' ∈ Icc e₀ e₁, e + (n : ℝ) ^ (-1 / 12 : ℝ) ≤ e' →
      ∀ v ∈ Icc (0 : ℝ) 1, ∀ w ∈ Icc (0 : ℝ) 1,
      slopeGap μ e v ≤ D * (n : ℝ) ^ (-1 / 3 : ℝ) →
      slopeGap μ e' w ≤ D * (n : ℝ) ^ (-1 / 3 : ℝ) →
      c * (n : ℝ) ^ (-1 / 6 : ℝ) ≤ v - w := by
  obtain ⟨δ, K, hδ, _, hK, _, hreg, hest⟩ := slopeGap_estimates hμ e₀ e₁ hD
  refine ⟨(4 * K ^ 2)⁻¹, by positivity, ?_⟩
  filter_upwards [hest, eventually_gt_atTop (0 : ℕ),
    eventually_small_power (show (0 : ℝ) < 1 / 36 by norm_num)
      (show (0 : ℝ) < 1 / 4 by norm_num) (D + K)] with n hn hn0 hsmall
  intro e he e' he' hgap v hv w hw hg hg'
  have hn' : 0 < (n : ℝ) := Nat.cast_pos.mpr hn0
  have hε : 0 < (n : ℝ) ^ (-1 / 12 : ℝ) := Real.rpow_pos_of_pos hn' _
  have herr := mul_le_mul_of_nonneg_right hsmall hε.le
  rw [mul_assoc, ← Real.rpow_add hn',
    show -(1 / 36 : ℝ) + -1 / 12 = -1 / 9 by norm_num, one_div,
    inv_mul_eq_div] at herr
  obtain ⟨hv', hd⟩ := hn e he v hv hg
  obtain ⟨hw', hd'⟩ := hn e' he' w hw hg'
  have h := fraction_gap hμ hδ hK hreg hv' hw' hε hgap (hd.trans herr) (hd'.trans herr)
  rw [← Real.rpow_mul_natCast hn'.le,
    show (-1/12 : ℝ) * ((2 : ℕ) : ℝ) = -1/6 by norm_num] at h
  exact h

end LPP.Profile
