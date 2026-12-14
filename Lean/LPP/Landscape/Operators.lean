module

public import LPP.Landscape.Rational
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The random operators on the countable narrow-wedge class, pp. 170–171 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Landscape
open Evolution

variable {ν reference : ProbabilityMeasure Field} {s r t : ℚ} {M : Field}


/-- Hit tests for the hypograph Borel structure. Openness allows us to
lower the height coordinate slightly, including at a boundary point. -/
theorem isOpen_hypograph_hits {U : Set (ℝ × ℝ)} (hu : IsOpen U) :
    IsOpen {f : Curve | ∃ x y : ℝ, (x,y) ∈ U ∧ y ≤ f x} := by
  rw [isOpen_iff_mem_nhds]
  rintro f ⟨x,y,hy,hf⟩
  have ho : IsOpen {z : ℝ | (x,z) ∈ U} :=
    hu.preimage (continuous_const.prodMk continuous_id)
  obtain ⟨a,b,⟨ha,hb⟩,hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hy)
  obtain ⟨c,hac,hcy⟩ := exists_between ha
  have hc : c < f x := hcy.trans_le hf
  filter_upwards [(isOpen_lt continuous_const (continuous_eval_const x)).mem_nhds hc] with g hg
  exact ⟨x,c,hs ⟨hac,hcy.trans hb⟩,le_of_lt hg⟩

theorem measurableSet_op_hits (hst : s < t) (f : NW) {U : Set (ℝ × ℝ)} (hu : IsOpen U) :
    MeasurableSet {M : Field | ∃ x y : ℝ, (x,y) ∈ U ∧ y ≤ op M hst f x} :=
  (isOpen_hypograph_hits hu).measurableSet.preimage (continuous_opProfile hst f).measurable

/-- All inputs in a single interval are retained together. -/
def opFamily (hst : s < t) (M : Field) (f : NW) : Curve := opProfile M hst f

theorem measurable_opFamily (hst : s < t) : Measurable (opFamily hst) :=
  Measurable.of_eval fun f => (continuous_opProfile hst f).measurable

theorem T1.op_independent (ht : T1 ν) {n : ℕ} (s t : Fin n → ℚ) (hst : ∀ i, s i < t i)
    (hd : Pairwise (fun i j =>
      Disjoint (Ioo (s i : ℝ) (t i : ℝ)) (Ioo (s j : ℝ) (t j : ℝ)))) :
    iIndepFun (fun i => opFamily (hst i)) (ν : Measure Field) := by
  have h := ht.independent (fun i => (s i : ℝ)) (fun i => (t i : ℝ)) hd
  exact h.comp (γ := fun _ => NW → Curve)
    (fun i => opFamily (hst i) ∘ extendSheet ∘ readSheet (Rat.cast_lt.mpr (hst i)))
    (fun i => (measurable_opFamily (hst i)).comp (continuous_extendSheet.measurable.comp
      (measurable_readSheet _)))

end LPP.Landscape
