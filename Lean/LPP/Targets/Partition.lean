module

public import LPP.RewardTubes.Bins
public import LPP.Targets.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Sum the disjoint events for the pieces of an arbitrary Borel target, p. 109 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Targets
open Layer Priced BlockDensity LocalKernel Connection
open scoped Classical

open RewardTubes

/-- Partition the target after translating its containing interval to [0,8B].
The good event and the variable tested must be independent of this partition. -/
theorem by_pieces {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsFiniteMeasure P]
    {G : Set Ω} {D : Ω → ℝ} {U : Set ℝ} {κ B c : ℝ}
    (hκ : 0 < κ) (hG : MeasurableSet G) (hD : Measurable D)
    (hU : MeasurableSet U) (hI : U ⊆ Icc (-4*B) (4*B))
    (hs : ∀ V ⊆ U, MeasurableSet V → 0 < volume.real V →
      (∀ y ∈ V, ∀ z ∈ V, |y-z| ≤ κ) →
      c * volume.real V ≤ P.real (G ∩ D ⁻¹' V)) :
    c * volume.real U ≤ P.real (G ∩ D ⁻¹' U) := by
  let S := Finset.range (bins (8*B) κ)
  let V (i : ℕ) := U ∩ (fun x => x+4*B) ⁻¹' bin κ i
  have hv (i : ℕ) : MeasurableSet (V i) :=
    hU.inter (measurableSet_Ico.preimage (measurable_id.add_const _))
  have hd : (S:Set ℕ).PairwiseDisjoint V := by
    intro i _ j _ h
    exact disjoint_left.mpr fun _ hx hy => disjoint_left.mp (bin_disjoint hκ h) hx.2 hy.2
  let E (i : ℕ) := G ∩ D ⁻¹' V i
  have he : (S:Set ℕ).PairwiseDisjoint E := by
    intro i hi j hj h
    exact disjoint_left.mpr fun _ hx hy => disjoint_left.mp (hd hi hj h) hx.2 hy.2
  have hcov : U = ⋃ i ∈ S, V i := by
    ext x
    constructor
    · intro hx
      obtain ⟨i,hi,hb⟩ := mem_bin hκ (show x+4*B ∈ Icc 0 (8*B) from
        ⟨by linarith [(hI hx).1], by linarith [(hI hx).2]⟩)
      exact mem_iUnion₂.mpr ⟨i,hi,hx,hb⟩
    · intro hx
      obtain ⟨i,_,h⟩ := mem_iUnion₂.mp hx
      exact h.1
  have hle : ⋃ i ∈ S, E i ⊆ G ∩ D ⁻¹' U := by
    intro x hx
    obtain ⟨i,_,h⟩ := mem_iUnion₂.mp hx
    exact ⟨h.1,h.2.1⟩
  refine le_trans ?_ (measureReal_mono hle)
  rw [hcov, measureReal_biUnion_finset hd (fun i _ => hv i)
    (fun i _ => ne_of_lt ((measure_mono (show V i ⊆ Icc (-4*B) (4*B) from
      inter_subset_left.trans hI)).trans_lt measure_Icc_lt_top)), Finset.mul_sum,
    measureReal_biUnion_finset he (fun i _ => hG.inter ((hv i).preimage hD))]
  refine Finset.sum_le_sum fun i _ => ?_
  rcases (measureReal_nonneg (μ:=volume) (s:=V i)).eq_or_lt with hz|hp
  · rw [← hz, mul_zero]
    exact measureReal_nonneg
  refine hs _ inter_subset_left (hv i) hp ?_
  intro y hy z hz
  simpa using (bin_close (x:=y+4*B) (y:=z+4*B) (i:=i) (κ:=κ) hy.2 hz.2)

end LPP.Targets
