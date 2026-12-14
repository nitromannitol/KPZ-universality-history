module

public import LPP.Slab.Scale
import Mathlib.Tactic.Linarith

/-! # Class parameters in the two-row iteration of Lemma 6.2 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab

/-- Deterministic data for all classes, working for either sign. -/
structure Parameters (μ : Measure ℝ) [IsProbabilityMeasure μ] (a b p : ℝ) (n : ℕ)
    (u χ K : ℝ) where
  hn : 0 < n
  hu : 1 ≤ u
  hχ : 0 < χ
  hK : 0 < K
  t : ℕ → ℝ
  z : ℕ → ℝ
  t_lower : ∀ j, (u * Λ μ p n / n)/4 ≤ t j
  t_upper : ∀ j, t j ≤ (u * Λ μ p n / n)/2
  t_pos : ∀ j, 0 < t j
  t_anti : Antitone t
  gap : ∀ j : ℕ, 4*z j = ((2:ℝ)^j*n) * (t j - t (j+1))
  label : ∀ (j : ℕ) (σ : ℝ), |σ| = 1 → p + σ*t (j+1) ∈ Icc a b
  z_pos : ∀ j, 0 < z j
  z_lower : ∀ (j : ℕ) (σ : ℝ), |σ| = 1 →
    K * (u^χ + (j:ℝ)) * Λ μ (p + σ*t (j+1)) (16*((2:ℝ)^j*n)) ≤ z j

namespace Parameters

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a b p u χ K : ℝ} {n : ℕ}
  (d : Parameters μ a b p n u χ K)

/-- The initial threshold implies the inequality needed on the first row. -/
theorem initial {k : ℕ} (hk : k ≤ n) :
    2*d.z 0 + k*d.t 1 < u * Λ μ p n := by
  have hg := d.gap 0
  rw [pow_zero,one_mul] at hg
  have hk' := mul_le_mul_of_nonneg_right (Nat.cast_le (α := ℝ) |>.mpr hk) (d.t_pos 1).le
  have hn : (0:ℝ) < n := Nat.cast_pos.mpr d.hn
  have ht := (le_div_iff₀ (by norm_num : (0:ℝ) < 2)).mp (d.t_upper 0)
  have hu := (le_div_iff₀ hn).mp ht
  have ht' := mul_pos hn (d.t_pos 1)
  norm_num only [Nat.zero_add] at hg
  linarith only [hg,hk',hu,ht',d.z_pos 0]

/-- Every subsequent class pays for the next comparison from the gap. -/
theorem subsequent {j k : ℕ} (hk : 2^j*n ≤ k) :
    2*d.z j + k*d.t (j+1) < k*d.t j := by
  have hk' : (2:ℝ)^j*n ≤ k := by exact_mod_cast hk
  have hg := (d.gap j).trans_le (mul_le_mul_of_nonneg_right hk'
    (sub_nonneg.mpr (d.t_anti (Nat.le_succ j))))
  linarith only [hg,d.z_pos j]

end Parameters
end LPP.Slab
