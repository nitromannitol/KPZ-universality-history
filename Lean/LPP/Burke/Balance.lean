module

public import LPP.Burke.Reflection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # One-step stationarity and integrated detailed balance -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile

def output (e : ℤ) (z : Row × Row) : Row × Row :=
  (advance e z.1 z.2,(transfer e (inc z.1,z.2)).2)

def drift (e : ℤ) (z : Row × Row) : ℝ := advance e (walk z.1) z.2 0

theorem output_seed (e : ℤ) (z : (Row × Row) × ℝ) :
    output e (seed z) = seed (transfer e z.1,z.2 + drift e z.1) := by
  have he : transfer e (inc (anchored z.2 z.1.1),z.1.2) = transfer e z.1 := by
    rw [inc_anchored]
  apply Prod.ext
  · apply eq_of_inc
    · change advance e (anchored z.2 z.1.1) z.1.2 0 =
        anchored (z.2 + drift e z.1) (transfer e z.1).1 0
      rw [anchored_zero]
      simp only [advance,anchored,update,drift,max_add_add_left]
      ring
    · change inc (advance e (anchored z.2 z.1.1) z.1.2) =
        inc (anchored (z.2+drift e z.1) (transfer e z.1).1)
      rw [inc_anchored,← transfer_inc,he]
  · have he' := congrArg Prod.snd he
    exact he'

@[fun_prop] theorem measurable_output (e : ℤ) : Measurable (output e) := by
  have ht := (transfer_preserving symmetric_rate e).measurable
  exact (measurable_advance e).prodMk
    ((ht.comp ((measurable_inc.comp measurable_fst).prodMk measurable_snd)).snd)

/-- The second output row is iid rate-one noise, independent of the entire
centered output after the initial additive constant is integrated out. -/
theorem output_preserving (hp : p ∈ Ioo (0:ℝ) 1) (e : ℤ) :
    MeasurePreserving (output e) ((integrated hp).prod noise) ((integrated hp).prod noise) := by
  have hm : Measurable (drift e) :=
    (measurable_pi_apply 0).comp ((measurable_advance e).comp
      ((measurable_walk.comp measurable_fst).prodMk measurable_snd))
  have hp' := (transfer_preserving hp e).skew_product
    (μc:=volume) (μd:=volume) (g:=fun z a => a+drift e z)
    (measurable_snd.add (hm.comp measurable_fst))
    (ae_of_all _ fun z => (measurePreserving_add_right volume (drift e z)).map_eq)
  refine ⟨measurable_output e,?_⟩
  conv_lhs => rw [← (seed_preserving hp).map_eq,
    Measure.map_map (measurable_output e) (seed_preserving hp).measurable]
  have he : output e ∘ seed =
      seed ∘ (fun z => (transfer e z.1,z.2 + drift e z.1)) :=
    funext (output_seed e)
  rw [he]
  exact ((seed_preserving hp).comp hp').map_eq

def reflect (e : ℤ) : Row × Row → Row × Row := Prod.map Neg.neg id ∘ output e

theorem reflect_preserving (e : ℤ) :
    MeasurePreserving (reflect e) (prior.prod noise) (prior.prod noise) :=
  (prior_neg.prod (MeasurePreserving.id noise)).comp (output_preserving symmetric_rate e)

theorem one_step (e : ℤ) {F : Row → Row → ℝ≥0∞}
    (hF : Measurable (Function.uncurry F)) :
    (∫⁻ f, ∫⁻ w, F f (advance e f w) ∂noise ∂prior) =
      ∫⁻ f, ∫⁻ w, F (-(advance (1-e) f w)) (-f) ∂noise ∂prior := by
  let G (z : Row × Row) := F (-(advance (1-e) z.1 z.2)) (-z.1)
  have hG : Measurable G :=
    hF.comp ((measurable_advance (1-e)).neg.prodMk measurable_fst.neg)
  have he (z : Row × Row) : G (reflect e z) = F z.1 (advance e z.1 z.2) := by
    change F (-(advance (1-e) (-(advance e z.1 z.2)) (transfer e (inc z.1,z.2)).2))
      (- -(advance e z.1 z.2)) = _
    rw [reverse,neg_neg,neg_neg]
  have hp := (reflect_preserving e).lintegral_comp hG
  change (∫⁻ z, (G ∘ reflect e) z ∂prior.prod noise) = _ at hp
  rw [lintegral_prod _ (hG.comp (reflect_preserving e).measurable).aemeasurable,
    lintegral_prod _ hG.aemeasurable] at hp
  simp_rw [Function.comp_apply,he] at hp
  exact hp

end LPP.Burke
