module

public import LPP.EdgeTests.Comparison
public import LPP.EdgeTests.Frequency
public import LPP.EdgeTests.Law
public import LPP.EdgeTests.Cost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Uniform total variation estimate for finite observations, Lemma 14.2 -/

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

variable {τ : ProbabilityMeasure Landscape.Field} {C' c' : ℝ} {Q' : ProbabilityMeasure (Family S)}

/-- The localization radius r here corresponds to r/2 in Lemma 14.2.
The same cost applies to all times, positions and finite sets. -/
theorem lemma14_2 (hW : IsBrownian W) (ht : LimitProperties ν) (hu : LimitProperties τ)
    (hC : 0 < C) (hc : 0 < c) (hC' : 0 < C') (hc' : 0 < c') :
    ∃ A a₀ : ℝ, 0 < A ∧ 0 < a₀ ∧
      ∀ {h r : ℝ} {hh : 0 < h} {S : Finset ℝ} {Q Q' : ProbabilityMeasure (Family S)},
        LocalChange.Coupling W ν hh r 5 C c Q → LocalChange.Coupling W τ hh r 5 C' c' Q' →
        Comparison W Q Q' hh r (A * Real.exp (-a₀*r)) := by
  obtain ⟨K,k,hK,hk,hf⟩ := frequency hW ht hu hC hc hC' hc'
  refine ⟨16+256*K*(4/k)^2,min (9/64) (k/2),by positivity,by positivity,?_⟩
  intro h r hh S Q Q' hq hq' O x a b y hw G hG
  have hr := zero_lt_one.trans_le hw.radius
  let := probability W Q hh hw
  let := probability W Q' hh hw
  have he : FourierBox.Compares (law W Q hh r O x a b y) (law W Q' hh r O x a b y)
      (O.card * (K * Real.exp (-k*r))) := by
    intro ψ hψ hb ξ ζ
    rw [characteristic W Q hh hw hψ,characteristic W Q' hh hw hψ]
    exact hf hq hq' hw hψ hb ξ ζ
  have hb := (he.bound (by positivity) (show 0 < 4*r by positivity) hG).trans
    ((add_le_add (add_le_add (outside hW Q hh hw) (outside hW Q' hh hw)) le_rfl).trans
      (absorb_cost hK hk hr.le (cardinal hw)))
  have hm := measurable_observe hh hr.le O x a b y false
  simpa only [law,measureReal_def,Measure.map_apply hm hG] using hb

end LPP.EdgeTests
