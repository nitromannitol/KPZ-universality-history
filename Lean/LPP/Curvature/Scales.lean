module

public import LPP.Curvature.Variation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # The exact width and cost exponents for all positive heights, p. 144 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Curvature

variable {f : ℝ → ℝ} {x a b d e C R τ h : ℝ}

open Shape Contact Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v w : ℝ}
variable (hμ : ConditionB μ) (hr : LocalRatio (intercept (simplex μ)))
include hμ hr

open NeighborWidth

omit hμ hr in
theorem powers {u x a b : ℝ} (hu : 0 < u) (hx : 0 < x) (ha : 0 < a) (hb : 0 < b)
    (hl : a*u ≤ x*Real.sqrt x) (hr : x*Real.sqrt x ≤ b*u) :
    a^(2/3:ℝ)*u^(2/3:ℝ) ≤ x ∧ x ≤ b^(2/3:ℝ)*u^(2/3:ℝ) ∧
    a^(1/3:ℝ)*u^(1/3:ℝ) ≤ Real.sqrt x ∧ Real.sqrt x ≤ b^(1/3:ℝ)*u^(1/3:ℝ) := by
  have h : x*Real.sqrt x = x^(3/2:ℝ) := by
    rw [Real.sqrt_eq_rpow,show (3/2:ℝ) = 1+1/2 by norm_num,Real.rpow_add hx,Real.rpow_one]
  have h' (p : ℝ) (hp : 0 ≤ p) :
      a^p*u^p ≤ x^((3/2)*p) ∧ x^((3/2)*p) ≤ b^p*u^p := by
    rw [← Real.mul_rpow ha.le hu.le,← Real.mul_rpow hb.le hu.le,Real.rpow_mul hx.le,← h]
    exact ⟨Real.rpow_le_rpow (by positivity) hl hp,Real.rpow_le_rpow (by positivity) hr hp⟩
  have hw := h' (2/3) (by norm_num)
  have hs := h' (1/3) (by norm_num)
  rw [show (3/2:ℝ)*(2/3)=1 by norm_num,Real.rpow_one] at hw
  rw [show (3/2:ℝ)*(1/3)=1/2 by norm_num,← Real.sqrt_eq_rpow] at hs
  exact ⟨hw.1,hw.2,hs⟩

theorem scales (hR : 0 ≤ R) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ d : ℝ, |d| ≤ R → ∀ {T : ℤ} (hT : 0 < T),
      c*(T:ℝ)^(2/3:ℝ) ≤ W μ d hT ∧ W μ d hT ≤ C*(T:ℝ)^(2/3:ℝ) ∧
      c*(T:ℝ)^(1/3:ℝ) ≤ A μ d hT ∧ A μ d hT ≤ C*(T:ℝ)^(1/3:ℝ) := by
  obtain ⟨a,b,ha,hb,h⟩ := width_product hμ hr hR
  obtain ⟨_,c,C,_,hc,hC,hq⟩ := slope_scales hμ hR
  refine ⟨min (a^(2/3:ℝ)) (c*a^(1/3:ℝ)),max (b^(2/3:ℝ)) (C*b^(1/3:ℝ)),
    lt_min (by positivity) (by positivity),lt_max_of_lt_left (by positivity),?_⟩
  intro d hd T hT
  have ht : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  obtain ⟨hu,hv⟩ := h d hd hT
  obtain ⟨hl,hr',hl',hr''⟩ := powers ht (W_pos hμ d hT) ha hb hu hv
  obtain ⟨_,_,h₁,h₂⟩ := hq d hd hT
  refine ⟨(mul_le_mul_of_nonneg_right (min_le_left ..) (by positivity)).trans hl,
    hr'.trans (mul_le_mul_of_nonneg_right (le_max_left ..) (by positivity)),?_,?_⟩
  · refine (mul_le_mul_of_nonneg_right (min_le_right ..) (by positivity)).trans ?_
    rw [mul_assoc]
    exact (mul_le_mul_of_nonneg_left hl' hc.le).trans h₁
  refine le_trans ?_ (mul_le_mul_of_nonneg_right (le_max_right ..) (by positivity))
  rw [mul_assoc]
  exact h₂.trans (mul_le_mul_of_nonneg_left hr'' hC.le)

end LPP.Curvature
