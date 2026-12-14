module

public import LPP.DualRatio.Error
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Cancelling the common height in a pair of second differences, p. 143 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal NNReal Classical Topology
namespace LPP.DualRatio
open Stationary Profile RecoveryBox GaussianMax BlockMaximum

variable {ι β Ω : Type*} [Fintype ι] [Fintype β] [Nonempty ι] [Nonempty β]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {a k : ℕ} {B A d : ℝ} {X : ℤ → Ω → ℝ}

open BrownianGrid (Edge)
open Shape (simplex)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v e p r R C n γ K : ℝ}
    {j T : ℤ}

open FixedSlope Truncated GaussianCurvature
open GaussianProjection (s)
open ReportRatio (D)
open Shape (label)
open Landscape (intercept)
variable {ε τ η q c u x y : ℝ}

theorem cancel {b : ℝ} (hA : 0 < A) (hB : 0 < B) (hu : 0 < u)
    (hs : B*u ≤ A/2) (hc : A*u ≤ c)
    (hx : |b*x-c| ≤ B*(u*u)) (hy : |b*y-c| ≤ B*(u*u)) :
    |y/x-1| ≤ (4*B/A)*u := by
  have hx' : A/2*u ≤ b*x := by
    linarith only [(abs_le.mp hx).1,hc,mul_le_mul_of_nonneg_right hs hu.le]
  have hp : 0 < b*x := (show 0 < A/2*u by positivity).trans_le hx'
  have hb := left_ne_zero_of_mul hp.ne'
  rw [← mul_div_mul_left y x hb,div_sub_one hp.ne',abs_div,abs_of_pos hp,div_le_iff₀ hp]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left hx' (by positivity : 0 ≤ 4*B/A*u))
  rw [show 4*B/A*u*(A/2*u) = 2*(B*(u*u)) by field_simp; ring]
  rw [two_mul]
  exact (abs_sub_le _ c _).trans (add_le_add hy (by rw [abs_sub_comm]; exact hx))

theorem two_scales {L : ℝ≥0} {σ : ℝ} {f : ℝ → ℝ}
    (h : Regular f L σ) (hε : 0 < ε) (hη : η ≤ ε/32) (hA : 0 < A) (hC : 0 < C)
    (hr : 0 < r) (hr' : r ≤ 1) (hL : (L:ℝ) ≤ r^(-η)) (hσ : r^η ≤ σ)
    (he : ∀ p : ℝ, |p| ≤ 2 → |Br μ d r T p-f p| ≤ C*r^ε)
    (hc : A*r^(ε/16) ≤ deriv (deriv f) 0) (hs : (16*C+2)*r^(ε/16) ≤ A/2) :
    let x := r^(1+ε/4)
    let Q := Curvature.Q (intercept (simplex μ)) d
    |Q (x/2)/Q x - 1| ≤ (4*(16*C+2)/A)*r^(ε/16) := by
  have hp : 0 < r^(ε/4) := by positivity
  have hu : r^(ε/4) ≤ 1 := Real.rpow_le_one hr.le hr' (by positivity)
  have hh (u : ℝ) (hu' : u ∈ Icc (r^(ε/4)/2) (r^(ε/4))) :
      |r^3*T*Curvature.Q (intercept (simplex μ)) d (r*u) - deriv (deriv f) 0| ≤
        (16*C+2)*(r^(ε/16)*r^(ε/16)) := by
    have hm : u ∈ Ioc (0:ℝ) 1 :=
      ⟨(half_pos hp).trans_le hu'.1,hu'.2.trans hu⟩
    rw [← Real.rpow_add hr,show ε/16+ε/16 = ε/8 by ring]
    exact (quotient h hr hm he).trans (scaled_error hε hη hC hr hr' hL hσ hu')
  have ht := half_le_self hp.le
  have hz := cancel hA (by positivity) (by positivity) hs hc
    (hh _ (right_mem_Icc.mpr ht)) (hh _ (left_mem_Icc.mpr ht))
  rw [← mul_div_assoc,show r*r^(ε/4) = r^(1+ε/4) by rw [Real.rpow_add hr,Real.rpow_one]] at hz
  exact hz

end LPP.DualRatio
