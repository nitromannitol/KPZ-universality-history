module

public import LPP.Truncated.Doubling
public import LPP.Truncated.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Lower bound at the center via the two inner support lines, p. 142 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology

namespace LPP.Truncated
open Stationary Layer Shape Landscape LowerTail Contact NeighborWidth StartLaw
open Profile (H pinned Row Realization)
open GaussianMax (peak)
open RecoveryBox (Index)
open BlockDensity (ArrayEnv)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T j : ℤ} {a : ℕ} {s : State}
  {d e p r v R B C c z n : ℝ}

/-- The two support inequalities at the half-radius give the integral
lower bound directly. The middle symmetric difference is nonnegative. -/
theorem second_secant (hμ : ConditionB μ) (d : ℝ) (hr : 0 < r) (hT : 0 < T) (u : ℝ) :
    r^2*T*(u/2)*M μ d (r*u/2) ≤
      Br μ d r T u + Br μ d r T (-u) - 2 * Br μ d r T 0 := by
  have h₁ := intercept_increment hμ (d+r*u/2) (d+r*u)
  have h₂ := intercept_increment hμ (d-r*u/2) (d-r*u)
  have h₃ := intercept_increment hμ d (d+r*u/2)
  have h₄ := intercept_increment hμ d (d-r*u/2)
  have hx : r*u/2*M μ d (r*u/2) ≤
      intercept (simplex μ) (d+r*u) + intercept (simplex μ) (d-r*u)
        - 2*intercept (simplex μ) d := by
    unfold M
    linarith only [h₁,h₂,h₃,h₄]
  have hh := mul_le_mul_of_nonneg_left hx (mul_pos hr (Int.cast_pos.mpr hT)).le
  simp only [Br,mul_neg,← sub_eq_add_neg,mul_zero,add_zero]
  linarith only [hh]

theorem second_lower (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ q c : ℝ, 1 ≤ q ∧ 0 < c ∧ ∀ d : ℝ, |d| ≤ R →
      ∀ r : ℝ, 0 < r → ∀ n : ℝ, 1 ≤ n → r^2*n = 1 →
      let T := Slab.height μ (label μ d) n
      ∀ u ∈ Ioc (0:ℝ) 1, c*u^(q+1) ≤
        Br μ d r T u + Br μ d r T (-u) - 2 * Br μ d r T 0 := by
  obtain ⟨q,c,hq,hc,hv⟩ := variation_lower hμ hR
  obtain ⟨_,b,_,_,hb,_,ht⟩ := crossing hμ hR
  refine ⟨q,c*b/2,hq,by positivity,?_⟩
  intro d hd r hr n hn hrn T u hu
  have hT : 0 < T := Slab.height_pos ..
  have hr₁ : r^2 ≤ 1 := (le_mul_of_one_le_right (sq_nonneg _) hn).trans_eq hrn
  have hr₂ : r ≤ 1 := by nlinarith only [hr₁]
  have hu' := hu.1
  have h₁ : b ≤ r^2*T*M μ d r := (ht d hd r hr n hn hrn).2.2.2.2.1
  have h₂ := hv d hd r ⟨hr,hr₂⟩ u hu
  refine le_trans ?_ (second_secant hμ d hr hT u)
  refine le_trans ?_ (mul_le_mul_of_nonneg_left h₂ (by positivity : 0 ≤ r^2*T*(u/2)))
  rw [Real.rpow_add_one hu'.ne']
  linarith only [mul_le_mul_of_nonneg_right h₁ (by positivity : 0 ≤ c*u^q*u)]

end LPP.Truncated
