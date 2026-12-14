module

public import LPP.Slab.Tree
public import LPP.LowerTail.DoubleSplit
import Mathlib.Tactic.Linarith

/-! # Turning the upper connection tree around, Lemma 6.6, p. 79 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Shape LowerTail

/-- The common starting point is in row H-s. The terminal interval
has right endpoint v and includes both integer extremes. -/
def treeReturn (p b : ℝ) (v H s y : ℤ) (J : ℕ) (Z : ℝ) : Set (Site → ℝ) :=
  {ω | ∀ j ∈ Ioc (v-2^J) v, ω ∈ treeLink p b (v-y,H-s) (j,H-1) Z}

theorem measurableSet_treeReturn (p b : ℝ) (v H s y : ℤ) (J : ℕ) (Z : ℝ) :
    MeasurableSet (treeReturn p b v H s y J Z) := by
  simp only [treeReturn,ofPred_forall]
  exact MeasurableSet.iInter fun _ => MeasurableSet.iInter fun _ => measurableSet_treeLink ..

theorem isUpperSet_treeReturn (p b : ℝ) (v H s y : ℤ) (J : ℕ) (Z : ℝ) :
    IsUpperSet (treeReturn p b v H s y J Z) := fun _ _ h hω j hj =>
  isUpperSet_treeLink _ _ _ _ _ h (hω j hj)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p b Z : ℝ} {J : ℕ} {s y : ℤ}

theorem halfTurn_treeConnections (v H : ℤ) :
    halfTurn (v,H-1) ⁻¹' treeConnections p b 0 s y J Z ⊆ treeReturn p b v H s y J Z := by
  intro ω hω j hj
  let t : Site := (v,H-1)
  change halfTurn t ω ∈ treeConnections p b 0 s y J Z at hω
  have hi : v-j ∈ Ico (0:ℤ) (0+2^J) := by
    simp only [mem_Ioc] at hj
    exact mem_Ico.mpr ⟨by omega,by omega⟩
  obtain ⟨a,ha⟩ := hω _ hi
  obtain ⟨a',he⟩ := reverse_rowScore t (halfTurn t ω) p b a
  have ht : halfTurn t (halfTurn t ω) = ω := by funext x; simp [halfTurn]
  rw [ht] at he
  have hh : ω ∈ treeLink p b (t-(0+y,s-1)) (t-(v-j,0)) Z := ⟨a',ha.trans_eq he.symm⟩
  rw [show t-(0+y,s-1) = (v-y,H-s) by ext <;> simp [t],
    show t-(v-j,0) = (j,H-1) by ext <;> simp [t]] at hh
  exact hh

theorem tree_return (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hJ : 0 < J) (v H : ℤ) :
    1/2 ≤ (iid μ).real (treeReturn p (price μ p) v H (treeRows μ p J)
      (treeTarget μ p J) J (-(512 * treeBudget μ p J))) := by
  have ht := tree_connections hμ hp hJ 0
  rw [← (iid_halfTurn μ (v,H-1)).measureReal_preimage
    (measurableSet_treeConnections ..).nullMeasurableSet] at ht
  exact ht.trans (measureReal_mono (halfTurn_treeConnections v H))

end LPP.Slab
