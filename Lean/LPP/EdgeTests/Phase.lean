module

public import LPP.EdgeTests.Outer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A common phase at low frequencies, Lemma 14.2 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.EdgeTests
open Landscape ParabolicBox Evolution HeightChange TwoSided
open StripLaw (Family)
open LocalChange (joint truncated)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r ε : ℝ} {hh : 0 < h} {S : Finset ℝ} {O : Finset ↥S} {x a b y : S}
    {Q : ProbabilityMeasure (Family S)}

variable {ψ : (↥O → ℝ) → ℂ} {C c A a₀ δ ξ ζ : ℝ}

open SlopeTransform (Jr)

def limit (p q : ℂ) := Complex.exp ((p^3 - q^3)/24)

def correction (ξ ζ : ℝ) := limit 0 (slope ξ) * limit (slope ζ) 0

theorem norm_limit_left (ξ : ℝ) : ‖limit 0 (slope ξ)‖ = 1 := by
  simp [limit,Complex.norm_exp,slope,pow_succ]

theorem norm_limit_right (ζ : ℝ) : ‖limit (slope ζ) 0‖ = 1 := by
  simp [limit,Complex.norm_exp,slope,pow_succ]

theorem norm_correction (ξ ζ : ℝ) : ‖correction ξ ζ‖ = 1 := by
  rw [correction,norm_mul,norm_limit_left,norm_limit_right,one_mul]

theorem norm_slope (ξ : ℝ) : ‖slope ξ‖ = 2 * |ξ| := by
  simp [slope]

theorem slope_control (hε : 0 < ε) (hf : ξ^2+ζ^2 ≤ (ε/2)^2) :
    ‖slope ξ‖ ≤ ε ∧ ‖slope ζ‖ ≤ ε := by
  rw [norm_slope,norm_slope]
  constructor
  · have he : |ξ| ≤ ε/2 :=
      le_of_sq_le_sq (by rw [sq_abs]; linarith [sq_nonneg ζ]) (by positivity)
    linarith
  have he : |ζ| ≤ ε/2 :=
    le_of_sq_le_sq (by rw [sq_abs]; linarith [sq_nonneg ξ]) (by positivity)
  linarith

theorem product_error {u v x y : ℂ} {B : ℝ} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1)
    (hu : ‖u-x‖ ≤ δ) (hv : ‖v-y‖ ≤ δ) (hδ : δ ≤ B) :
    ‖x*y-u*v‖ ≤ (B+2)*δ := by
  have h₁ : ‖u‖ ≤ B+1 := by
    simpa only [sub_add_cancel,hx] using
      ((norm_add_le (u-x) x).trans (add_le_add (hu.trans hδ) hx.le))
  rw [show x*y-u*v = (x-u)*y + u*(y-v) by ring]
  refine (norm_add_le ..).trans ?_
  rw [norm_mul,norm_mul,hy,mul_one,norm_sub_rev x u,norm_sub_rev y v]
  exact (add_le_add hu (mul_le_mul h₁ hv (norm_nonneg _) ((norm_nonneg _).trans h₁))).trans_eq
    (by ring)

theorem normalized_phase (hW : IsBrownian W) (ht : LimitProperties ν) :
    ∃ δ A a₀ : ℝ, 0 < δ ∧ 0 < A ∧ 0 < a₀ ∧ ∀ {h : ℝ} (hh : 0 < h),
      ∀ {r : ℝ}, 1 ≤ r → ∀ ξ ζ : ℝ, ξ^2+ζ^2 ≤ δ →
        ‖correction ξ ζ - Jr W ν hh r 0 (slope ξ) * Jr W ν hh r (slope ζ) 0‖ ≤
          A * Real.exp (-a₀*r) := by
  obtain ⟨ε,C,c,hε,hC,hc,he⟩ := SlopeTransform.equation_14_3 hW ht
  refine ⟨(ε/2)^2,(C+2)*C,c,by positivity,by positivity,hc,?_⟩
  intro h hh r hr ξ ζ hf
  obtain ⟨hξ,hζ⟩ := slope_control hε hf
  have h0 : ‖(0:ℂ)‖ ≤ ε := by simpa only [norm_zero] using hε.le
  rw [mul_assoc]
  exact product_error (norm_limit_left ξ) (norm_limit_right ζ)
    (he hh r hr _ _ h0 hξ) (he hh r hr _ _ hζ h0)
    (mul_le_of_le_one_right hC.le (Real.exp_le_one_iff.mpr
      (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hc.le) (zero_le_one.trans hr))))

end LPP.EdgeTests
