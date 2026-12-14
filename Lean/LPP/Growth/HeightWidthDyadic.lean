module

public import LPP.Growth.DyadicBasic
public import LPP.Growth.HeightWidthBasic
import Mathlib.Tactic.Linarith

/-! # Dyadic heights and uniform bounds on the normalized central scale, p. 67 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Growth.DyadicFamily
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}
  (d : DyadicFamily μ p₀ p₁)

theorem height_eq_one (j : ℕ) :
    ∀ᶠ n in atTop, (((2:ℕ)^j : ℕ) : ℤ) * d.height j 1 n = d.m n := by
  simpa using d.height_eq j 1

theorem height_half {j : ℕ} (hj : 1 ≤ j) :
    ∀ᶠ n in atTop, 2 * d.height j 1 n ≤ d.m n := by
  have hk : 2 ≤ (2:ℕ)^j := Nat.le_self_pow (by omega) 2
  filter_upwards [d.height_eq_one j] with n hn
  exact (mul_le_mul_of_nonneg_right (show (2:ℤ) ≤ ((2:ℕ)^j : ℕ) by exact_mod_cast hk)
    (d.height_pos j one_pos n).le).trans_eq hn

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
include hμ hp₀

theorem height_width_lower (hI : p₀ ≤ p₁) (j : ℕ) :
    ∃ c : ℝ, 0 < c ∧ ∀ᶠ n in atTop,
      c * width μ (d.p n) (d.m_pos n) ≤ (width μ (d.p n) (d.height_pos j one_pos n) : ℝ) := by
  obtain ⟨C,hC,h⟩ := width_multiple hμ hp₀ hI
  refine ⟨(C * (((2:ℕ)^j : ℕ) : ℝ))⁻¹, by positivity, ?_⟩
  filter_upwards [d.height_eq_one j] with n hn
  exact h _ (d.hp n) (d.height_pos j one_pos n) (d.m_pos n) (pow_pos (by decide) j) hn

theorem costScale_div_D_mem (n : ℕ) :
    costScale μ (d.p n) (d.m_pos n) / d.D n ∈ Icc (0 : ℝ) 2 := by
  have hp := hp₀.trans_le (d.hp n).1
  have hD := d.D_pos hμ hp₀ n
  refine ⟨div_nonneg (costScale_pos hμ hp (d.m_pos n)).le hD.le,(div_le_iff₀ hD).mpr ?_⟩
  have hc := (costScale_half_le_lossScale hμ hp (d.m_pos n)).trans
    (lossScale_le_maxScale μ (d.p n) (d.m_pos n) (d.m_pos n) le_rfl)
  have hm : maxScale μ (d.p n) (d.m_pos n) ≤ d.D n :=
    maxScale_mul hμ hp (d.ha n) (powerFactor_pos n)
  linarith only [hc,hm]

theorem costScale_div_D_lower (n : ℕ) :
    lossScale μ (d.p n) (d.m_pos n) / d.D n ≤ costScale μ (d.p n) (d.m_pos n) / d.D n :=
  div_le_div_of_nonneg_right (lossScale_le_costScale hμ (hp₀.trans_le (d.hp n).1) (d.m_pos n))
    (d.D_pos hμ hp₀ n).le

end LPP.Growth.DyadicFamily
