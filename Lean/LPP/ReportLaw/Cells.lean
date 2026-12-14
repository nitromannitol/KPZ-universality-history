module

public import LPP.ReportLaw.Bins

/-! # Finite unions of retained cells on the original sample spaces -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.ReportLaw
open Profile Stationary ReportMarks ReportGrid Reports
open SeparationLaw (Source Sample point)

def ordinaryKept (k : ℕ) (g : Grid) (S : Finset Cell) : Set State :=
  {σ | ∃ o : Source, SeparationLaw.meeting k o σ ∧ g.locate (point o) ∈ S}

def displacedKept (g : Grid) (S : Finset Cell) : Set Sample :=
  {r | g.locate (point r.1) ∈ S}

variable {g : Grid} {c : Cell} {σ : State} {r : Sample} {k : ℕ}

theorem ordinaryKept_eq (hg : g.Valid) (k : ℕ) (S : Finset Cell) :
    ordinaryKept k g S = ⋃ c ∈ S, ordinaryEvent k g c univ := by
  ext σ
  constructor
  · rintro ⟨o,hm,ho⟩
    exact mem_iUnion₂.mpr ⟨_,ho,⟨o,hg.mem_sites.mpr (g.mem_locate _),hm⟩,mem_univ _⟩
  · intro h
    obtain ⟨c,hc,⟨o,ho,hm⟩,_⟩ := mem_iUnion₂.mp h
    exact ⟨o,hm,by rwa [g.mem_cell.mp (hg.mem_sites.mp ho)]⟩

theorem displacedKept_eq (μ : Measure ℝ) (hg : g.Valid) (k : ℕ) (S : Finset Cell) :
    displacedKept g S = ⋃ c ∈ S, displacedEvent μ k g c univ := by
  ext r
  constructor
  · intro h
    exact mem_iUnion₂.mpr ⟨g.locate (point r.1),h,hg.mem_sites.mpr (g.mem_locate _),mem_univ _⟩
  · intro h
    obtain ⟨c,hc,ho,_⟩ := mem_iUnion₂.mp h
    change g.locate (point r.1) ∈ S
    rwa [g.mem_cell.mp (hg.mem_sites.mp ho)]

theorem ordinary_disjoint (hg : g.Valid) (k : ℕ) (S : Finset Cell) :
    Set.PairwiseDisjoint (↑S : Set Cell) (fun c => ordinaryEvent k g c univ) := by
  intro c _ d _ hcd
  change Disjoint (ordinaryEvent k g c univ) (ordinaryEvent k g d univ)
  rw [Set.disjoint_left]
  rintro σ ⟨⟨o,ho,hm⟩,_⟩ ⟨⟨o',ho',hm'⟩,_⟩
  rw [← hm.unique hm'] at ho'
  exact hcd ((g.mem_cell.mp (hg.mem_sites.mp ho)).symm.trans
    (g.mem_cell.mp (hg.mem_sites.mp ho')))

theorem displaced_disjoint (μ : Measure ℝ) (hg : g.Valid) (k : ℕ) (S : Finset Cell) :
    Set.PairwiseDisjoint (↑S : Set Cell) (fun c => displacedEvent μ k g c univ) := by
  intro c _ d _ hcd
  change Disjoint (displacedEvent μ k g c univ) (displacedEvent μ k g d univ)
  rw [Set.disjoint_left]
  rintro r ⟨ho,_⟩ ⟨ho',_⟩
  exact hcd ((g.mem_cell.mp (hg.mem_sites.mp ho)).symm.trans
    (g.mem_cell.mp (hg.mem_sites.mp ho')))

end LPP.ReportLaw

