module

public import LPP.ApproxScale.ShortEvents
public import LPP.HighPaths.Family

/-! # The one-array comparison at the end of Lemma 7.8, p. 102 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Separation
open Layer BlockDensity Alternation _root_.LPP.Disjoint

private abbrev Candidate (T : ℤ) := Σ i j : ℤ, Path (site i 0) (site j T)

private abbrev Alternatives (T : ℤ) (v c W D δ : ℝ) :=
  {p : Candidate T × Candidate T //
    |x v c W (site p.1.1 0)| ≤ D ∧ |x v c W (site p.1.2.1 T)| ≤ D ∧
    |x v c W (site p.2.1 0)| ≤ D ∧ |x v c W (site p.2.2.1 T)| ≤ D ∧
    (∀ s ∈ Icc (0:ℤ) T, |pos v c W p.1.2.2 s - pos v c W p.2.2.2 s| ≤ δ) ∧
    ∀ a : Site, p.1.2.2.Visits a → p.2.2.2.Visits a → False}

/-- Compare one countable union, keeping both paths and their common
closeness constraint in the index. The non-strict tests count equality. -/
theorem disjoint_le_pair (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (T : ℤ) (d q A v c W D δ : ℝ) :
    (iid μ).real (disjointHit T d q A v c W D δ) ≤
      ((iid μ).prod (iid μ)).real (pairHit T d q A v c W D δ) := by
  let E := fun p : Alternatives T v c W D δ => HighPaths.test d q (D*A) p.val.1.2.2
  let F := fun p : Alternatives T v c W D δ => HighPaths.test d q (D*A) p.val.2.2.2
  have hd (p : Alternatives T v c W D δ) : Disjoint (E p).sites (F p).sites :=
    Finset.disjoint_left.mpr fun z he hf =>
      p.property.2.2.2.2.2 z (p.val.1.2.2.visits_iff_mem_insert.mpr he)
        (p.val.2.2.2.visits_iff_mem_insert.mpr hf)
  have h := term_union_le (fun _ : Site => μ)
    (E := fun p => (E p).event) (F := fun p => (F p).event)
    (fun p => (E p).upper) (fun p => (F p).upper)
    (fun p => (E p).measurable) (fun p => (F p).measurable)
    (fun p => (E p).ignores_or (F p) (hd p))
    (fun p => ⟨(F p).sites,(F p).certifies⟩)
  refine le_trans (measureReal_mono ?_) (h.trans (measureReal_mono ?_))
  · rintro ω ⟨i,j,k,l,π,τ,hi,hj,hk,hl,hπ,hτ,hc,hdis⟩
    rw [neg_mul] at hπ hτ
    exact ⟨⟨(⟨i,j,π⟩,⟨k,l,τ⟩),hi,hj,hk,hl,hc,hdis⟩,hπ,hτ⟩
  · rintro w ⟨⟨⟨⟨i,j,π⟩,⟨k,l,τ⟩⟩,hi,hj,hk,hl,hc,_⟩,hπ,hτ⟩
    refine ⟨i,j,k,l,π,τ,hi,hj,hk,hl,?_,?_,hc⟩
    · rw [neg_mul]
      exact hπ
    · rw [neg_mul]
      exact hτ

end LPP.Separation
