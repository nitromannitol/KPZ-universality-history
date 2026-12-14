module

public import LPP.Profile.SeparationBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The slope error at an approximate contact, p. 57

We test the two supporting derivatives at displacements `±n^(-2/9)`.
The resulting error is the sum of the gap divided by that displacement
and the Hölder bound for the variation of the derivative.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology

namespace LPP.Profile
open Shape Landscape Directional

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {δ K e v t A : ℝ}

/-- A finite-difference estimate on a compact subinterval of the interior. -/
theorem abs_deriv_sub_le (hμ : ConditionB μ) (hδ : 0 < δ)
    (hK : ∀ x ∈ Icc δ (1 - δ), ∀ y ∈ Icc δ (1 - δ),
      |deriv (simplex μ) x - deriv (simplex μ) y| ≤ K * √|x - y|)
    (hv : v ∈ Icc (2 * δ) (1 - 2 * δ)) (ht : 0 < t) (htδ : t ≤ δ)
    (hg : slopeGap μ e v ≤ A * t) : |deriv (simplex μ) v - e| ≤ A + K * √t := by
  have hi : v ∈ Icc δ (1 - δ) := by constructor <;> linarith only [hv.1, hv.2, hδ]
  have hl : v - t ∈ Icc δ (1 - δ) := by
    constructor <;> linarith only [hv.1, hv.2, hδ, ht, htδ]
  have hr : v + t ∈ Icc δ (1 - δ) := by
    constructor <;> linarith only [hv.1, hv.2, hδ, ht, htδ]
  have ho {x : ℝ} (hx : x ∈ Icc δ (1 - δ)) : x ∈ Ioo (0 : ℝ) 1 :=
    ⟨hδ.trans_le hx.1, hx.2.trans_lt (sub_lt_self _ hδ)⟩
  have hv' : v ∈ Icc (0 : ℝ) 1 := ⟨(ho hi).1.le, (ho hi).2.le⟩
  rw [abs_le]
  constructor
  · have h := (slopeGap_deriv_bound hμ e hv' (ho hl)).trans hg
    have h₁ : e - deriv (simplex μ) (v - t) ≤ A := by
      apply le_of_mul_le_mul_right _ ht
      linarith only [h]
    have h₂ := hK v hi (v - t) hl
    rw [sub_sub_cancel, abs_of_pos ht] at h₂
    linarith only [h₁, (abs_le.mp h₂).1]
  · have h := (slopeGap_deriv_bound hμ e hv' (ho hr)).trans hg
    rw [add_sub_cancel_left] at h
    have h₁ := le_of_mul_le_mul_right h ht
    have h₂ := hK (v + t) hr v hi
    rw [add_sub_cancel_left, abs_of_pos ht] at h₂
    linarith only [h₁, (abs_le.mp h₂).1]

theorem eventually_small_power {r δ : ℝ} (hr : 0 < r) (hδ : 0 < δ) (C : ℝ) :
    ∀ᶠ n : ℕ in atTop, C * (n : ℝ) ^ (-r) ≤ δ := by
  have ht : Tendsto (fun n : ℕ => C * (n : ℝ) ^ (-r)) atTop (𝓝 0) := by
    simpa only [Function.comp_apply, mul_zero] using
      ((tendsto_rpow_neg_atTop hr).comp tendsto_natCast_atTop_atTop).const_mul C
  exact ht.eventually (ge_mem_nhds hδ)

/-- Uniform estimates on every compact interval of slopes. The constants and
threshold are independent of the slope and of the approximate contact. -/
theorem slopeGap_estimates (hμ : ConditionB μ) (e₀ e₁ : ℝ) {D : ℝ} (hD : 0 < D) :
    ∃ δ K : ℝ, 0 < δ ∧ δ ≤ 1 / 4 ∧ 0 < K ∧ 0 < D + K ∧
      (∀ x ∈ Icc δ (1 - δ), ∀ y ∈ Icc δ (1 - δ),
        |deriv (simplex μ) x - deriv (simplex μ) y| ≤ K * √|x - y|) ∧
      ∀ᶠ n : ℕ in atTop, ∀ e ∈ Icc e₀ e₁, ∀ v ∈ Icc (0 : ℝ) 1,
        slopeGap μ e v ≤ D * (n : ℝ) ^ (-1 / 3 : ℝ) →
        v ∈ Icc δ (1 - δ) ∧
          |deriv (simplex μ) v - e| ≤ (D + K) * (n : ℝ) ^ (-1 / 9 : ℝ) := by
  obtain ⟨δ, hδ, hδ', hloc⟩ := slopeGap_interior hμ e₀ e₁
  obtain ⟨K, hK, hreg⟩ := (simplex_regular hμ).2 δ (1 - δ) hδ
    (by linarith only [hδ']) (sub_lt_self _ hδ)
  refine ⟨δ, K, hδ, hδ', hK, add_pos hD hK, hreg, ?_⟩
  filter_upwards [eventually_gt_atTop (0 : ℕ),
    eventually_small_power (show (0:ℝ) < 1 / 3 by norm_num) hδ D,
    eventually_small_power (show (0:ℝ) < 2 / 9 by norm_num) hδ 1] with n hn hsmall ht e he v hv hg
  have hn' : 0 < (n : ℝ) := Nat.cast_pos.mpr hn
  rw [← neg_div] at hsmall
  rw [one_mul, ← neg_div] at ht
  have hi := hloc e he v hv (hg.trans hsmall)
  refine ⟨⟨by linarith only [hi.1, hδ], by linarith only [hi.2, hδ]⟩, ?_⟩
  have heq : D * (n : ℝ) ^ (-1 / 3 : ℝ) =
      D * (n : ℝ) ^ (-1 / 9 : ℝ) * (n : ℝ) ^ (-2 / 9 : ℝ) := by
    rw [mul_assoc, ← Real.rpow_add hn', show (-1/9:ℝ) + -2/9 = -1/3 by norm_num]
  have h := abs_deriv_sub_le hμ hδ hreg hi (Real.rpow_pos_of_pos hn' _) ht (hg.trans_eq heq)
  rw [Real.sqrt_eq_rpow, ← Real.rpow_mul hn'.le,
    show (-2/9:ℝ) * (1/2) = -1/9 by norm_num, ← add_mul] at h
  exact h

end LPP.Profile
