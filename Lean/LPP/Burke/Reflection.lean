module

public import LPP.Burke.Step
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Reflection of exponential increment laws and the integrated walk law -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile

theorem symmetric_rate : (1/2 : ℝ) ∈ Ioo (0:ℝ) 1 := by constructor <;> norm_num

theorem difference_neg :
    MeasurePreserving Neg.neg (difference (1/2)) (difference (1/2)) := by
  have := isProbabilityMeasure_expMeasure (by norm_num : 0 < (1/2:ℝ))
  let f (z : ℝ × ℝ) := z.1-z.2
  have he : Neg.neg ∘ f = f ∘ Prod.swap := funext fun _ => neg_sub _ _
  refine ⟨measurable_neg,?_⟩
  unfold difference
  rw [show 1-(1/2:ℝ) = 1/2 by norm_num,
    Measure.map_map measurable_neg (by fun_prop),he,
    ← Measure.map_map (by unfold f; fun_prop) measurable_swap,Measure.prod_swap]

abbrev symmetric : Measure Row := steps symmetric_rate

theorem steps_neg : MeasurePreserving Neg.neg symmetric symmetric := by
  have := difference_probability symmetric_rate
  have he := Measure.infinitePi_map_pi (fun _ : ℤ => difference (1/2))
    (f:=fun _ => Neg.neg) (fun _ => measurable_neg)
  simp_rw [difference_neg.map_eq] at he
  exact ⟨measurable_neg,he⟩

def integrated (hp : p ∈ Ioo (0:ℝ) 1) : Measure Row :=
  ((volume : Measure ℝ).prod (steps hp)).map (fun z => anchored z.1 z.2)

instance (hp : p ∈ Ioo (0:ℝ) 1) : SFinite (integrated hp) := by
  unfold integrated
  infer_instance

abbrev prior := integrated symmetric_rate

theorem prior_neg : MeasurePreserving Neg.neg prior prior := by
  let F : ℝ × Row → Row := fun z => anchored z.1 z.2
  have hp := (Measure.measurePreserving_neg (volume : Measure ℝ)).prod steps_neg
  have he : Neg.neg ∘ F = F ∘ Prod.map Neg.neg Neg.neg := by
    funext z
    apply eq_of_inc
    · simp [F]
    · change inc (-anchored z.1 z.2) = inc (anchored (-z.1) (-z.2))
      rw [inc_anchored]
      have hn (f : Row) : inc (-f) = -inc f := by ext i; simp [inc]; ring
      rw [hn,inc_anchored]
  refine ⟨measurable_neg,?_⟩
  unfold prior integrated
  rw [Measure.map_map measurable_neg measurable_anchored,he,
    ← Measure.map_map measurable_anchored hp.measurable,hp.map_eq]

def seed (z : (Row × Row) × ℝ) : Row × Row :=
  (anchored z.2 z.1.1,z.1.2)

theorem seed_preserving (hp : p ∈ Ioo (0:ℝ) 1) :
    MeasurePreserving seed (((steps hp).prod noise).prod volume)
      ((integrated hp).prod noise) := by
  have ha : MeasurePreserving (fun z : ℝ × Row => anchored z.1 z.2)
      ((volume : Measure ℝ).prod (steps hp)) (integrated hp) :=
    ⟨measurable_anchored,rfl⟩
  exact (ha.prod (MeasurePreserving.id noise)).comp
    (((measurePreserving_prodAssoc volume (steps hp) noise).symm MeasurableEquiv.prodAssoc).comp
      Measure.measurePreserving_swap)

end LPP.Burke
