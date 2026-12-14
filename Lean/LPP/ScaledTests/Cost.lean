module

public import LPP.BarrierLength.Mesh
public import LPP.Switching.Cost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Polynomial observation windows and logarithmic radii, Lemma 14.3 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.ScaledTests
open Landscape ParabolicBox Evolution HeightChange TwoSided BarrierLength

variable {W P Q : ProbabilityMeasure Curve} {ν τ M : ProbabilityMeasure Landscape.Field}
    {δ ε r c u v t : ℝ} {l g : Curve}

open Switching (cost)

private theorem polynomial {a b d : ℝ} {O : Finset ℝ} (hd : 1 ≤ d) (hab : a < b)
    (hb : b-a ≤ d) (hO : (O.card:ℝ) ≤ d) : cost a b O ≤ 90 * d^3 := by
  have h₁ : b-a+2 ≤ 3*d := by linarith
  have h₂ : (O.card:ℝ) + 3*(b-a+2) ≤ 10*d := by linarith
  have hd' := zero_le_one.trans hd
  have h₀ : 0 < b-a+2 := by linarith
  exact (mul_le_mul (pow_le_pow_left₀ h₀.le h₁ 2) h₂ (by positivity) (by positivity)).trans_eq
    (by ring)

theorem negligible {K k m : ℝ} (hK : 0 < K) (hk : 0 < k) (hm : 0 ≤ m) (N : ℝ) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ {a b : ℝ} {O : Finset ℝ}, a < b → b-a ≤ δ^(-m) →
      (O.card:ℝ) ≤ δ^(-m) → cost a b O * (K * Real.exp (-k * (r0 δ / 2))) ≤ δ^N := by
  filter_upwards [radius_eventually,
    exp_small (half_pos hk) (by positivity : 0 < 90*K) (N+3*m)] with δ hd he
  intro a b O hab hb hO
  have hpos := hd.1
  have h₁ := Real.one_le_rpow_of_pos_of_le_one_of_nonpos hpos hd.2.1 (neg_nonpos.mpr hm)
  refine (mul_le_mul_of_nonneg_right (polynomial h₁ hab hb hO) (by positivity)).trans ?_
  calc
    _ = (δ^(-m))^3 * (90*K * Real.exp (-(k/2)*r0 δ)) := by
      rw [show -k * (r0 δ/2) = -(k/2)*r0 δ by ring]
      ring
    _ ≤ (δ^(-m))^3 * δ^(N+3*m) := mul_le_mul_of_nonneg_left he (by positivity)
    _ = δ^N := by
      rw [← Real.rpow_mul_natCast hpos.le,← Real.rpow_add hpos]
      congr 1
      push_cast
      ring

end LPP.ScaledTests
