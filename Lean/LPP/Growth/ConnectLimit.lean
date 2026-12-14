module

public import LPP.Growth.ConnectCover

/-! # The bounded covering argument in both cases on p. 67 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.Growth
open LowerTail Shape

/-- An upper tail that vanishes for the longer free score vanishes for
a maximum over a bounded multiple of the available connection width.
The thresholds may vary with n. -/
theorem freeStartMax_connection_tendsto {μ : Measure ℝ} [IsProbabilityMeasure μ]
    (hμ : ConditionB μ) {p t Z : ℕ → ℝ} {h l : ℕ → ℤ} {N : ℕ → ℕ} {C : ℝ}
    (hp : ∀ n, (∫ x, x ∂μ) < p n) (hh : ∀ n, 0 < h n) (hl : ∀ n, 0 < l n)
    (hw : ∀ᶠ n in atTop, (N n : ℝ) ≤ C * width μ (p n) (hh n))
    (hZ : ∀ᶠ n in atTop, t n + 6 * costScale μ (p n) (hh n) ≤ Z n)
    (ht : Tendsto (fun n => iid μ {ω | t n <
      freeScore (p n) (price μ (p n)) (add_pos (hl n) (hh n)) ω}) atTop (𝓝 0)) :
    Tendsto (fun n => iid μ {ω | Z n <
      freeStartMax (p n) (price μ (p n)) (hl n) (N n) ω}) atTop (𝓝 0) := by
  obtain ⟨K,hK⟩ := exists_nat_gt C
  let B (n : ℕ) := {ω | t n <
    freeScore (p n) (price μ (p n)) (add_pos (hl n) (hh n)) ω}
  let E (n : ℕ) := {ω | Z n < freeStartMax (p n) (price μ (p n)) (hl n) (N n) ω}
  have hb : Tendsto (fun n => (iid μ).real (B n)) atTop (𝓝 0) := by
    simpa only [measureReal_def, B, Function.comp_def, ENNReal.toReal_zero] using
      (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp ht
  have hm := (hb.const_mul 2).const_mul (K : ℝ)
  rw [mul_zero, mul_zero] at hm
  have he : Tendsto (fun n => (iid μ).real (E n)) atTop (𝓝 0) := by
    refine squeeze_zero' (.of_forall fun _ => measureReal_nonneg) ?_ hm
    filter_upwards [hw,hZ] with n hn hz
    have hw' : 0 < width μ (p n) (hh n) := widthAt_pos hμ (hp n) le_rfl
    have hN : N n < K * width μ (p n) (hh n) := by
      exact_mod_cast hn.trans_lt (mul_lt_mul_of_pos_right hK (Nat.cast_pos.mpr hw'))
    refine le_trans (measureReal_mono ?_)
      (freeStartMax_connection_cover hμ (hp n) (hh n) (hl n) hN (t n))
    exact fun ω hω => hz.trans_lt hω
  have h := ENNReal.tendsto_ofReal he
  rw [ENNReal.ofReal_zero] at h
  exact h.congr fun n => ENNReal.ofReal_toReal (measure_ne_top _ _)

end LPP.Growth
