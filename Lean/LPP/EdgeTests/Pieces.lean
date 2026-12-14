module

public import LPP.EdgeTests.Basic
public import LPP.SlopeCycle.Views
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Fin

/-! # Restricting a sample to an interval and a set of coupling coordinates -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.EdgeTests
open Landscape ParabolicBox Evolution HeightChange TwoSided
open StripLaw (Family Coupled zones)
open LocalChange (joint truncated)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r ε u v : ℝ} {hh : 0 < h} {S : Finset ℝ} {O : Finset ↥S} {x a b y : S}
    {Q : ProbabilityMeasure (Family S)}

open SlopeCycle (view block block_apply)

def outsideZero (G : Set ↥S) (M : ↥G → Landscape.Field) : Family S
  | none => 0
  | some i => if hi : i ∈ G then M ⟨i,hi⟩ else 0

private theorem measurable_outsideZero (G : Set ↥S) : Measurable (outsideZero G) := by
  apply Measurable.of_eval
  rintro (_|i)
  · exact measurable_const
  by_cases hi : i ∈ G
  · simp only [outsideZero,dite_eq_left hi]
    exact measurable_pi_apply _
  simp only [outsideZero,dite_eq_right hi]
  exact measurable_const

def piece (u v : ℝ) (G : Set ↥S) : Sample S → Sample S :=
  Prod.map id (outsideZero G) ∘ view u v G

@[fun_prop] theorem measurable_piece (u v : ℝ) (G : Set ↥S) :
    Measurable (piece u v G) :=
  (measurable_id.prodMap (measurable_outsideZero G)).comp (SlopeCycle.measurable_view ..)

theorem piece_B (G : Set ↥S) {i j : ℝ} (hi : i ∈ Icc u v) (hj : j ∈ Icc u v)
    (w : Sample S) :
    B (piece u v G w) i - B (piece u v G w) j = B w i - B w j := by
  change input 0 (block u v w.1) i - input 0 (block u v w.1) j = _
  simp only [input_apply,block_apply hi,block_apply hj,B]
  ring

theorem piece_d {i : S} {G : Set ↥S} (hh : 0 < h) (hr : 0 ≤ r)
    (hi : i ∈ G) (hu : u ≤ (i:ℝ)-r/2) (hv : (i:ℝ)+r/2 ≤ v) (w : Sample S) :
    d hh r i (piece u v G w) = d hh r i w := by
  have he : (piece u v G w).2 (some i) = w.2 (some i) := by
    change outsideZero G _ (some i) = _
    rw [outsideZero,dite_eq_left hi]
    rfl
  rw [d,d,he]
  refine LocalChange.truncated_congr (fun _ _ => rfl) ?_
  intro t ht
  obtain ⟨hl,hr'⟩ := abs_le.mp ht
  exact piece_B G (show (i:ℝ)+t ∈ Icc u v by constructor <;> linarith)
    (show (i:ℝ) ∈ Icc u v by constructor <;> linarith) w

theorem independent_pieces {ι : Type} {l t : ι → ℝ} (hW : IsBrownian W)
    (hQ : Coupled ν hh r ε Q) (hab : ∀ i, l i ≤ t i)
    (hsep : Pairwise fun i j => t i ≤ l j ∨ t j ≤ l i) (G : ι → Set ↥S)
    (hG : Pairwise fun i j => Disjoint (zones r (G i)) (zones r (G j))) :
    iIndepFun (fun i => piece (l i) (t i) (G i)) (joint W Q) :=
  (SlopeCycle.independent_views hW hQ hab hsep G hG).comp
    (fun i => Prod.map id (outsideZero (G i)))
    (fun _ => measurable_id.prodMap (measurable_outsideZero _))

end LPP.EdgeTests
