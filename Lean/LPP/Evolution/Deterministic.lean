module

public import LPP.Evolution.Output
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Parabolic decay confines the supremum uniformly on compact output sets -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

def LinearGrowth (f : Curve) : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ x : ℝ, f x ≤ C*(1+|x|)

def KernelGrowth (hh : 0 < h) (M : Landscape.Field) : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ x y : ℝ, |slice hh M (x,y)+(x-y)^2/h| ≤ C*(1+|x|+|y|)

def Sublinear (w : Curve) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 ≤ C ∧ ∀ x : ℝ, |w x| ≤ C + ε*|x|

theorem Sublinear.input (hw : Sublinear w) (m : ℝ) : LinearGrowth (input m w) := by
  obtain ⟨K,hK,h⟩ := hw 1 zero_lt_one
  refine ⟨1+Real.sqrt 2*(K+1)+|m|,by positivity,?_⟩
  intro x
  rw [input_apply]
  have h₁ := mul_le_mul_of_nonneg_left ((le_abs_self _).trans (h x)) (Real.sqrt_nonneg 2)
  have h₂ := le_abs_self (m*x)
  rw [abs_mul] at h₂
  linarith only [h₁,h₂,Real.sqrt_nonneg 2,abs_nonneg m,abs_nonneg x,
    mul_nonneg (mul_nonneg (Real.sqrt_nonneg 2) hK) (abs_nonneg x)]

private theorem dominates {L D n : ℝ} (hh : 0 < h) (hD : 0 ≤ D)
    (hn : |y| ≤ n) (hx : 1 ≤ |x|) (hl : 2*h*(D+L)+2*n^2 ≤ |x|) :
    D+L*|x| ≤ (x-y)^2/h := by
  rw [le_div_iff₀ hh]
  have h₁ := mul_le_mul_of_nonneg_right hl (abs_nonneg x)
  have h₂ := pow_le_pow_left₀ (abs_nonneg y) hn 2
  rw [← sq,sq_abs] at h₁
  rw [sq_abs] at h₂
  linarith only [h₁,h₂,sq_nonneg (x-2*y),
    le_mul_of_one_le_right (sq_nonneg n) hx,
    le_mul_of_one_le_right (mul_nonneg hh.le hD) hx]

theorem localized_of_growth (hf : LinearGrowth f) (hg : KernelGrowth hh M) :
    Localized hh f M := by
  obtain ⟨L,hL,hl⟩ := hf
  obtain ⟨K,hK,hk⟩ := hg
  intro n
  have hc : Continuous (score hh f M 0) :=
    continuous_score hh continuous_const continuous_const continuous_const continuous_id
  obtain ⟨y₀,_,hy₀⟩ := isCompact_Icc.exists_isMinOn
    (nonempty_Icc.mpr (neg_le_self (Nat.cast_nonneg n : (0:ℝ) ≤ n))) hc.continuousOn
  let D := L+K*(1+n)+|score hh f M 0 y₀|+1
  have hD : 0 ≤ D := by unfold D; positivity
  obtain ⟨l,hl'⟩ := exists_nat_gt (max 1 (2*h*(D+(L+K))+2*(n:ℝ)^2))
  refine ⟨l,?_⟩
  intro y hy x hx
  have hd := dominates (L:=L+K) hh hD hy
    ((le_max_left ..).trans (hl'.le.trans hx))
    ((le_max_right ..).trans (hl'.le.trans hx))
  have h₁ := (abs_le.mp (hk x y)).2
  have h₂ : score hh f M 0 y₀ ≤ score hh f M 0 y := hy₀ (abs_le.mp hy)
  have h₃ := neg_le_abs (score hh f M 0 y₀)
  unfold D at hd
  change f x + slice hh M (x,y) ≤ _
  linarith only [hl x,hd,h₁,h₂,h₃,mul_le_mul_of_nonneg_left hy hK.le]

end LPP.Evolution
