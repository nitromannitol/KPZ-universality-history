module

public import LPP.Profile.Middle
import Mathlib.Tactic.Linarith

/-!
# Bounding the middle gradients without the good event, p. 57

The input block maximum centered at the middle slope controls both the
translation and the affine input. This avoids separate estimates on the
weights in the exceptional event.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary Shape

/-- A single measurable bound on all gradient changes, obtained by
charging three times the maximum for each of the two output values. -/
def roughGradient (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (n : ℕ) (σ : State) : ℝ :=
  6 * max (blockMax (slope μ p) 0 (Finset.Icc (-(2*(n:ℤ))) (2*n)) (pinned (-(n:ℤ)) σ))
    (|slope μ p| + 1)

@[fun_prop] theorem measurable_roughGradient (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (p : ℝ) (n : ℕ) : Measurable (roughGradient μ p n) := by
  unfold roughGradient
  fun_prop

theorem roughGradient_nonneg (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (p : ℝ) (n : ℕ) (σ : State) : 0 ≤ roughGradient μ p n σ :=
  mul_nonneg (by norm_num) ((by positivity : 0 ≤ |slope μ p| + 1).trans (le_max_right ..))

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p a : ℝ}
  {σ : State} {n : ℕ} {m : Row} {i : ℤ}

theorem Middle.abs_input_sub_le_rough
    (hm : Middle (slope μ p) a (pinned (-(n:ℤ)) σ) m)
    (ha : |a| ≤ 1/8) {l : ℤ} (hl : |l| ≤ 2*(n:ℤ)) (hl' : |l+1| ≤ 2*(n:ℤ)) :
    |m l - pinned (-(n:ℤ)) σ l| ≤ roughGradient μ p n σ / 2 := by
  let d := slope μ p
  let h := pinned (-(n:ℤ)) σ
  let S := Finset.Icc (-(2*(n:ℤ))) (2*n)
  let R := max (blockMax d 0 S h) (|d|+1)
  have hB : |d| + 1 ≤ R := le_max_right ..
  have hR : 0 ≤ R := le_trans (by positivity) hB
  have hb (j : ℤ) (hj : |j| ≤ 2*(n:ℤ)) : |h j - d*j| ≤ R := by
    have hmem : j ∈ S := Finset.mem_Icc.mpr (abs_le.mp hj)
    have hh := le_blockMax d 0 hmem (pinned (-(n:ℤ)) σ)
    rw [pinned_zero, sub_zero, Int.cast_zero, sub_zero] at hh
    exact hh.trans (le_max_left ..)
  change |m l - h l| ≤ 6 * R / 2
  apply hm.abs_sub_le
  · rw [abs_sub_comm]
    exact (hb l hl).trans (by linarith only [hR])
  · rw [sub_self, abs_zero]
    positivity
  · have hr := hb (l+1) hl'
    rw [Int.cast_add, Int.cast_one] at hr
    change |h (l+1) + a - h l| ≤ _
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp (hb l hl), abs_le.mp hr,
      abs_le.mp ha, abs_le.mp (show |d| ≤ R - 1 by linarith only [hB])]

/-- The estimate is independent of the weights after the input layer. -/
theorem Middle.abs_output_sub_le_rough
    (hm : Middle (slope μ p) a (pinned (-(n:ℤ)) σ) m)
    (hn : 0 < n) (hi : |i| ≤ (n:ℤ)) (ha : |a| ≤ 1/8) (w : ℕ → Row) :
    |Qs w n m i - Qs w n (pinned (-(n:ℤ)) σ) i| ≤ roughGradient μ p n σ / 2 := by
  apply abs_Qs_sub_le_of_cone
  intro l hl
  rw [abs_le] at hi
  rw [mem_Icc] at hl
  exact hm.abs_input_sub_le_rough ha (by rw [abs_le]; omega) (by rw [abs_le]; omega)

/-- This estimate uses only the middle profile. -/
theorem Middle.abs_sub_pinned_le_rough
    (hm : Middle (slope μ p) a (pinned (-(n:ℤ)) σ) m)
    (hi : 2 * |i| + 2 ≤ (n:ℤ)) (ha : |a| ≤ 1/8) :
    |(Qs (later n σ) n m (i+1) - Qs (later n σ) n m i) - pinnedGradient n σ i| ≤
      roughGradient μ p n σ := by
  have hn : 0 < n := by have := abs_nonneg i; omega
  have hi₁ : |i| ≤ (n:ℤ) := by omega
  have hi₂ : |i+1| ≤ (n:ℤ) := by
    rw [abs_le]
    have he := abs_le.mp hi₁
    have h := le_abs_self i
    omega
  have hl := hm.abs_output_sub_le_rough hn hi₁ ha (later n σ)
  have hr := hm.abs_output_sub_le_rough hn hi₂ ha (later n σ)
  rw [pinnedGradient, abs_le]
  constructor <;> linarith only [abs_le.mp hl, abs_le.mp hr]

end LPP.Profile
