module

public import LPP.Alternation.Basic
public import LPP.Deficit.ListBasic
public import LPP.Record.EntropyBasic

/-! # Recorded station indices and exceptional paths, p. 101 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Variation
open Layer BlockDensity Alternation Deficit

def b (M : ℕ) (H : ℤ) (v c W u : ℝ) {a z : Site}
    (π : Path a z) (n : Fin (M+1)) : ℤ :=
  ⌊W * pos v c W π (cutTime 0 H n.val) / u⌋

def offList (T H : ℤ) (M : ℕ) (d q A v c W u B : ℝ) (S : Finset (Fin (M+1) → ℤ)) :
    Set ArrayEnv :=
  {ω | ∃ a z : Site, ∃ π : Path a z, layer a = 0 ∧ layer z = T ∧
    |x v c W a| ≤ B ∧ -B*A ≤ π.centeredArrival ω d q ∧ b M H v c W u π ∉ S}

theorem measurableSet_offList (T H : ℤ) (M : ℕ) (d q A v c W u B : ℝ)
    (S : Finset (Fin (M+1) → ℤ)) : MeasurableSet (offList T H M d q A v c W u B S) := by
  have hc (P : Prop) : MeasurableSet {_ω : ArrayEnv | P} :=
    measurableSet_setOfPred.mpr measurable_const
  simp only [offList,ofPred_exists,ofPred_and]
  refine MeasurableSet.iUnion fun a => MeasurableSet.iUnion fun z => MeasurableSet.iUnion fun π =>
    (hc _).inter ((hc _).inter ((hc _).inter (MeasurableSet.inter ?_ (hc _))))
  exact measurableSet_le measurable_const
    ((π.measurable_arrival.sub measurable_const).sub measurable_const)

end LPP.Variation
