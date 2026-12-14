module

public import LPP.Switching.Compare
public import LPP.Switching.Correct
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Polynomial total error for the switching procedure in Lemma 14.3 -/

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

variable {ν' : ProbabilityMeasure Landscape.Field} {ε' : ℝ}

/-- Each stretch costs at most one comparison per candidate switch.  The
error after the switch is weighted by the probability of selecting it. -/
theorem tail_compare (hW : IsBrownian W) (hQ : Coupled ν hh r ε Q)
    (hQ' : Coupled ν' hh r ε' Q') (hcomp : Comparison W Q Q' hh r Δ)
    (hr : 1 ≤ r) (hΔ : 0 ≤ Δ) (O : Finset ℝ) (L U : ℝ → ℝ)
    (n : ℕ) {i : ℕ} (hi : g.N-i ≤ n) {e : Bool} {u : ℝ}
    (hu : i < g.N → g.Starts i e u) (z : ℝ) :
    let E := g.tailTest hh O L U i e u z
    |(joint W Q).real E - (joint W Q').real E| ≤
      (n:ℝ) * (((g.N:ℝ)+1) * (S.card * Δ)) := by
  induction n generalizing i e u z with
  | zero =>
    simp [tailTest,Nat.sub_eq_zero_of_le (show g.N ≤ i by omega),run]
  | succ n ih =>
    by_cases hit : i < g.N
    swap
    · simp only [tailTest,Nat.sub_eq_zero_of_le (not_lt.mp hit),run,Set.ofPred_true,
        probReal_univ,sub_self,abs_zero]
      positivity
    dsimp only
    rw [Nat.cast_succ,add_mul,one_mul,add_comm]
    apply g.stretch_compare hW hQ hQ' hcomp hr hΔ O L U hit.le (hu hit) z (by positivity)
    intro j hj t
    apply ih _ (fun h => g.next_starts h e) t
    have h := (Finset.mem_Icc.mp hj).1
    omega

theorem accepted_compare (hW : IsBrownian W) (hQ : Coupled ν hh r ε Q)
    (hQ' : Coupled ν' hh r ε' Q') (hcomp : Comparison W Q Q' hh r Δ)
    (hr : 1 ≤ r) (hΔ : 0 ≤ Δ) (O : Finset ℝ) (L U : ℝ → ℝ) (z : ℝ) :
    |(joint W Q).real (g.accepted hh O L U z) -
      (joint W Q').real (g.accepted hh O L U z)| ≤
      ((g.N:ℝ)+1)^2 * S.card * Δ := by
  have hs (e : Bool) : g.Starts 0 e (a-4*r) := by
    cases e <;> simp [Starts,g.left]; linarith
  have he := g.tail_compare hW hQ hQ' hcomp hr hΔ O L U (g.N+1)
    (i := 0) (by omega) (fun _ => hs (decide (10*r ≤ z-L a))) z
  simpa only [tailTest,accepted,Nat.sub_zero,Nat.cast_succ,sq,mul_assoc] using he

end Grid

end LPP.Switching
