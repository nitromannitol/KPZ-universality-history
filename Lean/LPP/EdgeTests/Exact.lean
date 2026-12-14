module

public import LPP.EdgeTests.Measurable
public import LPP.LocalChange.Controls
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Finite simultaneous replacement by the full evolution, pp. 161–162 -/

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

variable {C c : ℝ}

def actual (hh : 0 < h) (i : S) (w : Sample S) :=
  A (kh hh (w.2 none)) (input 0 w.1) i

def bad (hh : 0 < h) (r : ℝ) (T : Finset ↥S) : Set (Sample S) :=
  ⋃ i ∈ T, {w | output hh r i w ≠ actual hh i w}

theorem exact_of_mem {T : Finset ↥S} {w : Sample S}
    (hw : w ∉ bad hh r T) {i : S} (hi : i ∈ T) : output hh r i w = actual hh i w :=
  by_contra fun hn => hw (mem_iUnion₂_of_mem hi hn)

theorem bad_bound (hq : LocalChange.Coupling W ν hh r 5 C c Q) (T : Finset ↥S) :
    (joint W Q).real (bad hh r T) ≤ T.card * (C * Real.exp (-c*r)) := by
  have h0 : HeightChange.Lipschitz 5 0 := by
    intro u v
    simp only [ContinuousMap.zero_apply,sub_zero,abs_zero]
    positivity
  refine (measureReal_biUnion_finset_le _ _).trans ((Finset.sum_le_sum
    (g:=fun _ => C * Real.exp (-c*r)) ?_).trans_eq (by simp))
  intro i _
  refine (measureReal_mono ?_).trans (hq.error h0 i)
  intro w hw he
  simp only [add_zero,D] at he
  apply hw
  unfold actual output d B
  rw [he,add_sub_cancel]

def differences (O : Finset ↥S) (x a b y : S) (f : ℝ → ℝ) : Data O :=
  ((f a - f x,f y - f b),fun i => f i.val - f a)

def exactData (hh : 0 < h) (O : Finset ↥S) (x a b y : S) (w : Sample S) : Data O :=
  ((actual hh a w - actual hh x w,actual hh y w - actual hh b w),
    fun i => actual hh i.val w - actual hh a w)

theorem measurable_actual (hh : 0 < h) (i : S) : Measurable (actual hh i) := by
  have hm : Measurable (fun w : Sample S =>
      D (kh hh (w.2 none)) (input 0 w.1) i) :=
    (LocalChange.measurable_D i).comp
      (((continuous_input 0).measurable.comp measurable_fst).prodMk
        ((StripLaw.continuous_kh hh).measurable.comp
          ((measurable_pi_apply none).comp measurable_snd)))
  have ha : Measurable (fun w : Sample S =>
      D (kh hh (w.2 none)) (input 0 w.1) i + input 0 w.1 i) := hm.add (measurable_B i)
  simp only [D,sub_add_cancel] at ha
  exact ha

theorem measurable_exactData (hh : 0 < h) (O : Finset ↥S) (x a b y : S) :
    Measurable (exactData hh O x a b y) :=
  ((measurable_actual hh a |>.sub (measurable_actual hh x)).prodMk
    ((measurable_actual hh y).sub (measurable_actual hh b))).prodMk
      (Measurable.of_eval fun i : ↥O => (measurable_actual hh i.val).sub (measurable_actual hh a))

theorem observe_eq (hw : Window r O x a b y) {w : Sample S}
    (hg : w ∉ bad hh r (insert x (insert y O))) :
    observe hh r O x a b y true w = exactData hh O x a b y w := by
  have he (i : S) (hi : i ∈ O) := exact_of_mem hg
    (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hi))
  simp only [observe,exactData,ite_true,he _ hw.start,he _ hw.finish,
    exact_of_mem hg (Finset.mem_insert_self ..),
    exact_of_mem hg (Finset.mem_insert_of_mem (Finset.mem_insert_self y O))]
  exact congrArg (fun g => ((actual hh a w - actual hh x w,actual hh y w - actual hh b w),g))
    (funext fun i => congrArg (· - actual hh a w) (he _ i.property))

end LPP.EdgeTests
