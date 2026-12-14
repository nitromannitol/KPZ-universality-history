module

public import LPP.Reward.Bounds
public import LPP.RewardTubes.Conditioned
public import LPP.Reward.Positive
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Core events for one or two tubes, pp. 104–105 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reward
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation Deficit LocalKernel
open scoped Classical


open RewardTubes

/-- A repeated center encodes one tube. In the two-tube case the
intercepts differ by a whole number of stations. -/
def Compatible (v W r y y' : ℝ) : Prop :=
  y = y' ∨ (∃ k : ℤ, y' = y+k) ∧ Disjoint (tube v y W r) (tube v y' W r)

def twice (s H : ℤ) (d q F v y y' W β : ℝ) (n : ℕ) (i : Fin n) :=
  sliceEvent s H d q F v y W β i.val ∩ sliceEvent s H d q F v y' W β i.val

variable {s H : ℤ} {d q F v y y' W r β g : ℝ} {n : ℕ} {μ : Measure ℝ}
    [IsProbabilityMeasure μ]

theorem twice_all :
    (⋂ i, twice s H d q F v y y' W β n i) =
      allCores s H n d q F v y W β ∩ allCores s H n d q F v y' W β := by
  ext ω
  simp only [twice,sliceEvent,allCores,mem_inter_iff,mem_iInter,forall_and]

theorem twice_reads (i : Fin n) :
    Reads (region v W β {y,y'} ∩ layers (cutTime s H i.val) (cutTime s H (i.val+1)))
      (twice s H d q F v y y' W β n i) := by
  refine Reads.inter ((reads_coreHit ..).mono ?_) ((reads_coreHit ..).mono ?_)
  · exact fun _ h => ⟨mem_iUnion₂.mpr ⟨y,by simp,h.1⟩,h.2⟩
  · exact fun _ h => ⟨mem_iUnion₂.mpr ⟨y',by simp,h.1⟩,h.2⟩

theorem twice_lower (hg : 0 < g) (hg' : g ≤ 1) (hb : β ≤ r)
    (hc : Compatible v W r y y')
    (hs : ∀ (t : ℤ) (c : ℝ), g ≤ (iid μ).real (coreHit t (t+H) d q F v c W β))
    (i : Fin n) :
    g^2 ≤ (iid μ).real (twice s H d q F v y y' W β n i) := by
  unfold twice sliceEvent
  rw [cutTime_succ,sq]
  rcases hc with rfl|⟨_,hd⟩
  · rw [inter_self]
    exact (mul_le_of_le_one_right hg.le hg').trans (hs _ _)
  rw [Reads.inter_real μ (reads_coreHit ..) (reads_coreHit ..)
    (Disjoint.mono (counted_mono hb) (counted_mono hb) (counted_disjoint _ _ hd))]
  exact mul_le_mul (hs _ _) (hs _ _) hg.le measureReal_nonneg

theorem tube_fresh {U : Set Site} {t : ℤ} (hf : region v W r {y,y'} ∩ layers s t ⊆ U)
    {z : ℝ} (hz : z ∈ ({y,y'} : Finset ℝ)) : counted s t v z W r ⊆ U :=
  fun _ h => hf ⟨mem_iUnion₂.mpr ⟨_,hz,h.1⟩,h.2⟩

end LPP.Reward
