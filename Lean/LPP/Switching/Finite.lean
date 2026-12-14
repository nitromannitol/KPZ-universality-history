module

public import LPP.Switching.Proposition
public import LPP.Switching.Cost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The finite-site comparison of the two barriers, pp. 162–164 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.Switching
open Landscape ParabolicBox Evolution HeightChange TwoSided EdgeTests
open StripLaw (Family)
open LocalChange (joint)

variable {h r ε a b Δ C c : ℝ} {hh : 0 < h} {S O : Finset ℝ}
    {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {Q Q' : ProbabilityMeasure (Family S)}

variable {τ : ProbabilityMeasure Landscape.Field}

/-- A quantitative version of (14.4). The price is polynomial in the
interval length and the number of tested sites, and exponential in −r.
The r used here is the localization radius. -/
theorem finite_comparison (hW : IsBrownian W) (ht : LimitProperties ν) (hu : LimitProperties τ) :
    ∃ K k : ℝ, 0 < K ∧ 0 < k ∧ ∀ {h : ℝ} (hh : 0 < h) {r : ℝ}, 1 ≤ r →
      ∀ {a b : ℝ}, a < b → ∀ {O : Finset ℝ}, (∀ t ∈ O, t ∈ Icc a b) →
      ∀ {L U : ℝ → ℝ}, (∀ t ∈ Icc a b, 20*r ≤ U t-L t) →
      (∀ s ∈ Icc a b, ∀ t ∈ Icc a b, |s-t| ≤ 8*r →
        |L s-L t| ≤ 2*r ∧ |U s-U t| ≤ 2*r) → ∀ z : ℝ,
      |(WK W ν).real (bothTests hh r a O L U z) - (WK W τ).real (bothTests hh r a O L U z)| ≤
        cost a b O * (K * Real.exp (-k*r)) := by
  obtain ⟨C,c,h₁⟩ := LocalChange.controls hW ht.t2 ht.t4 5
  obtain ⟨D,d,h₂⟩ := LocalChange.controls hW hu.t2 hu.t4 5
  obtain ⟨K,k,hK,hk,hc⟩ := lemma14_2 hW ht hu h₁.pos h₁.rate h₂.pos h₂.rate
  obtain ⟨A,α,hA,hα,ha⟩ := failure_bound hW ht.t2 h₁.pos h₁.rate
  obtain ⟨B,β,hB,hβ,hb⟩ := failure_bound hW hu.t2 h₂.pos h₂.rate
  refine ⟨A+K+B,min (min α k) β,by positivity,by positivity,?_⟩
  intro h hh r hr a b hab O hO L U hgap hosc z
  obtain ⟨S,g,hs,hn,hs'⟩ := grid_exists hab hr O
  obtain ⟨Q,hQ⟩ := h₁.couple hh hr S
  obtain ⟨Q',hQ'⟩ := h₂.couple hh hr S
  have ho : ∀ t ∈ O, t ∈ S ∧ t ∈ Icc a b := fun t h => ⟨hs h,hO t h⟩
  obtain ⟨hm,hj⟩ := cost_bounds g.N hn hs'
  exact combine (zero_le_one.trans hr) (by positivity) hm (by positivity) hj hA.le hB.le hK.le
    ((g.probability hr hQ ho hgap hosc z).trans (ha hr hQ))
    (g.accepted_compare hW hQ.strip hQ'.strip (hc hQ hQ') hr (by positivity) O L U z)
    ((g.probability hr hQ' ho hgap hosc z).trans (hb hr hQ'))

end LPP.Switching
