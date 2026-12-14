module

public import LPP.StripGrid.Pair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Lattice coupling by resampling off the strip, p. 149 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.StripGrid
open Landscape TightGrid Contact Shape Layer NeighborWidth LimitCut StripLaw

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b R h r y q c C u : ℝ}
    {ω η : Site → ℝ} {N : ℕ} {a i j z w : Site} {S : Set Site}

theorem start_order (hN : 0 < N) (hβ : 0 < β) (hh : 0 < h) {x x' : ℝ} (hx : x ≤ x') :
    Northwest (start N v β h y x) (start N v β h y x') := by
  unfold start snap
  exact northwest_site_iff.mpr (Int.floor_mono (add_le_add le_rfl
    (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
      (add_le_add le_rfl hx) (by positivity)) (space_pos hN hβ).le)))

theorem between_starts (hN : 0 < N) (hβ : 0 < β) (hh : 0 < h) (hu : |u| ≤ r/2)
    (hi : start N v β h y (-(r/2)) ≤ stop N v β h y)
    (hj : start N v β h y (r/2) ≤ stop N v β h y)
    (hω : Unique ω)
    (hl : Stays (strip N v β h r y) ω (start N v β h y (-(r/2))) (stop N v β h y))
    (hr : Stays (strip N v β h r y) ω (start N v β h y (r/2)) (stop N v β h y)) :
    start N v β h y u ≤ stop N v β h y ∧
    Stays (strip N v β h r y) ω (start N v β h y u) (stop N v β h y) := by
  have ha := start_order (v:=v) (y:=y) hN hβ hh (abs_le.mp hu).1
  have hb := start_order (v:=v) (y:=y) hN hβ hh (abs_le.mp hu).2
  exact ⟨⟨hb.1.trans hj.1,ha.2.trans hi.2⟩,
    sandwich hN hβ hh hω hi hj (by simp [start]) (by simp [start]) ha hb hl hr⟩

theorem good (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1) (hβ : 0 < β) (α d b : ℝ) :
    Good μ v α β d b := by
  obtain ⟨C,c,hC,hc,hp⟩ := pair hμ hv hβ
  refine ⟨C+C,c,by positivity,hc,?_⟩
  intro h hh r hr y
  have hr' := zero_lt_one.trans_le hr
  have ha : 0 ≤ r/2 := by positivity
  filter_upwards [eventually_gt_atTop (0:ℕ),hp h hh r hr' y (-(r/2)) (by simp [abs_of_nonneg ha]),
    hp h hh r hr' y (r/2) (abs_of_nonneg ha).le] with N hN h₁ h₂
  obtain ⟨hi,ht,hL⟩ := h₁
  obtain ⟨hj,_,hR⟩ := h₂
  let F := {ω | ¬Unique ω} ∪
    ({ω | ¬Stays (strip N v β h r y) ω (start N v β h y (-(r/2))) (stop N v β h y)} ∪
     {ω | ¬Stays (strip N v β h r y) ω (start N v β h y (r/2)) (stop N v β h y)})
  refine ⟨(toMeasurable (iid μ) F)ᶜ,(measurableSet_toMeasurable ..).compl,?_,?_⟩
  · rw [compl_compl,measureReal_def,measure_toMeasurable,add_mul]
    have hu : (iid μ).real {ω | ¬Unique ω} = 0 := by
      rw [measureReal_def,show iid μ {ω | ¬Unique ω} = 0 from
        ae_iff.mp (LowerTail.ae_unique_geodesic hμ),ENNReal.toReal_zero]
    refine (measureReal_union_le _ _).trans ?_
    rw [hu,zero_add]
    exact (measureReal_union_le _ _).trans (add_le_add hL hR)
  · intro ω hω η hη he u hu
    have stays_all {ξ} (hx : ξ ∈ (toMeasurable (iid μ) F)ᶜ) :
        start N v β h y u ≤ stop N v β h y ∧
        Stays (strip N v β h r y) ξ (start N v β h y u) (stop N v β h y) := by
      have hn : ξ ∉ F := fun h => hx (subset_toMeasurable (iid μ) F h)
      simp only [F,mem_union,mem_ofPred_eq,not_or,not_not] at hn
      exact between_starts hN hβ hh hu hi hj hn.1 hn.2.1 hn.2.2
    exact value_eq_of_stays (stays_all hω).1
      (by simpa only [start,stop,layer_snap] using ht) (stays_all hω).2 (stays_all hη).2 he

end LPP.StripGrid
