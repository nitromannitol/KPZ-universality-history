module

public import LPP.Disjoint.Swap
public import LPP.LowerTail.Window
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Swapping a tube between two independent samples, pp. 79–80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Record
open LowerTail

abbrev Twin := (Site → ℝ) × (Site → ℝ)

/-- The second array is used below row T. The arrays in the resulting
pair agree from T upwards. -/
def refresh (T : ℤ) (z : Twin) : Site → ℝ := joinRows T z.swap

/-- Exchange the original and fresh weights at the sites in S. -/
def exchange (S : Finset Site) (z : Twin) : Twin :=
  (S.piecewise z.2 z.1, S.piecewise z.1 z.2)

variable (μ : Measure ℝ) [IsProbabilityMeasure μ]

theorem refresh_preserving (T : ℤ) :
    MeasurePreserving (refresh T) ((iid μ).prod (iid μ)) (iid μ) :=
  (joinRows_preserving μ T).comp Measure.measurePreserving_swap

theorem exchange_preserving (S : Finset Site) :
    MeasurePreserving (exchange S) ((iid μ).prod (iid μ)) ((iid μ).prod (iid μ)) := by
  induction S using Finset.induction_on with
  | empty =>
    have h : exchange ∅ = id := by ext z v <;> simp [exchange]
    rw [h]
    exact MeasurePreserving.id _
  | @insert v S hv ih =>
    have h : exchange (insert v S) = LPP.Disjoint.swapAt v ∘ exchange S := by
      ext z u
      · by_cases hu : u = v
        · subst u
          simp [exchange,hv]
        simp [LPP.Disjoint.swapAt_fst_of_ne hu,exchange,hu,Finset.piecewise]
      · by_cases hu : u = v
        · subst u
          simp [exchange,hv]
        simp [LPP.Disjoint.swapAt_snd_of_ne hu,exchange,hu,Finset.piecewise]
    rw [h]
    exact (LPP.Disjoint.swapAt_preserving (fun _ : Site => μ) v).comp ih

theorem exchange_inside {T : ℤ} (S : Finset Site) (z : Twin) {v : Site}
    (hv : v ∈ S) (ht : v.2 < T) :
    (exchange S z).1 v = refresh T z v ∧ refresh T (exchange S z) v = z.1 v := by
  simp [exchange,refresh,joinRows,ht,hv]

theorem exchange_outside (T : ℤ) (S : Finset Site) (z : Twin) {v : Site}
    (hv : v ∉ S) :
    (exchange S z).1 v = z.1 v ∧ refresh T (exchange S z) v = refresh T z v := by
  simp [exchange,refresh,joinRows,hv]

end LPP.Record
