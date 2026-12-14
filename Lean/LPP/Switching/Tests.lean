module

public import LPP.Switching.Correct
public import LPP.Switching.Errors
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # From the switching decision to both barrier inequalities (14.4) -/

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

variable {L U : ℝ → ℝ}

/-- Tests with input height z at a−4r. Here the radius in (14.4) is 2r. -/
def bothTests (hh : 0 < h) (r a : ℝ) (O : Finset ℝ) (L U : ℝ → ℝ) (z : ℝ) :
    Set (Curve × Landscape.Field) :=
  {w | ∀ i ∈ O, L i ≤ input 0 w.1 i - input 0 w.1 (a-4*r) + z ∧
    A (kh hh w.2) (input 0 w.1) i - input 0 w.1 (a-4*r) + z ≤ U i}

theorem measurable_A (hh : 0 < h) (i : ℝ) :
    Measurable (fun w : Curve × Landscape.Field => A (kh hh w.2) (input 0 w.1) i) := by
  have ht : Measurable (fun w : Curve × Landscape.Field =>
      D (kh hh w.2) (input 0 w.1) i + input 0 w.1 i) :=
    ((LocalChange.measurable_D i).comp (((continuous_input 0).measurable.comp measurable_fst).prodMk
      ((StripLaw.continuous_kh hh).measurable.comp measurable_snd))).add
        ((continuous_eval_const i).measurable.comp ((continuous_input 0).measurable.comp measurable_fst))
  simpa only [D,sub_add_cancel] using ht

theorem measurable_bothTests (hh : 0 < h) (r a : ℝ) (O : Finset ℝ) (L U : ℝ → ℝ) (z : ℝ) :
    MeasurableSet (bothTests hh r a O L U z) := by
  have hm (u : ℝ) : Measurable (fun w : Curve × Landscape.Field => input 0 w.1 u) :=
    (continuous_eval_const u).measurable.comp ((continuous_input 0).measurable.comp measurable_fst)
  simp only [bothTests,ofPred_forall,ofPred_and]
  exact MeasurableSet.biInter O.countable_toSet fun i _ =>
    (measurableSet_le measurable_const (((hm i).sub (hm _)).add measurable_const)).inter
      (measurableSet_le (((measurable_A hh i).sub (hm _)).add measurable_const) measurable_const)

theorem Grid.agree_off (g : Grid S r a b) (hh : 0 < h) (hr : 1 ≤ r)
    (hO : ∀ t ∈ O, t ∈ S ∧ t ∈ Icc a b) (hgap : ∀ t ∈ Icc a b, 20*r ≤ U t - L t)
    (hosc : ∀ s ∈ Icc a b, ∀ t ∈ Icc a b, |s-t| ≤ 8*r →
      |L s-L t| ≤ 2*r ∧ |U s-U t| ≤ 2*r) (z : ℝ) (w : Sample S) (hw : w ∉ failure hh r S) :
    w ∈ g.accepted hh O L U z ↔ w ∈ LocalChange.select none ⁻¹' bothTests hh r a O L U z := by
  have hs (i : S) : |d hh r i w| ≤ r/5 :=
    le_of_not_gt fun he => hw (Or.inl (Or.inr (mem_iUnion.mpr ⟨i,he⟩)))
  have hi (i j : S) (ht : |(i:ℝ)-j| ≤ 8*r) : |B w i - B w j| ≤ r/5 :=
    le_of_not_gt fun he => hw (Or.inr (mem_iUnion.mpr ⟨i,j,ht,he⟩))
  have hd (i : S) : B w i - B w (a-4*r) + z + d hh r i w =
      A (kh hh (w.2 none)) (input 0 w.1) i - input 0 w.1 (a-4*r) + z := by
    have he := exact_of_mem (w:=w) (hh:=hh) (r:=r) (T:=Finset.univ)
      (fun hm => hw (Or.inl (Or.inl hm))) (Finset.mem_univ i)
    unfold output actual B at he
    unfold B
    linarith only [he]
  rw [g.accepted_iff hh hr hO hgap hosc z w hs hi]
  simp only [hd]
  simp only [mem_preimage,bothTests,mem_ofPred_eq,LocalChange.select,B]
  constructor
  · intro hp t ht
    exact hp ⟨t,(hO t ht).1⟩ ht
  exact fun hp t ht => hp t ht

theorem real_difference {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsFiniteMeasure P]
    {F G E : Set Ω} (he : ∀ w ∉ E, w ∈ F ↔ w ∈ G) : |P.real F - P.real G| ≤ P.real E := by
  have hf : F ⊆ G ∪ E := fun w hw => or_iff_not_imp_right.mpr fun h => (he w h).mp hw
  have hg : G ⊆ F ∪ E := fun w hw => or_iff_not_imp_right.mpr fun h => (he w h).mpr hw
  have h₁ := (measureReal_mono (μ:=P) hf).trans (measureReal_union_le ..)
  have h₂ := (measureReal_mono (μ:=P) hg).trans (measureReal_union_le ..)
  rw [abs_le]
  constructor <;> linarith

theorem Grid.probability (g : Grid S r a b) (hr : 1 ≤ r)
    (hq : LocalChange.Coupling W ν hh r 5 C c Q)
    (hO : ∀ t ∈ O, t ∈ S ∧ t ∈ Icc a b) (hgap : ∀ t ∈ Icc a b, 20*r ≤ U t - L t)
    (hosc : ∀ s ∈ Icc a b, ∀ t ∈ Icc a b, |s-t| ≤ 8*r →
      |L s-L t| ≤ 2*r ∧ |U s-U t| ≤ 2*r) (z : ℝ) :
    |(joint W Q).real (g.accepted hh O L U z) - (WK W ν).real (bothTests hh r a O L U z)| ≤
      (joint W Q).real (failure hh r S) := by
  have he := real_difference (joint W Q) (g.agree_off hh hr hO hgap hosc z)
  have hp := hq.project none
  rw [measureReal_def,measureReal_def,← Measure.map_apply hp.measurable
    (measurable_bothTests hh r a O L U z),hp.map_eq] at he
  exact he

end LPP.Switching
