module

public import LPP.CloseLists.Basic

/-! # Close high paths in one or two arrays, pp. 100–102 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Separation
open Layer BlockDensity Alternation

/-- Close paths with a lower bound on each score in the two arrays. -/
def pairHit (T : ℤ) (d q A v c W D δ : ℝ) : Set (ArrayEnv × ArrayEnv) :=
  {w | ∃ i j k l : ℤ, ∃ π : Path (site i 0) (site j T), ∃ τ : Path (site k 0) (site l T),
    |x v c W (site i 0)| ≤ D ∧ |x v c W (site j T)| ≤ D ∧
    |x v c W (site k 0)| ≤ D ∧ |x v c W (site l T)| ≤ D ∧
    -D*A ≤ π.centeredArrival w.1 d q ∧ -D*A ≤ τ.centeredArrival w.2 d q ∧
    ∀ s ∈ Icc (0:ℤ) T, |pos v c W π s - pos v c W τ s| ≤ δ}

/-- The paths in the one-array event must have disjoint sets of vertices. -/
def disjointHit (T : ℤ) (d q A v c W D δ : ℝ) : Set ArrayEnv :=
  {ω | ∃ i j k l : ℤ, ∃ π : Path (site i 0) (site j T), ∃ τ : Path (site k 0) (site l T),
    |x v c W (site i 0)| ≤ D ∧ |x v c W (site j T)| ≤ D ∧
    |x v c W (site k 0)| ≤ D ∧ |x v c W (site l T)| ≤ D ∧
    -D*A ≤ π.centeredArrival ω d q ∧ -D*A ≤ τ.centeredArrival ω d q ∧
    (∀ s ∈ Icc (0:ℤ) T, |pos v c W π s - pos v c W τ s| ≤ δ) ∧
    ∀ a : Site, π.Visits a → τ.Visits a → False}

theorem measurableSet_pairHit (T : ℤ) (d q A v c W D δ : ℝ) :
    MeasurableSet (pairHit T d q A v c W D δ) := by
  have hc (P : Prop) : MeasurableSet {_w : ArrayEnv × ArrayEnv | P} :=
    measurableSet_setOfPred.mpr measurable_const
  have hm {a b : Site} (π : Path a b) : Measurable fun ω => π.centeredArrival ω d q :=
    (π.measurable_arrival.sub measurable_const).sub measurable_const
  simp only [pairHit,ofPred_exists,ofPred_and]
  refine MeasurableSet.iUnion fun i => MeasurableSet.iUnion fun j => MeasurableSet.iUnion fun k =>
    MeasurableSet.iUnion fun l => MeasurableSet.iUnion fun π => MeasurableSet.iUnion fun τ =>
    (hc _).inter ((hc _).inter ((hc _).inter ((hc _).inter (MeasurableSet.inter ?_
      (MeasurableSet.inter ?_ (hc _))))))
  · exact measurableSet_le measurable_const ((hm π).comp measurable_fst)
  · exact measurableSet_le measurable_const ((hm τ).comp measurable_snd)

theorem measurableSet_disjointHit (T : ℤ) (d q A v c W D δ : ℝ) :
    MeasurableSet (disjointHit T d q A v c W D δ) := by
  have hc (P : Prop) : MeasurableSet {_w : ArrayEnv | P} :=
    measurableSet_setOfPred.mpr measurable_const
  have hm {a b : Site} (π : Path a b) : Measurable fun ω => π.centeredArrival ω d q :=
    (π.measurable_arrival.sub measurable_const).sub measurable_const
  simp only [disjointHit,ofPred_exists,ofPred_and]
  refine MeasurableSet.iUnion fun i => MeasurableSet.iUnion fun j => MeasurableSet.iUnion fun k =>
    MeasurableSet.iUnion fun l => MeasurableSet.iUnion fun π => MeasurableSet.iUnion fun τ =>
    (hc _).inter ((hc _).inter ((hc _).inter ((hc _).inter (MeasurableSet.inter ?_
      (MeasurableSet.inter ?_ ((hc _).inter (hc _)))))))
  · exact measurableSet_le measurable_const (hm π)
  · exact measurableSet_le measurable_const (hm τ)

end LPP.Separation
