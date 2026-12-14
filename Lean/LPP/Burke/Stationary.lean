module

public import LPP.Burke.Profiles
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Stationarity of increments under the exponential LPP dynamics -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile

def incRun : ℤ → ℕ → Row → Stack → Row
  | _,0,x,_ => x
  | e,n+1,x,w => incRun (1-e) n (transfer e (x,w 0)).1 (skip w)

theorem inc_run (e : ℤ) (n : ℕ) (f : Row) (w : Stack) :
    inc (run e n f w) = incRun e n (inc f) w := by
  induction n generalizing e f w with
  | zero => rfl
  | succ n ih => rw [run,incRun,ih,transfer_inc]

theorem incRun_preserving (hp : p ∈ Ioo (0:ℝ) 1) (e : ℤ) (n : ℕ) :
    MeasurePreserving (Function.uncurry (incRun e n)) ((steps hp).prod stack) (steps hp) := by
  induction n generalizing e with
  | zero => exact measurePreserving_fst
  | succ n ih =>
    have h₁ := (MeasurePreserving.id (steps hp)).prod head_tail
    have h₂ := (measurePreserving_prodAssoc (steps hp) noise stack).symm MeasurableEquiv.prodAssoc
    have h₃ := (measurePreserving_fst.comp (transfer_preserving hp e)).prod
      (MeasurePreserving.id stack)
    exact (ih (1-e)).comp (h₃.comp (h₂.comp h₁))

theorem output_increments (hp : p ∈ Ioo (0:ℝ) 1) (m : ℕ) :
    MeasurePreserving (fun z : Seeds × (Site → ℝ) =>
      inc (centered m (input p z.1) (layers z.2))) (sample : Measure (Seeds × (Site → ℝ))) (steps hp) := by
  have h₁ := (unitSteps_preserving hp).prod ((tape_preserving 0).comp layers_preserving)
  have h₂ := (incRun_preserving hp 0 (2*m)).comp h₁
  have he : (fun z : Seeds × (Site → ℝ) => inc (centered m (input p z.1) (layers z.2))) =
      Function.uncurry (incRun 0 (2*m)) ∘ Prod.map (unitSteps p) (tape 0 ∘ layers) := by
    funext z
    rw [← run_even 0,inc_run,input,inc_walk]
    rfl
  rw [he]
  exact h₂

theorem pin_increments (f : Row) : pin f = walk (inc f) := by
  ext i
  have he := congrFun (reconstruct f) i
  simp only [anchored] at he
  unfold pin
  linarith

theorem pinned_output (hp : p ∈ Ioo (0:ℝ) 1) (m : ℕ) :
    (sample : Measure (Seeds × (Site → ℝ))).map (fun z =>
      pin (centered m (input p z.1) (layers z.2))) =
      (noise.prod noise).map (input p) := by
  have he := (output_increments hp m).map_eq
  have hi := (unitSteps_preserving hp).map_eq
  unfold input at he ⊢
  simp_rw [pin_increments]
  exact (Measure.map_map measurable_walk (output_increments hp m).measurable).symm.trans
    ((congrArg (Measure.map walk) (he.trans hi.symm)).trans
      (Measure.map_map measurable_walk (measurable_unitSteps p)))

end LPP.Burke
