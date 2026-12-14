module

public import LPP.RewardTubes.BinsBasic
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Real

/-! # Same-bin probability after excluding the failure event, p. 105 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.RewardTubes

/-- It suffices that the first coordinate is in range on G, since the
conditional rectangular probabilities have equal marginals. -/
theorem same_bin {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsFiniteMeasure P]
    {C G : Set Ω} {f g : Ω → ℝ} {Y κ δ : ℝ}
    (hC : MeasurableSet C) (hf : Measurable f) (hg : Measurable g)
    (hκ : 0 < κ) (hδ : δ ≤ binShare Y κ)
    (hdiag : ∀ I : Set ℝ, MeasurableSet I →
      P.real (C ∩ ((f ⁻¹' I) ∩ (g ⁻¹' I))) * P.real C =
        P.real (C ∩ (f ⁻¹' I)) * P.real (C ∩ (f ⁻¹' I)))
    (hbad : P.real (C \ G) ≤ δ * P.real C)
    (hr : ∀ ω ∈ C ∩ G, f ω ∈ Icc 0 Y) :
    binShare Y κ * P.real C ≤ P.real ((C ∩ G) ∩ {ω | |f ω-g ω| ≤ κ}) := by
  classical
  let S := Finset.range (bins Y κ)
  let X (i : ℕ) := C ∩ (f ⁻¹' bin κ i)
  let Z (i : ℕ) := C ∩ ((f ⁻¹' bin κ i) ∩ (g ⁻¹' bin κ i))
  let R := (C ∩ G) ∩ {ω | |f ω-g ω| ≤ κ}
  have hc : P.real C ≤ (∑ i ∈ S, P.real (X i)) + P.real (C \ G) := by
    have hs : C ⊆ (⋃ i ∈ S, X i) ∪ (C \ G) := by
      intro ω hω
      by_cases hh : ω ∈ G
      · obtain ⟨i,hi,he⟩ := mem_bin hκ (hr ω ⟨hω,hh⟩)
        exact .inl (mem_iUnion₂.mpr ⟨i,hi,hω,he⟩)
      exact .inr ⟨hω,hh⟩
    exact (measureReal_mono hs).trans ((measureReal_union_le ..).trans
      (add_le_add (measureReal_biUnion_finset_le S X) le_rfl))
  have hd : PairwiseDisjoint (↑S) Z := by
    intro i _ j _ hij
    exact Set.disjoint_left.mpr fun _ hi hj =>
      Set.disjoint_left.mp (bin_disjoint hκ hij) hi.2.1 hj.2.1
  have hm (i : ℕ) : MeasurableSet (Z i) :=
    hC.inter ((measurableSet_Ico.preimage hf).inter (measurableSet_Ico.preimage hg))
  have hcs : (∑ i ∈ S, P.real (X i)) ^ 2 ≤
      (bins Y κ:ℝ) * (P.real (⋃ i ∈ S, Z i)*P.real C) := by
    have hs : (∑ i ∈ S, P.real (X i)) ^ 2 ≤ (bins Y κ:ℝ) * ∑ i ∈ S, P.real (X i)^2 := by
      simpa [S] using Finset.sum_mul_sq_le_sq_mul_sq S (fun _ => (1:ℝ)) (fun i => P.real (X i))
    rw [measureReal_biUnion_finset hd (fun i _ => hm i),Finset.sum_mul]
    refine hs.trans_eq (congrArg ((bins Y κ:ℝ) * ·) (Finset.sum_congr rfl ?_))
    intro i _
    rw [sq]
    exact (hdiag (bin κ i) measurableSet_Ico).symm
  have hkeep : P.real (⋃ i ∈ S, Z i) ≤ P.real R + P.real (C \ G) := by
    refine le_trans (measureReal_mono ?_) (measureReal_union_le R (C \ G))
    intro ω hω
    obtain ⟨i,_,hc',hi,hj⟩ := mem_iUnion₂.mp hω
    by_cases hh : ω ∈ G
    · exact .inl ⟨⟨hc',hh⟩,bin_close hi hj⟩
    exact .inr ⟨hc',hh⟩
  exact bin_lower measureReal_nonneg measureReal_nonneg
    (hbad.trans (mul_le_mul_of_nonneg_right hδ measureReal_nonneg)) hc hcs hkeep

end LPP.RewardTubes
