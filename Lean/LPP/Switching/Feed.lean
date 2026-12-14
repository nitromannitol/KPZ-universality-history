module

public import LPP.Switching.Measurable
import Mathlib.Tactic.Ring

/-! # Data at a fixed prospective switch -/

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

/-- Heights seen by the test and the retained input height after the skip. -/
abbrev Feed (S : Finset ℝ) := (↥S → ℝ) × ℝ

namespace Grid
variable (g : Grid S r a b)
    {O : Finset ℝ} {L U : ℝ → ℝ}

def endpoint (j : ℕ) (e : Bool) : ℝ :=
  if e then (g.t j:ℝ)+4*r else g.t j

/-- An input stretch can begin from any earlier retained height.  An output
stretch begins from the exterior height, exactly four radii back. -/
def Starts (i : ℕ) (e : Bool) (u : ℝ) : Prop :=
  if e then u = (g.t i:ℝ)-4*r else u ≤ (g.t i:ℝ)

theorem next_starts {j : ℕ} (hj : j+1 < g.N) (e : Bool) :
    g.Starts (j+1) (!e) (g.endpoint j e) := by
  cases e <;> simp [Starts,endpoint,g.full j hj]

def feed (hh : 0 < h) (i j : ℕ) (e : Bool) (u z : ℝ) (w : Sample S) : Feed S :=
  (fun t => if t ∈ g.sites i j then levels hh r u z w e t else 0,
    B w (g.endpoint j e) - B w u + z)

@[fun_prop] theorem measurable_feed (hh : 0 < h) (hr : 0 ≤ r) (i j : ℕ) (e : Bool)
    (u z : ℝ) : Measurable (g.feed hh i j e u z) := by
  apply Measurable.prodMk
  · apply Measurable.of_eval
    intro t
    by_cases ht : t ∈ g.sites i j
    · simp only [ite_eq_left ht]
      exact (measurable_pi_apply t).comp ((measurable_pi_apply e).comp
        ((measurable_levels hh hr u).comp (measurable_prodMk_left (x := z))))
    simp only [ite_eq_right ht]
    exact measurable_const
  exact ((measurable_B _).sub (measurable_B _)).add_const _

def readOutput (i j : ℕ) (z : ℝ) (d : Data (g.sites i j)) : Feed S :=
  (fun t => if ht : t ∈ g.sites i j then z + d.1.1 + d.2 ⟨t,ht⟩ else 0,
    z + d.1.1 + (if ht : g.t j ∈ g.sites i j then d.2 ⟨_,ht⟩ else 0) + d.1.2)

theorem measurable_readOutput (i j : ℕ) (z : ℝ) :
    Measurable (g.readOutput i j z) := by
  unfold readOutput
  apply Measurable.prodMk
  · apply Measurable.of_eval
    intro t
    by_cases ht : t ∈ g.sites i j <;> simp [ht]; fun_prop
  by_cases ht : g.t j ∈ g.sites i j <;> simp only [ht,dite_true,dite_false] <;> fun_prop

theorem feed_eq_output (hh : 0 < h) {i j : ℕ} (hij : i ≤ j) (hj : j ≤ g.N) (z : ℝ) :
    g.feed hh i j true (g.t i - 4*r) z =
      g.readOutput i j z ∘ EdgeTests.observe hh r (g.sites i j) ⟨_,g.before i (hij.trans hj)⟩
        (g.t i) (g.t j) ⟨_,g.after j hj⟩ false := by
  have ht := g.mem_sites.mpr ⟨g.mono hij hj,le_rfl⟩
  funext w
  apply Prod.ext
  · funext t
    by_cases h : t ∈ g.sites i j <;>
      simp only [feed,readOutput,Function.comp_apply,h,levels,EdgeTests.observe,output,
        ite_true,ite_false,dite_true,dite_false,Bool.false_eq_true]; ring
  simp only [feed,readOutput,Function.comp_apply,endpoint,EdgeTests.observe,ht,
    ite_true,ite_false,dite_true,Bool.false_eq_true]
  ring

theorem feed_compare (hcomp : Comparison W Q Q' hh r Δ) (hr : 1 ≤ r) (hΔ : 0 ≤ Δ)
    {i j : ℕ} (hij : i ≤ j) (hj : j ≤ g.N) {e : Bool} {u : ℝ} (hu : g.Starts i e u)
    (z : ℝ) {E : Set (Feed S)} (hE : MeasurableSet E) :
    |(joint W Q).real (g.feed hh i j e u z ⁻¹' E) -
     (joint W Q').real (g.feed hh i j e u z ⁻¹' E)| ≤ (S.card:ℝ) * Δ := by
  cases e with
  | true =>
    simp [Starts] at hu
    rw [hu,g.feed_eq_output hh hij hj z]
    refine (hcomp (g.window hr hij hj) ((g.measurable_readOutput i j z) hE)).trans
      (mul_le_mul_of_nonneg_right ?_ hΔ)
    exact_mod_cast (show (g.sites i j).card ≤ S.card by
      simpa only [Fintype.card_coe] using Finset.card_le_univ (g.sites i j))
  | false =>
    let Y : Curve → Feed S := fun w => g.feed hh i j false u z (w,0)
    have hm : Measurable Y := (g.measurable_feed hh (by linarith) i j false u z).comp
      measurable_prodMk_right
    have he : g.feed hh i j false u z ⁻¹' E = Prod.fst ⁻¹' (Y ⁻¹' E) := by
      ext p
      simp [Y,feed,levels,B]
    rw [he,measurePreserving_fst.measureReal_preimage (hm hE).nullMeasurableSet,
      measurePreserving_fst.measureReal_preimage (hm hE).nullMeasurableSet,sub_self,abs_zero]
    positivity

end Grid

end LPP.Switching
