module
public import LPP.Growth.PowerContraction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-! Near-linear growth along dyadic squares if uniform contraction fails. -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Growth
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

/-- Start at two so every factor is admissible, including index zero. -/
def powerFactor (n : ℕ) : ℕ := 2 ^ (n + 1)

theorem powerFactor_two (n : ℕ) : 2 ≤ powerFactor n :=
  Nat.le_self_pow (Nat.succ_ne_zero n) 2

theorem powerFactor_pos (n : ℕ) : 0 < powerFactor n :=
  (by norm_num : 0 < (2 : ℕ)).trans_le (powerFactor_two n)

theorem powerFactor_sq_pos (n : ℕ) : 0 < ((powerFactor n ^ 2 : ℕ) : ℤ) :=
  Int.natCast_pos.mpr (pow_pos (powerFactor_pos n) _)

theorem powerFactor_tendsto : Tendsto powerFactor atTop atTop :=
  (tendsto_pow_atTop_atTop_of_one_lt (by decide : 1 < (2 : ℕ))).comp
    (tendsto_add_atTop_nat 1)

theorem powerFactor_ratio_tendsto :
    Tendsto (fun n => ((powerFactor n : ℝ)^2 - 1) / (powerFactor n : ℝ)^2)
      atTop (𝓝 1) := by
  have ht := (tendsto_natCast_atTop_atTop (R := ℝ)).comp powerFactor_tendsto
  have ht' : Tendsto (fun n => (powerFactor n : ℝ)^2) atTop atTop := ht.atTop_pow₀ two_ne_zero
  have h := (tendsto_const_nhds (x := (1 : ℝ))).div_atTop ht'
  have he (n) : ((powerFactor n : ℝ)^2 - 1) / (powerFactor n : ℝ)^2 =
      1 - 1 / (powerFactor n : ℝ)^2 := by
    have hp : 0 < (powerFactor n : ℝ) := Nat.cast_pos.mpr (powerFactor_pos n)
    rw [sub_div, div_self (by positivity)]
  simp_rw [he]
  simpa only [sub_zero] using (tendsto_const_nhds (x := (1 : ℝ))).sub h

/-- The labels and base heights witnessing failure at each dyadic square.
The explicit error is one copy of the scale at the base height. -/
theorem power_counterexample (hc : ¬ HeightContraction μ p₀ p₁) :
    ∃ (p : ℕ → ℝ) (a : ℕ → ℤ) (ha : ∀ n, 0 < a n),
      (∀ n, p n ∈ Icc p₀ p₁) ∧
      ∀ n, ((powerFactor n : ℝ)^2 - 1) * maxScale μ (p n) (ha n) <
        maxScale μ (p n) (mul_pos (powerFactor_sq_pos n) (ha n)) := by
  choose p a ha hp h using fun n => exists_large_ratio hc (powerFactor_two n)
  exact ⟨p,a,ha,hp,h⟩

theorem power_ratio_tendsto (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀)
    {p : ℕ → ℝ} {a : ℕ → ℤ} (ha : ∀ n, 0 < a n) (hp : ∀ n, p n ∈ Icc p₀ p₁)
    (h : ∀ n, ((powerFactor n : ℝ)^2 - 1) * maxScale μ (p n) (ha n) <
        maxScale μ (p n) (mul_pos (powerFactor_sq_pos n) (ha n))) :
    Tendsto (fun n => maxScale μ (p n) (mul_pos (powerFactor_sq_pos n) (ha n)) /
      ((powerFactor n : ℝ)^2 * maxScale μ (p n) (ha n))) atTop (𝓝 1) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le powerFactor_ratio_tendsto
    tendsto_const_nhds ?_ ?_
  · intro n
    have hM := maxScale_pos hμ (hp₀.trans_le (hp n).1) (ha n)
    have hk : 0 < (powerFactor n : ℝ) := Nat.cast_pos.mpr (powerFactor_pos n)
    rw [le_div_iff₀ (by positivity), ← mul_assoc, div_mul_cancel₀ _ (by positivity)]
    exact (h n).le
  · intro n
    have hM := maxScale_pos hμ (hp₀.trans_le (hp n).1) (ha n)
    have hk : 0 < (powerFactor n : ℝ) := Nat.cast_pos.mpr (powerFactor_pos n)
    rw [div_le_one (by positivity)]
    simpa only [Nat.cast_pow] using
      maxScale_mul hμ (hp₀.trans_le (hp n).1) (ha n) (pow_pos (powerFactor_pos n) 2)

end LPP.Growth

