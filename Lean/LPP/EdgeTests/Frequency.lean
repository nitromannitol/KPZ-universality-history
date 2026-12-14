module

public import LPP.EdgeTests.Low
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Combination of low and high frequency estimates for two field laws -/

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

/-- Away from zero reserve one Gaussian factor for the inversion step. -/
private theorem both_ranges {K k n m t : ℝ} (hr : 1 ≤ r) (hn : 1 ≤ n) (ht : 0 ≤ t)
    (hK : 0 ≤ K) (hl : t ≤ δ → m ≤ n * (K * Real.exp (-k*r)))
    (hu : m ≤ 2*Real.exp (-3*r*t)) :
    m ≤ n * ((2+K*Real.exp δ) * Real.exp (-(min k δ)*r)) * Real.exp (-t) := by
  have hr' := zero_le_one.trans hr
  have hn' := zero_le_one.trans hn
  rcases le_total t δ with hd|hd
  · refine (hl hd).trans ?_
    rw [mul_assoc n _ (Real.exp (-t))]
    apply mul_le_mul_of_nonneg_left _ hn'
    refine (relax hK (min_le_left k δ) hr').trans ?_
    let z := -(min k δ)*r
    have h₁ := Real.one_le_exp (sub_nonneg.mpr hd)
    have h₂ := le_mul_of_one_le_right (mul_nonneg hK (Real.exp_pos z).le) h₁
    rw [sub_eq_add_neg,Real.exp_add] at h₂
    refine h₂.trans ?_
    unfold z
    rw [add_mul,add_mul]
    exact (le_add_of_nonneg_left (by positivity :
      0 ≤ 2*Real.exp (-(min k δ)*r)*Real.exp (-t))).trans_eq (by ring)
  refine hu.trans ?_
  have h₁ : -3*r*t ≤ -(min k δ)*r + -t := by
    have he := mul_le_mul_of_nonneg_right ((min_le_right k δ).trans hd) hr'
    have he' := mul_le_mul_of_nonneg_right hr ht
    nlinarith only [he,he',ht]
  refine (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr h₁) zero_le_two).trans ?_
  rw [Real.exp_add,← mul_assoc]
  exact mul_le_mul_of_nonneg_right
    ((mul_le_mul_of_nonneg_right (le_add_of_nonneg_right (by positivity)) (by positivity)).trans
      (le_mul_of_one_le_left (by positivity) hn)) (Real.exp_pos _).le

variable {τ : ProbabilityMeasure Landscape.Field} {C' c' : ℝ} {Q' : ProbabilityMeasure (Family S)}

def Frequency (W : ProbabilityMeasure Curve) (ν τ : ProbabilityMeasure Landscape.Field)
    (C c C' c' K k : ℝ) : Prop :=
  ∀ {h r : ℝ} {hh : 0 < h} {S : Finset ℝ} {O : Finset ↥S} {x a b y : S}
    {Q Q' : ProbabilityMeasure (Family S)}, LocalChange.Coupling W ν hh r 5 C c Q →
    LocalChange.Coupling W τ hh r 5 C' c' Q' → Window r O x a b y →
    ∀ {ψ : (↥O → ℝ) → ℂ}, Measurable ψ → (∀ t, ‖ψ t‖ ≤ 1) → ∀ ξ ζ : ℝ,
      ‖transform W Q hh r O x a b y ψ ξ ζ false - transform W Q' hh r O x a b y ψ ξ ζ false‖ ≤
        O.card * (K * Real.exp (-k*r)) * Real.exp (-(ξ^2+ζ^2))

theorem frequency (hW : IsBrownian W) (ht : LimitProperties ν) (hu : LimitProperties τ)
    (hC : 0 < C) (hc : 0 < c) (hC' : 0 < C') (hc' : 0 < c') :
    ∃ K k, 0 < K ∧ 0 < k ∧ Frequency W ν τ C c C' c' K k := by
  obtain ⟨d,A,a₀,hd,hA,ha,h₁⟩ := low hW ht hC hc
  obtain ⟨e,D,b₀,he,hD,hb,h₂⟩ := low hW hu hC' hc'
  refine ⟨2+(A+D)*Real.exp (min d e),min (min a₀ b₀) (min d e),by positivity,by positivity,?_⟩
  intro h r hh S O x a b y Q Q' hq hq' hw ψ hψ hp ξ ζ
  refine both_ranges hw.radius (cardinal hw) (by positivity) (by positivity) ?_ ?_
  · intro hf
    have hr := zero_le_one.trans hw.radius
    rw [← mul_one ‖_‖,← norm_correction ξ ζ,← norm_mul,sub_mul]
    refine (norm_sub_le_norm_sub_add_norm_sub _ (common W O x a b y ψ ξ ζ) _).trans ?_
    rw [norm_sub_rev (common W O x a b y ψ ξ ζ),add_mul A,mul_add (O.card:ℝ)]
    exact add_le_add
      ((h₁ hq hw hψ hp ξ ζ (le_min_iff.mp hf).1).trans
        (mul_le_mul_of_nonneg_left (relax hA.le (min_le_left ..) hr) (by positivity)))
      ((h₂ hq' hw hψ hp ξ ζ (le_min_iff.mp hf).2).trans
        (mul_le_mul_of_nonneg_left (relax hD.le (min_le_right ..) hr) (by positivity)))
  rw [two_mul]
  exact (norm_sub_le ..).trans (add_le_add (decay hW hq.strip hw hψ hp ξ ζ)
    (decay hW hq'.strip hw hψ hp ξ ζ))

end LPP.EdgeTests
