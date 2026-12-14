module

public import LPP.ScaledTests.Cost
public import LPP.ScaledTests.Law
public import LPP.Switching.Finite
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Negligible comparison error for separated barriers, Lemma 14.3 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.ScaledTests
open Landscape ParabolicBox Evolution HeightChange TwoSided BarrierLength

variable {W P Q : ProbabilityMeasure Curve} {ν τ M : ProbabilityMeasure Landscape.Field}
    {δ ε r c u v t : ℝ} {l g : Curve}

open Switching (bothTests finite_comparison)

/-- The exponent m bounds both the interval length and the number of sites.
The fixed polynomial bounds may be enlarged to one such exponent. -/
theorem lemma14_3 (hW : IsBrownian W) (ht : LimitProperties ν) (hu : LimitProperties τ)
    {m : ℝ} (hm : 0 ≤ m) (N : ℝ) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ {h : ℝ} (hh : 0 < h) {a b : ℝ}, a < b → b-a ≤ δ^(-m) →
      ∀ {O : Finset ℝ}, (O.card:ℝ) ≤ δ^(-m) → (∀ t ∈ O, t ∈ Icc a b) →
      ∀ {L U : ℝ → ℝ}, (∀ t ∈ Icc a b, 10*r0 δ ≤ U t-L t) →
      (∀ s ∈ Icc a b, ∀ t ∈ Icc a b, |s-t| ≤ 4*r0 δ →
        |L s-L t| ≤ r0 δ ∧ |U s-U t| ≤ r0 δ) → ∀ z : ℝ,
      |(WK W ν).real (bothTests hh (size δ) a O L U z) -
        (WK W τ).real (bothTests hh (size δ) a O L U z)| ≤ δ^N := by
  obtain ⟨K,k,hK,hk,hf⟩ := finite_comparison hW ht hu
  filter_upwards [negligible hK hk hm N,radius_top.eventually (eventually_ge_atTop 2)]
    with δ he hr
  intro h hh a b hab hb O hO hs L U hg ho z
  refine (hf hh (r:=size δ) (by unfold size; linarith) hab hs
    (L:=L) (U:=U) ?_ ?_ z).trans (he hab hb hO)
  · intro t ht
    unfold size
    linarith only [hg t ht]
  intro s hs t ht hd
  unfold size at hd ⊢
  obtain ⟨hl,hu⟩ := ho s hs t ht (by linarith only [hd])
  constructor <;> linarith only [hl,hu]

end LPP.ScaledTests
