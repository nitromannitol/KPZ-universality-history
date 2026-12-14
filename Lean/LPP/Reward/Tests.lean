module

public import LPP.Reward.Slices
public import LPP.RewardTubes.Reads
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Local tests for segments in a prescribed region, pp. 103–104 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reward
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation Deficit LocalKernel
open scoped Classical


open RewardTubes

/-- Includes zero-length pieces. Taking U to be the complement of
the core tubes gives a test that only reads the non-core weights. -/
def limited (s t : ℤ) (d q A v c W C B γ : ℝ) (U : Set Site) : Set ArrayEnv :=
  {ω | ∀ (a b : Site) (π : Path a b), s ≤ layer a → layer b ≤ t → Stays U π →
    π.centeredArrival ω d q/A ≤ C - B*diam v W π + γ*|x v c W a|}

theorem reads_limited (s t : ℤ) (d q A v c W C B γ : ℝ) (U : Set Site) :
    Reads (U ∩ layers s t) (limited s t d q A v c W C B γ U) := by
  constructor
  · simp only [limited,ofPred_forall]
    repeat' (apply MeasurableSet.iInter; intro)
    exact measurableSet_le (((Path.measurable_arrival _).sub
      measurable_const).sub measurable_const |>.div_const _) measurable_const
  intro ω η he
  simp only [limited,mem_ofPred]
  refine forall_congr' fun a => forall_congr' fun b => forall_congr' fun π =>
    forall_congr' fun ha => forall_congr' fun hb => forall_congr' fun hu => ?_
  have h : π.centeredArrival ω d q = π.centeredArrival η d q := by
    rw [centeredArrival_sum,centeredArrival_sum]
    congr 2
    refine Finset.sum_congr rfl fun r hr => he _ ⟨hu (visits_station π
      (Finset.mem_Ioc.mp hr).1.le (Finset.mem_Ioc.mp hr).2),?_⟩
    simp only [layers,mem_ofPred,layer_site,mem_Ioc]
    obtain ⟨hr₁,hr₂⟩ := Finset.mem_Ioc.mp hr
    exact ⟨ha.trans_lt hr₁,hr₂.trans hb⟩
  rw [h]

theorem reads_slice (s H : ℤ) (d q A v c W C B γ : ℝ) :
    Reads (layers s (s+H)) (limited s (s+H) d q A v c W C B γ univ) :=
  (reads_limited ..).mono (inter_subset_right)

theorem slice_of_limited {s H : ℤ} {d q A v c W C B γ : ℝ} {ω : ArrayEnv}
    (h : ω ∈ limited s (s+H) d q A v c W C B γ univ) :
    SliceBound ω s H v c W d q A C B γ :=
  fun π ha hb => h _ _ π ha hb (fun _ _ => mem_univ _)

end LPP.Reward
