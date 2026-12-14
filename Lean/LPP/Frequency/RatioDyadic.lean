module

public import LPP.Frequency.RatioBasic
public import LPP.Frequency.RatioPower
public import LPP.Record.Growth
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Width ratios above the most recent record, (6.18), pp. 82–83 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Frequency
open Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p a β G K D A : ℝ} {m n : ℕ}

/-- The ratio R(hl)/R(hm) is the height ratio divided by the width ratio. -/
private theorem relative_eq (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (a : ℝ) (m : ℕ) :
    (W μ p (lastIndex μ p a m) / 2^(lastIndex μ p a m)) / (W μ p m / 2^m) =
      (2:ℝ)^(gap μ p a m:ℝ) / (W μ p m / W μ p (lastIndex μ p a m)) := by
  have hm := W_pos hμ hp m
  have hl := W_pos hμ hp (lastIndex μ p a m)
  rw [gap_cast, ← dyadic_ratio_eq]
  push_cast
  field_simp

theorem ratio_point (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (ha : 0 ≤ a) (hβ : β ∈ Ioo (1/2:ℝ) 1) (hG : 0 < G)
    (hK : 0 < K) (hD : 0 < D) (hA : 0 < A)
    (hl : W μ p m / W μ p (lastIndex μ p a m) ≤ D * (2:ℝ)^(gap μ p a m:ℝ))
    (hu : F μ p m / F μ p (lastIndex μ p a m) ≤ A * (2:ℝ)^(a*gap μ p a m))
    (hv : F μ p n / F μ p m ≤ K * (W μ p n / W μ p m)^β)
    (hg : ∀ i : ℕ, m ≤ i → (2:ℝ)^((i:ℝ)-lastIndex μ p a m) ≤
      G * (W μ p i / W μ p (lastIndex μ p a m)) * (F μ p i / F μ p (lastIndex μ p a m))^2)
    (hmn : m ≤ n) :
    W μ p m / W μ p n ≤
        (G * D * (K*A)^2)^(1/(1+2*β)) *
          2^(-(1/(1+2*β))*((n:ℝ)-m) + 2*a*gap μ p a m) ∧
      (W μ p (lastIndex μ p a m) / 2^(lastIndex μ p a m)) / (W μ p m / 2^m) ≤
        G * A^2 * 2^(2*a*gap μ p a m) := by
  let j := lastIndex μ p a m
  have hw := W_pos hμ hp m
  have hf := F_pos hμ hp m
  have h₁ := hg m le_rfl
  rw [← gap_cast] at h₁
  have h₂ : (2:ℝ)^(gap μ p a m:ℝ) * 2^((n:ℝ)-m) ≤
      G * (W μ p n / W μ p m * (W μ p m / W μ p j)) *
        (F μ p n / F μ p m * (F μ p m / F μ p j))^2 := by
    rw [← Real.rpow_add (by norm_num : (0:ℝ)<2),gap_cast,
      show (m:ℝ) - lastIndex μ p a m + ((n:ℝ)-m) = (n:ℝ)-j by unfold j; ring,
      show W μ p n / W μ p m * (W μ p m / W μ p j) = W μ p n / W μ p j by field_simp,
      show F μ p n / F μ p m * (F μ p m / F μ p j) = F μ p n / F μ p j by field_simp]
    exact hg n hmn
  have h := power_ratios hβ hG hK hA hD
    (div_pos hw (W_pos hμ hp j)) (div_pos (W_pos hμ hp n) hw)
    (div_pos hf (F_pos hμ hp j)) (div_pos (F_pos hμ hp n) hf)
    ha (Nat.cast_nonneg _) h₁ h₂ hl hu hv
  rw [inv_div] at h
  rw [relative_eq hμ hp]
  exact h

end LPP.Frequency

