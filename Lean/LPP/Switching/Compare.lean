module

public import LPP.Switching.Partition
import Mathlib.Tactic.Linarith

/-! # Error of a single marked stretch, with no division by its probability -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped Classical ENNReal

namespace LPP.Switching
open Landscape ParabolicBox Evolution HeightChange TwoSided EdgeTests
open StripLaw (Family Coupled zones)
open LocalChange (joint)

variable {h r ε a b Δ : ℝ} {hh : 0 < h} {S : Finset ℝ}
    {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {Q Q' : ProbabilityMeasure (Family S)}

namespace Grid
variable (g : Grid S r a b)
    {O : Finset ℝ} {L U : ℝ → ℝ}

theorem trial_compare (hcomp : Comparison W Q Q' hh r Δ) (hr : 1 ≤ r) (hΔ : 0 ≤ Δ)
    (O : Finset ℝ) (L U : ℝ → ℝ) {i j : ℕ} (hij : i ≤ j) (hj : j ≤ g.N)
    {e : Bool} {u : ℝ} (hu : g.Starts i e u) (z : ℝ) {D : ℝ}
    (htail : ∀ t : ℝ,
      let A := g.tailTest hh O L U (j+1) (!e) (g.endpoint j e) t
      |(joint W Q).real A - (joint W Q').real A| ≤ D) :
    let E := g.trial hh O L U i j e u z
    |((joint W Q).prod (joint W Q)).real E - ((joint W Q').prod (joint W Q')).real E| ≤
      S.card * Δ + (joint W Q').real (g.select hh O L U i j e u z) * D := by
  have h₀ : 0 ≤ r := zero_le_one.trans hr
  refine switch_product (g.measurable_trial hh h₀ O L U i j e u z)
    (g.measurable_select hh h₀ O L U i j e u z) ?_ ?_
  · intro v
    exact g.feed_compare hcomp hr hΔ hij hj hu z
      (measurable_prodMk_right (y := v) (g.measurable_finish hh h₀ O L U i j e))
  intro w
  have he (v : Sample S) :
      (w,v) ∈ g.trial hh O L U i j e u z ↔ w ∈ g.select hh O L U i j e u z ∧
        v ∈ g.tailTest hh O L U (j+1) (!e) (g.endpoint j e) (g.feed hh i j e u z w).2 := Iff.rfl
  by_cases hw : w ∈ g.select hh O L U i j e u z
  · simp only [he,hw,true_and,Set.indicator_of_mem hw]
    exact htail _
  simp [he,hw]

theorem stretch_compare (hW : IsBrownian W) (hQ : Coupled ν hh r ε Q)
    {ν' : ProbabilityMeasure Landscape.Field} {ε' : ℝ} (hQ' : Coupled ν' hh r ε' Q')
    (hcomp : Comparison W Q Q' hh r Δ) (hr : 1 ≤ r) (hΔ : 0 ≤ Δ)
    (O : Finset ℝ) (L U : ℝ → ℝ) {i : ℕ} (hi : i ≤ g.N)
    {e : Bool} {u : ℝ} (hu : g.Starts i e u) (z : ℝ) {D : ℝ} (hD : 0 ≤ D)
    (htail : ∀ j ∈ Finset.Icc i g.N, ∀ t : ℝ,
      let A := g.tailTest hh O L U (j+1) (!e) (g.endpoint j e) t
      |(joint W Q).real A - (joint W Q').real A| ≤ D) :
    let E := g.tailTest hh O L U i e u z
    |(joint W Q).real E - (joint W Q').real E| ≤
      ((g.N:ℝ)+1) * (S.card * Δ) + D := by
  dsimp only
  rw [g.trial_sum hW hQ hr O L U hi hu z, g.trial_sum hW hQ' hr O L U hi hu z,
    ← Finset.sum_sub_distrib]
  refine (Finset.abs_sum_le_sum_abs ..).trans ((Finset.sum_le_sum fun j hj =>
    g.trial_compare hcomp hr hΔ O L U (Finset.mem_Icc.mp hj).1 (Finset.mem_Icc.mp hj).2
      hu z (htail j hj)).trans ?_)
  rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, ← Finset.sum_mul]
  apply add_le_add
  · refine mul_le_mul_of_nonneg_right ?_ (by positivity)
    exact_mod_cast (show (Finset.Icc i g.N).card ≤ g.N+1 by rw [Nat.card_Icc]; omega)
  simpa only [one_mul] using mul_le_mul_of_nonneg_right
    (g.select_sum_le W Q' hh (zero_le_one.trans hr) O L U i e u z) hD

end Grid

end LPP.Switching
