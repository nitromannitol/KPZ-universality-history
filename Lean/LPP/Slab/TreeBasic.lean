module

public import LPP.Slab.TreeScaleBasic
public import LPP.Slab.TubeBasic
public import LPP.LowerTail.FreeUnique
import Mathlib.Tactic.Linarith

/-! # Joining high-score connections in adjacent rows, Lemma 6.6 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

/-- Both endpoints count in the row score. -/
def treeLink (p b : ℝ) (x y : Site) (Z : ℝ) : Set (Site → ℝ) :=
  {ω | ∃ a : Path x y, Z ≤ a.rowScore ω p b}

/-- Every start in the half-open interval connects to the same point at
the end of the s counted rows. -/
def treeConnections (p b : ℝ) (u s y : ℤ) (J : ℕ) (Z : ℝ) : Set (Site → ℝ) :=
  {ω | ∀ i ∈ Ico u (u + 2^J), ω ∈ treeLink p b (i,0) (u+y,s-1) Z}

theorem measurableSet_treeLink (p b : ℝ) (x y : Site) (Z : ℝ) :
    MeasurableSet (treeLink p b x y Z) := by
  rw [treeLink,ofPred_exists]
  exact MeasurableSet.iUnion fun a => measurableSet_le measurable_const (measurable_rowScore p b a)

theorem isUpperSet_treeLink (p b : ℝ) (x y : Site) (Z : ℝ) :
    IsUpperSet (treeLink p b x y Z) := by
  rintro ω η h ⟨a,ha⟩
  exact ⟨a,ha.trans (monotone_rowScore p b a h)⟩

theorem measurableSet_treeConnections (p b : ℝ) (u s y : ℤ) (J : ℕ) (Z : ℝ) :
    MeasurableSet (treeConnections p b u s y J Z) := by
  simp only [treeConnections,ofPred_forall]
  exact MeasurableSet.iInter fun _ => MeasurableSet.iInter fun _ => measurableSet_treeLink ..

theorem isUpperSet_treeConnections (p b : ℝ) (u s y : ℤ) (J : ℕ) (Z : ℝ) :
    IsUpperSet (treeConnections p b u s y J Z) := fun _ _ h hω i hi =>
  isUpperSet_treeLink _ _ _ _ _ h (hω i hi)

variable {p b X Y Z : ℝ} {ω : Site → ℝ} {x y t z : Site}

theorem treeLink_append (h : t = north y)
    (ha : ω ∈ treeLink p b x y X) (hb : ω ∈ treeLink p b t z Y) (hz : Z ≤ X + Y) :
    ω ∈ treeLink p b x z Z := by
  subst t
  obtain ⟨a,ha⟩ := ha
  obtain ⟨b',hb⟩ := hb
  exact ⟨a.extendNorth.append b', (hz.trans (add_le_add ha hb)).trans_eq
    (Path.rowScore_append ω p b a b').symm⟩

theorem treeLink_endpoint {m : ℤ} (hm : 0 < m)
    (hy : y.2 = x.2 + m - 1) (hxy : x.1 ≤ y.1) :
    ω ∈ treeLink p b x y Z ↔
      Z ≤ endpointValue (translate x ω) p b hm (sub_nonneg.mpr hxy) := by
  have h : x ≤ y := ⟨hxy,by omega⟩
  rw [← rowValue_translate ω p b hm h hy]
  constructor
  · rintro ⟨a,ha⟩
    exact ha.trans (a.rowScore_le ω p b)
  · intro he
    obtain ⟨a,ha⟩ := exists_optimal_piece ω p b h
    exact ⟨a,he.trans_eq ha.symm⟩

end LPP.Slab
