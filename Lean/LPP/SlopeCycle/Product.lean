module

public import LPP.SlopeCycle.Views
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.BigOperators.Fin

/-! # Product formula for three separated local changes, p. 161 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped Topology

namespace LPP.SlopeCycle
open Landscape Evolution TwoSided ParabolicBox HeightChange
open StripLaw (Family Coupled)
open LocalChange (joint)

variable {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {S : Finset ℝ} {Q : ProbabilityMeasure (Family S)} {h r ε : ℝ}

theorem clipped_product (hW : IsBrownian W) (hh : 0 < h) (hr : 0 < r)
    (hx : 0 ∈ S) (hy : 4*r ∈ S) (hz : 8*r ∈ S)
    (hQ : Coupled ν hh r ε Q) (f : Curve) (p q s : ℝ) :
    (∫ t, clipped hh r f p q s ⟨0,hx⟩ ⟨4*r,hy⟩ ⟨8*r,hz⟩ t ∂joint W Q) =
      (∫ t, Real.exp ((p-q)/2 * localD hh r f ⟨0,hx⟩ t) ∂joint W Q) *
      (∫ t, Real.exp ((q-s)/2 * localD hh r f ⟨4*r,hy⟩ t) ∂joint W Q) *
      (∫ t, Real.exp ((s-p)/2 * localD hh r f ⟨8*r,hz⟩ t) ∂joint W Q) := by
  let I : Fin 3 → ↥S := ![⟨0,hx⟩,⟨4*r,hy⟩,⟨8*r,hz⟩]
  let c : Fin 3 → ℝ := ![(p-q)/2,(q-s)/2,(s-p)/2]
  have hd : Pairwise fun i j => (I i:ℝ)+r < (I j:ℝ)-r ∨ (I j:ℝ)+r < (I i:ℝ)-r := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> first
      | exact (hij rfl).elim
      | simp [I]; first | left; linarith | right; linarith
  have hi := independent_localD hW hQ hr.le f I hd
  have hm (i) : Measurable (fun x : ℝ => Real.exp (c i*x)) := by fun_prop
  have he := hi.integral_fun_prod_comp (f := fun i x => Real.exp (c i*x))
    (fun i => (measurable_localD hh hr.le f (I i)).aemeasurable)
    (fun i => (hm i).aestronglyMeasurable)
  simp only [Fin.prod_univ_three] at he
  simp only [clipped,exponential,contrast,Real.exp_add]
  exact he

end LPP.SlopeCycle
