module

public import LPP.Profile.SeparationFraction
public import LPP.Profile.AncestorMax
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Separation of maximizing origins at neighboring outputs, p. 57 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.Profile
open Shape Landscape

/-- Fraction of horizontal steps from input station `l` to output station `i`. -/
def startFraction (n : ℕ) (i l : ℤ) : ℝ := ((i - l : ℤ) : ℝ) / n

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {n : ℕ} {i j l k : ℤ}

theorem startFraction_mem (hn : 0 < n) (hl : l ∈ Icc (i - n) i) :
    startFraction n i l ∈ Icc (0 : ℝ) 1 := by
  have hn' : 0 < (n : ℝ) := Nat.cast_pos.mpr hn
  refine ⟨div_nonneg (by exact_mod_cast sub_nonneg.mpr hl.2) hn'.le,
    (div_le_one hn').mpr ?_⟩
  exact_mod_cast (show i - l ≤ (n : ℤ) by have := hl.1; omega)

theorem startFraction_mul (hn : 0 < n) (i l : ℤ) :
    startFraction n i l * n = (i : ℝ) - l := by
  rw [startFraction, div_mul_cancel₀ _ (Nat.cast_pos.mpr hn).ne', Int.cast_sub]

/-- Divide the comparison between the output, input and arrival weight
by the number of layers. Only an upper bound on the input and the arrival
weight and a lower bound on the output are required. -/
theorem slopeGap_le_of_route {A B D e F H Y : ℝ} (hn : 0 < n) (hD : A + B + F ≤ D)
    (hY : e * i + n * intercept (simplex μ) e - A * (n : ℝ) ^ (2 / 3 : ℝ) ≤ Y)
    (hH : H ≤ e * l + B * (n : ℝ) ^ (2 / 3 : ℝ))
    (hw : Y ≤ H + (n * simplex μ (startFraction n i l) + F * (n : ℝ) ^ (2 / 3 : ℝ))) :
    slopeGap μ e (startFraction n i l) ≤ D * (n : ℝ) ^ (-1 / 3 : ℝ) := by
  have hn' : 0 < (n : ℝ) := Nat.cast_pos.mpr hn
  have he : (n : ℝ) ^ (-1/3 : ℝ) * n = (n : ℝ) ^ (2/3 : ℝ) := by
    rw [← Real.rpow_add_one hn'.ne', show (-1 / 3 : ℝ) + 1 = 2 / 3 by norm_num]
  apply le_of_mul_le_mul_right _ hn'
  rw [mul_assoc, he, slopeGap]
  linarith only [hY, hH, hw, congrArg (e * ·) (startFraction_mul hn i l),
    mul_le_mul_of_nonneg_right hD (Real.rpow_nonneg hn'.le (2 / 3 : ℝ))]

private theorem fraction_to_origin {c : ℝ} (hn : 0 < n)
    (hsize : 1 ≤ c / 2 * (n : ℝ) ^ (5 / 6 : ℝ)) (hij : i ≤ j + 1)
    (hgap : c * (n : ℝ) ^ (-1 / 6 : ℝ) ≤ startFraction n i l - startFraction n j k) :
    c / 2 * (n : ℝ) ^ (5 / 6 : ℝ) ≤ ((k - l : ℤ) : ℝ) := by
  have hn' : 0 < (n : ℝ) := Nat.cast_pos.mpr hn
  have h := mul_le_mul_of_nonneg_right hgap hn'.le
  rw [mul_assoc, ← Real.rpow_add_one hn'.ne', show (-1/6:ℝ) + 1 = 5/6 by norm_num,
    sub_mul, startFraction_mul hn, startFraction_mul hn] at h
  rw [Int.cast_sub]
  have hij' : (i : ℝ) ≤ j + 1 := by exact_mod_cast hij
  linarith only [h, hij', hsize]

/-- The higher slope starts to the right. The condition `i ≤ j + 1`
allows the lower-slope output to lie one station farther right. -/
theorem origin_separation (hμ : ConditionB μ) (e₀ e₁ : ℝ) {D : ℝ} (hD : 0 < D) :
    ∃ c : ℝ, 0 < c ∧ ∀ᶠ n : ℕ in atTop,
      ∀ e ∈ Icc e₀ e₁, ∀ e' ∈ Icc e₀ e₁, e + (n : ℝ) ^ (-1 / 12 : ℝ) ≤ e' →
      ∀ (i j l k : ℤ), i ≤ j + 1 → l ∈ Icc (i - n) i → k ∈ Icc (j - n) j →
      slopeGap μ e (startFraction n i l) ≤ D * (n : ℝ) ^ (-1 / 3 : ℝ) →
      slopeGap μ e' (startFraction n j k) ≤ D * (n : ℝ) ^ (-1 / 3 : ℝ) →
      c * (n : ℝ) ^ (5 / 6 : ℝ) ≤ ((k - l : ℤ) : ℝ) := by
  obtain ⟨c, hc, hf⟩ := fraction_separation hμ e₀ e₁ hD
  have ht : Tendsto (fun n : ℕ => (n : ℝ) ^ (5 / 6 : ℝ)) atTop atTop :=
    (tendsto_rpow_atTop (by norm_num : (0 : ℝ) < 5/6)).comp tendsto_natCast_atTop_atTop
  refine ⟨c / 2, half_pos hc, ?_⟩
  filter_upwards [hf, eventually_gt_atTop (0 : ℕ),
    ht.eventually (eventually_ge_atTop (1 / (c / 2)))] with n hn hn0 hlarge
  intro e he e' he' hgap i j l k hij hl hk hg hg'
  have hsize : 1 ≤ c / 2 * (n : ℝ) ^ (5 / 6 : ℝ) := by
    rw [mul_comm]
    exact (div_le_iff₀ (half_pos hc)).mp hlarge
  exact fraction_to_origin hn0 hsize hij
    (hn e he e' he' hgap _ (startFraction_mem hn0 hl) _ (startFraction_mem hn0 hk) hg hg')

end LPP.Profile
