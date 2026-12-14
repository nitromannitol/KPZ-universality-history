module

public import LPP.CloseLists.Basic

/-! # The short-interval event in Lemma 7.8, p. 101 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ShortSegments
open Layer BlockDensity Alternation

/-- Both paths are nearly optimal on their common layer interval. -/
def shortHit (s H : ℤ) (d q F v c u R ε δ : ℝ) : Set (ArrayEnv × ArrayEnv) :=
  {w | ∃ i j k l : ℤ, ∃ π : Path (site i s) (site j (s+H)),
    ∃ τ : Path (site k s) (site l (s+H)),
    |x v c u (site i s)| ≤ R ∧ |x v c u (site j (s+H))| ≤ R ∧
    |x v c u (site k s)| ≤ R ∧ |x v c u (site l (s+H))| ≤ R ∧
    Near w.1 d q F ε π ∧ Near w.2 d q F ε τ ∧
    ∀ t ∈ Icc s (s+H), |pos v c u π t - pos v c u τ t| ≤ δ}

theorem measurableSet_shortHit (s H : ℤ) (d q F v c u R ε δ : ℝ) :
    MeasurableSet (shortHit s H d q F v c u R ε δ) := by
  have hc (P : Prop) : MeasurableSet {_w : ArrayEnv × ArrayEnv | P} :=
    measurableSet_setOfPred.mpr measurable_const
  have hm {a b : Site} (π : Path a b) : Measurable fun ω => π.centeredArrival ω d q :=
    (π.measurable_arrival.sub measurable_const).sub measurable_const
  simp only [shortHit,ofPred_exists,ofPred_and]
  refine MeasurableSet.iUnion fun i => MeasurableSet.iUnion fun j => MeasurableSet.iUnion fun k =>
    MeasurableSet.iUnion fun l => MeasurableSet.iUnion fun π => MeasurableSet.iUnion fun τ =>
    (hc _).inter ((hc _).inter ((hc _).inter ((hc _).inter (MeasurableSet.inter ?_
      (MeasurableSet.inter ?_ (hc _))))))
  · exact measurableSet_le (((measurable_K d q π.le).comp measurable_fst).sub measurable_const)
      ((hm π).comp measurable_fst)
  · exact measurableSet_le (((measurable_K d q τ.le).comp measurable_snd).sub measurable_const)
      ((hm τ).comp measurable_snd)

end LPP.ShortSegments
