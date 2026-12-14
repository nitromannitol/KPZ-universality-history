module
public import LPP.Growth.DyadicGap
import Mathlib.Tactic.Ring

/-! A common subsequence for the negative-part means at all dyadic ratios. -/

@[expose] public section
noncomputable section

open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Growth
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

namespace DyadicFamily

variable (d : DyadicFamily μ p₀ p₁)

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
include hμ hp₀

theorem freeLoss_tendsto_of_base {ρ : ℕ → ℕ} {u : ℝ} (hρ : Tendsto ρ atTop atTop)
    (hu : Tendsto (fun n => freeLoss μ (d.p (ρ n)) (d.m_pos (ρ n)) / d.D (ρ n))
      atTop (𝓝 u))
    (j : ℕ) {L : ℕ} (hL : 0 < L) :
    Tendsto (fun n => freeLoss μ (d.p (ρ n)) (d.height_pos j hL (ρ n)) / d.D (ρ n))
      atTop (𝓝 ((L : ℝ) / 2 ^ j * u)) := by
  have hpow : 0 < (2 : ℕ)^j := by positivity
  have hu' : Tendsto (fun n => freeLoss μ (d.p (ρ n))
      (d.height_pos j hpow (ρ n)) / d.D (ρ n)) atTop (𝓝 u) := by
    apply hu.congr'
    filter_upwards [hρ.eventually (d.height_eq j 1)] with n hn
    have he : d.height j (2 ^ j) (ρ n) = d.m (ρ n) := by
      have h := d.height_mul j (2 ^ j) 1 (ρ n)
      rw [mul_one, Nat.cast_pow, Nat.cast_ofNat, hn, Nat.cast_one, one_mul] at h
      exact h.symm
    simp only [he]
  have hj : Tendsto (fun n => freeLoss μ (d.p (ρ n))
      (d.height_pos j one_pos (ρ n)) / d.D (ρ n)) atTop (𝓝 (u / 2 ^ j)) := by
    have hlim := (((d.freeLoss_gap_tendsto hμ hp₀ j hpow).comp hρ).add hu').div_const
      ((2 : ℝ) ^ j)
    simpa only [Function.comp_apply, sub_add_cancel, Nat.cast_pow, Nat.cast_ofNat,
      mul_div_cancel_left₀ _ (by positivity : (2 : ℝ)^j ≠ 0), zero_add] using hlim
  have hlim := (hj.const_mul (L : ℝ)).sub ((d.freeLoss_gap_tendsto hμ hp₀ j hL).comp hρ)
  simpa only [Function.comp_apply, sub_sub_cancel, sub_zero, div_mul_eq_mul_div,
    mul_div_assoc] using hlim

/-- Compactness is used only once, at the unscaled height. The vanishing
gap propagates that same subsequence to every fixed dyadic ratio. -/
theorem freeLoss_subseq :
    ∃ u ∈ Icc (0 : ℝ) 1, ∃ ρ : ℕ → ℕ, StrictMono ρ ∧
      ∀ (j : ℕ) {L : ℕ} (hL : 0 < L),
      Tendsto (fun n => freeLoss μ (d.p (ρ n)) (d.height_pos j hL (ρ n)) / d.D (ρ n))
        atTop (𝓝 ((L : ℝ) / 2 ^ j * u)) := by
  obtain ⟨u,hu,ρ,hρ,hlim⟩ := isCompact_Icc.tendsto_subseq (d.freeLoss_mem hμ hp₀)
  exact ⟨u,hu,ρ,hρ,fun j _ hL =>
    d.freeLoss_tendsto_of_base hμ hp₀ hρ.tendsto_atTop hlim j hL⟩

end DyadicFamily

end LPP.Growth

