module

public import LPP.Burke.Walk
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Exponential Burke rule on an entire row -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile

/-- Successive layers occupy staggered grids.  Taking e = 0 gives the left update;
e = 1 gives its rightward counterpart. -/
def advance (e : ℤ) (f w : Row) : Row := fun i => update w f (i+e) - 2

def reindex (e : ℤ) (w : Row) : Row := fun i => w (i+e)

def transfer (e : ℤ) : Row × Row → Row × Row :=
  rowPair split ∘ Prod.map (reindex e) (reindex (e-1)) ∘ rowPair join

theorem reindex_preserving (e : ℤ) (μ : Measure ℝ) [IsProbabilityMeasure μ] :
    MeasurePreserving (reindex e) (rowLaw μ) (rowLaw μ) := by
  refine ⟨by unfold reindex; fun_prop,?_⟩
  exact Measure.map_infinitePi_infinitePi_of_inj (P:=fun _ : ℤ => μ)
    (show Function.Injective (fun i : ℤ => i+e) from fun _ _ => add_right_cancel)

def noise : Measure Row :=
  have := isProbabilityMeasure_expMeasure zero_lt_one
  rowLaw (expMeasure 1)

def steps (hp : p ∈ Ioo (0:ℝ) 1) : Measure Row :=
  have := difference_probability hp
  rowLaw (difference p)

instance : IsProbabilityMeasure noise := by unfold noise; infer_instance
instance (hp : p ∈ Ioo (0:ℝ) 1) : IsProbabilityMeasure (steps hp) := by
  unfold steps; infer_instance

theorem transfer_preserving (hp : p ∈ Ioo (0:ℝ) 1) (e : ℤ) :
    MeasurePreserving (transfer e) ((steps hp).prod noise) ((steps hp).prod noise) := by
  have := isProbabilityMeasure_expMeasure hp.1
  have := isProbabilityMeasure_expMeasure (sub_pos.mpr hp.2)
  have := isProbabilityMeasure_expMeasure zero_lt_one
  have := difference_probability hp
  exact (rowPair_preserving (split_preserving hp)).comp
    (((reindex_preserving e (expMeasure p)).prod
      (reindex_preserving (e-1) (expMeasure (1-p)))).comp
        (rowPair_preserving (join_preserving hp)))

@[fun_prop] theorem measurable_advance (e : ℤ) :
    Measurable (fun z : Row × Row => advance e z.1 z.2) := by
  unfold advance update
  fun_prop

theorem joined (f w : Row) (i : ℤ) :
    join (inc f i,w i) =
      (update w f i - f (i-1),update w f i - f i) := by
  ext <;> simp only [join,inc,update] <;>
    rcases le_total (f (i-1)) (f i) with h|h
  all_goals
    first
    | rw [max_eq_right h,max_eq_left (sub_nonneg.mpr h)]
    | rw [max_eq_left h,max_eq_right (sub_nonpos.mpr h)]
    | rw [max_eq_right h,max_eq_right (neg_nonpos.mpr (sub_nonneg.mpr h))]
    | rw [max_eq_left h,max_eq_left (neg_nonneg.mpr (sub_nonpos.mpr h))]
    ring

theorem transfer_at (e : ℤ) (f w : Row) (i : ℤ) :
    zip (transfer e (inc f,w)) i =
      (inc (advance e f w) i,
        min (advance e f w i) (advance e f w (i-1)) + 2 - f (i+e-1)) := by
  change split ((join (inc f (i+e),w (i+e))).1,
    (join (inc f (i+(e-1)),w (i+(e-1)))).2) = _
  rw [joined,joined,show i+(e-1) = i+e-1 by omega]
  simp only [split,inc,advance,show i-1+e = i+e-1 by omega,min_sub_sub_right]
  ext <;> ring

theorem transfer_inc (e : ℤ) (f w : Row) :
    (transfer e (inc f,w)).1 = inc (advance e f w) :=
  funext fun i => congrArg Prod.fst (transfer_at e f w i)

theorem reverse (e : ℤ) (f w : Row) :
    advance (1-e) (-(advance e f w)) (transfer e (inc f,w)).2 = -f := by
  ext i
  have hw : (transfer e (inc f,w)).2 (i+(1-e)) =
      min (advance e f w (i+(1-e))) (advance e f w (i+(1-e)-1)) + 2 -
        f (i+(1-e)+e-1) := congrArg Prod.snd (transfer_at e f w _)
  simp only [advance,update,Pi.neg_apply] at hw ⊢
  have hmm (x y : ℝ) : max (-y) (-x) = -(min x y) := by
    rcases le_total x y with h|h
    · rw [min_eq_left h,max_eq_right (neg_le_neg h)]
    · rw [min_eq_right h,max_eq_left (neg_le_neg h)]
  rw [hw,show i+(1-e)+e-1 = i by omega,hmm]
  ring

end LPP.Burke
