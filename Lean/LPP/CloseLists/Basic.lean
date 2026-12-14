module

public import LPP.Alternation.Basic
public import LPP.Deficit.ListMoving

/-! # Close paths in two independent arrays, Lemma 7.7 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.CloseLists
open Layer BlockDensity Alternation

/-- The first path is nearly optimal. Only the total score on the second
path is constrained. Their moving coordinates are close at every layer. -/
def closeHit (T : ℤ) (d q A v c W D ε δ : ℝ) : Set (ArrayEnv × ArrayEnv) :=
  {w | ∃ i j k l : ℤ, ∃ π : Path (site i 0) (site j T), ∃ τ : Path (site k 0) (site l T),
    |x v c W (site i 0)| ≤ D ∧ |x v c W (site j T)| ≤ D ∧
    |x v c W (site k 0)| ≤ D ∧ |x v c W (site l T)| ≤ D ∧
    Near w.1 d q A ε π ∧ -D*A ≤ τ.centeredArrival w.2 d q ∧
    ∀ u ∈ Icc (0:ℤ) T, |pos v c W π u - pos v c W τ u| ≤ δ}

theorem measurableSet_closeHit (T : ℤ) (d q A v c W D ε δ : ℝ) :
    MeasurableSet (closeHit T d q A v c W D ε δ) := by
  have hc (P : Prop) : MeasurableSet {_w : ArrayEnv × ArrayEnv | P} :=
    measurableSet_setOfPred.mpr measurable_const
  have hm {a b : Site} (π : Path a b) : Measurable fun ω => π.centeredArrival ω d q :=
    (π.measurable_arrival.sub measurable_const).sub measurable_const
  simp only [closeHit,ofPred_exists,ofPred_and]
  refine MeasurableSet.iUnion fun i => MeasurableSet.iUnion fun j => MeasurableSet.iUnion fun k =>
    MeasurableSet.iUnion fun l => MeasurableSet.iUnion fun π => MeasurableSet.iUnion fun τ =>
    (hc _).inter ((hc _).inter ((hc _).inter ((hc _).inter (MeasurableSet.inter ?_
      (MeasurableSet.inter ?_ (hc _))))))
  · exact measurableSet_le (((measurable_K d q π.le).comp measurable_fst).sub measurable_const)
      ((hm π).comp measurable_fst)
  · exact measurableSet_le measurable_const ((hm τ).comp measurable_snd)

theorem measurableSet_section (T : ℤ) (d q A v c W D ε δ : ℝ) (ω : ArrayEnv) :
    MeasurableSet {η | (ω,η) ∈ closeHit T d q A v c W D ε δ} :=
  (measurableSet_closeHit ..).preimage measurable_prodMk_left

end LPP.CloseLists
