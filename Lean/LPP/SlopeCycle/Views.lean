module

public import LPP.SlopeCycle.Blocks
public import LPP.SlopeCycle.Tensor
public import LPP.SlopeCycle.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Joint independence of strip and Brownian observations -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped Topology

namespace LPP.SlopeCycle
open Landscape Evolution TwoSided ParabolicBox HeightChange
open StripLaw (Family zones group continuous_group Coupled)
open LocalChange (joint truncated)

variable {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {ι : Type} {S : Finset ℝ} {Q : ProbabilityMeasure (Family S)} {h r ε : ℝ}
    {hh : 0 < h} {a b : ι → ℝ}

/-- The data available to a group consist of its local Brownian increments
and all its strip copies. -/
def view (a b : ℝ) (G : Set ↥S) (t : Curve × Family S) : Curve × (↥G → Landscape.Field) :=
  (block a b t.1,group G t.2)

@[fun_prop] theorem measurable_view (a b : ℝ) (G : Set ↥S) : Measurable (view a b G) :=
  (continuous_block a b).measurable.prodMap (continuous_group G).measurable

theorem independent_views (hW : IsBrownian W) (hQ : Coupled ν hh r ε Q)
    (hab : ∀ i, a i ≤ b i) (hsep : Pairwise fun i j => b i ≤ a j ∨ b j ≤ a i)
    (G : ι → Set ↥S)
    (hG : Pairwise fun i j => Disjoint (zones r (G i)) (zones r (G j))) :
    iIndepFun (fun i => view (a i) (b i) (G i)) (joint W Q) :=
  independent_product (independent_blocks hW hab hsep) (hQ.independent G hG)
    (fun _ => (continuous_block ..).measurable) (fun _ => (continuous_group _).measurable)

variable {u v : ℝ} {G : Set ↥S} {i : S}

/-- The observable on the data of a single group. -/
def fromView (hh : 0 < h) (r : ℝ) (f : Curve) (hi : i ∈ G)
    (t : Curve × (↥G → Landscape.Field)) :=
  truncated r (kh hh (t.2 ⟨i,hi⟩)) (input 0 t.1 + f) i

theorem measurable_fromView (hh : 0 < h) (hr : 0 ≤ r) (f : Curve) (hi : i ∈ G) :
    Measurable (fromView hh r f hi) :=
  (LocalChange.measurable_truncated hr i).comp
    ((((continuous_input 0).measurable.comp measurable_fst).add measurable_const).prodMk
      ((StripLaw.continuous_kh hh).measurable.comp
        ((measurable_pi_apply (⟨i,hi⟩ : ↥G)).comp measurable_snd)))

theorem localD_eq (hh : 0 < h) (hr : 0 ≤ r) (f : Curve) (hi : i ∈ G)
    (hu : u ≤ (i:ℝ)-r/2) (hv : (i:ℝ)+r/2 ≤ v) :
    localD hh r f i = fromView hh r f hi ∘ view u v G := by
  funext t
  unfold Function.comp localD fromView view group
  dsimp only
  refine LocalChange.truncated_congr (fun _ _ => rfl) ?_
  intro x hx
  obtain ⟨hl,hh'⟩ := abs_le.mp hx
  have hm : (i:ℝ) ∈ Icc u v := by constructor <;> linarith
  have hn : (i:ℝ)+x ∈ Icc u v := by constructor <;> linarith
  simp only [ContinuousMap.add_apply,input_apply,block_apply hm,block_apply hn]
  ring

theorem independent_localD (hW : IsBrownian W) (hQ : Coupled ν hh r ε Q)
    (hr : 0 ≤ r) (f : Curve) (I : ι → ↥S)
    (hd : Pairwise fun i j => (I i:ℝ)+r < (I j:ℝ)-r ∨ (I j:ℝ)+r < (I i:ℝ)-r) :
    iIndepFun (fun i => localD hh r f (I i)) (joint W Q) := by
  let G (i : ι) : Set ↥S := {I i}
  have hG : Pairwise fun i j => Disjoint (zones r (G i)) (zones r (G j)) := by
    intro i j hij
    apply Set.disjoint_left.mpr
    intro x hx hx'
    obtain ⟨u,hu,hu'⟩ := mem_iUnion₂.mp hx
    obtain ⟨v,hv,hv'⟩ := mem_iUnion₂.mp hx'
    change u = I i at hu
    change v = I j at hv
    subst u v
    rcases hd hij with h'|h'
    · exact h'.not_ge (le_trans hv'.1 hu'.2)
    exact h'.not_ge (le_trans hu'.1 hv'.2)
  have hv := independent_views (a := fun i => (I i:ℝ)-r) (b := fun i => (I i:ℝ)+r)
    hW hQ (fun _ => by linarith) (fun _ _ h => (hd h).imp le_of_lt le_of_lt) G hG
  have hm (i) : I i ∈ G i := rfl
  have he (i) := localD_eq (u := (I i:ℝ)-r) (v := (I i:ℝ)+r) hh hr f (hm i)
    (by linarith) (by linarith)
  simp_rw [he]
  exact hv.comp _ fun i => measurable_fromView hh hr f (hm i)

end LPP.SlopeCycle
