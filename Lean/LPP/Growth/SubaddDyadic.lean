module

public import LPP.Growth.SubaddNormalized
public import LPP.Growth.Dyadic
import Mathlib.Tactic.FieldSimp

/-! # Concentration of the negative part at every dyadic height, p. 67 -/

@[expose] public section
noncomputable section
open MeasureTheory Filter
open scoped Topology

namespace LPP.Growth.DyadicFamily
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ} (d : DyadicFamily μ p₀ p₁)
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) {ρ : ℕ → ℕ} {u : ℝ}
  (hρ : StrictMono ρ)
  (hb : ∀ (j : ℕ) {L : ℕ} (hL : 0 < L),
    Tendsto (fun n => freeLoss μ (d.p (ρ n)) (d.height_pos j hL (ρ n)) / d.D (ρ n))
      atTop (𝓝 ((L : ℝ) / 2 ^ j * u)))

include hμ hp₀ hρ hb

/-- At fixed division into `2^i` pieces, the defect and the centering error
vanish on the common subsequence. Then let the division get finer. -/
theorem tendsto_negative_L1 (j : ℕ) {L : ℕ} (hL : 0 < L) :
    Tendsto (fun n => ∫ ω, |(freeScore (d.p (ρ n)) (price μ (d.p (ρ n)))
      (d.height_pos j hL (ρ n)) ω)⁻ / d.D (ρ n) - (L : ℝ) / 2^j * u| ∂iid μ)
        atTop (𝓝 0) := by
  let r := (L : ℝ) / 2^j
  let C := 2 * lossMomentConstant * r
  let b := fun (k n : ℕ) => freeLoss μ (d.p (ρ n)) (d.height_pos k hL (ρ n)) / d.D (ρ n)
  refine tendsto_zero_of_dyadic_bounds (fun _ => integral_nonneg fun _ => abs_nonneg _) C ?_
  intro i
  let K := (2:ℕ)^i
  have hK : 0 < K := by unfold K; positivity
  have hK' : (K:ℝ) = 2^i := by simp [K]
  have hR : (L : ℝ) / 2^(j+i) = r / K := by
    rw [hK', pow_add, div_mul_eq_div_div]
  let a := C / Real.sqrt (K:ℝ)
  refine ⟨fun n => a + ((K:ℝ) * b (j+i) n - b j n) + |(K:ℝ) * b (j+i) n - r*u|, ?_, ?_⟩
  · have h₁ : Tendsto (fun n => (K:ℝ) * b (j+i) n) atTop (𝓝 (r*u)) := by
      have h := (hb (j+i) hL).const_mul (K:ℝ)
      rw [hR, ← mul_assoc, mul_div_cancel₀ _ (Nat.cast_pos.mpr hK).ne'] at h
      exact h
    have h₂ : Tendsto (b j) atTop (𝓝 (r*u)) := hb j hL
    have h := ((tendsto_const_nhds (x := a)).add (h₁.sub h₂)).add
      (h₁.sub (tendsto_const_nhds (x := r*u))).abs
    simp only [sub_self, abs_zero, add_zero] at h
    rw [← hK']
    exact h
  · filter_upwards [hρ.tendsto_atTop.eventually (d.height_div j L i),
      hρ.tendsto_atTop.eventually (d.freeAbsMean_bound hμ hp₀ (j+i) hL)] with n he hd
    have he' : (K : ℤ) * d.height (j+i) L (ρ n) = d.height j L (ρ n) := by
      simpa only [K, Nat.cast_pow, Nat.cast_ofNat] using he
    rw [hR] at hd
    exact freeLoss_normalized hμ (hp₀.trans_le (d.hp (ρ n)).1) (d.height_pos (j+i) hL (ρ n))
      (d.height_pos j hL (ρ n)) hK he' (d.D_pos hμ hp₀ (ρ n)) hd (r*u)

/-- The negative parts converge in probability along the subsequence
selected from their means, simultaneously at all positive dyadic ratios. -/
theorem tendsto_negative (j : ℕ) {L : ℕ} (hL : 0 < L) :
    TendstoInMeasure (iid μ) (fun n ω => (freeScore (d.p (ρ n)) (price μ (d.p (ρ n)))
      (d.height_pos j hL (ρ n)) ω)⁻ / d.D (ρ n))
        atTop (fun _ => (L : ℝ) / 2^j * u) :=
  inMeasure_of_integral_abs
    (fun n => (integrable_loss hμ (hp₀.trans_le (d.hp (ρ n)).1)
      (d.height_pos j hL (ρ n))).div_const _)
    (d.tendsto_negative_L1 hμ hp₀ hρ hb j hL)

end LPP.Growth.DyadicFamily
