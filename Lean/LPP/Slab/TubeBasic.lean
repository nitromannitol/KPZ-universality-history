module

public import LPP.Tube.Deviation
public import LPP.Paths.Influence

/-! # The two decreasing tube events in Lemma 6.4, p. 75 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Tube

/-- All paths crossing the H rows from columns 0 through N and leaving
the tube at a counted vertex have score at most Z. -/
def exitLow (p q ρ : ℝ) (H : ℤ) (N : ℕ) (R Z : ℝ) : Set (Site → ℝ) :=
  {ω | ∀ i : ℕ, i ≤ N → ∀ y : ℤ, ∀ a : Path ((i:ℤ),0) (y,H-1),
    (∃ v, a.Visits v ∧ R < |position ρ v|) → a.rowScore ω p q ≤ Z}

/-- The final portion of the slab. The start in the section at height k
may be chosen after seeing the whole field. -/
def restLow (p q ρ : ℝ) (H k : ℤ) (R Z : ℝ) : Set (Site → ℝ) :=
  {ω | ∀ i : ℤ, |position ρ (i,k)| ≤ R → ∀ y : ℤ,
    ∀ a : Path (i,k) (y,H-1), a.rowScore ω p q ≤ Z}

theorem measurable_rowScore (p q : ℝ) {x y : Site} (a : Path x y) :
    Measurable (fun ω => a.rowScore ω p q) :=
  ((a.measurable_departure.add (measurable_pi_apply _)).sub measurable_const).sub
    measurable_const

theorem monotone_rowScore (p q : ℝ) {x y : Site} (a : Path x y) :
    Monotone (fun ω => a.rowScore ω p q) :=
  fun _ _ h => sub_le_sub (sub_le_sub (add_le_add (a.monotone_departure h) (h y)) le_rfl) le_rfl

theorem measurableSet_exitLow (p q ρ : ℝ) (H : ℤ) (N : ℕ) (R Z : ℝ) :
    MeasurableSet (exitLow p q ρ H N R Z) := by
  simp only [exitLow,ofPred_forall]
  exact MeasurableSet.iInter fun _ => MeasurableSet.iInter fun _ =>
    MeasurableSet.iInter fun _ => MeasurableSet.iInter fun a => MeasurableSet.iInter fun _ =>
      measurableSet_le (measurable_rowScore p q a) measurable_const

theorem measurableSet_restLow (p q ρ : ℝ) (H k : ℤ) (R Z : ℝ) :
    MeasurableSet (restLow p q ρ H k R Z) := by
  simp only [restLow,ofPred_forall]
  exact MeasurableSet.iInter fun _ => MeasurableSet.iInter fun _ =>
    MeasurableSet.iInter fun _ => MeasurableSet.iInter fun a =>
      measurableSet_le (measurable_rowScore p q a) measurable_const

theorem isLowerSet_exitLow (p q ρ : ℝ) (H : ℤ) (N : ℕ) (R Z : ℝ) :
    IsLowerSet (exitLow p q ρ H N R Z) := by
  intro ω η h hη i hi y a hv
  exact (monotone_rowScore p q a h).trans (hη i hi y a hv)

theorem isLowerSet_restLow (p q ρ : ℝ) (H k : ℤ) (R Z : ℝ) :
    IsLowerSet (restLow p q ρ H k R Z) := by
  intro ω η h hη i hi y a
  exact (monotone_rowScore p q a h).trans (hη i hi y a)

end LPP.Slab
