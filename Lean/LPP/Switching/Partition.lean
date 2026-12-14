module

public import LPP.Switching.Trial
import Mathlib.Tactic.Linarith

/-! # Exact sum over possible first skip locations -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped Classical ENNReal

namespace LPP.Switching
open Landscape ParabolicBox Evolution HeightChange TwoSided EdgeTests
open StripLaw (Family Coupled zones)
open LocalChange (joint)

variable {h r ε a b Δ : ℝ} {hh : 0 < h} {S : Finset ℝ}
    {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {Q Q' : ProbabilityMeasure (Family S)}

namespace Grid
variable (g : Grid S r a b)
    {O : Finset ℝ} {L U : ℝ → ℝ}

theorem select_disjoint (hh : 0 < h) (O : Finset ℝ) (L U : ℝ → ℝ)
    (i : ℕ) (e : Bool) (u z : ℝ) :
    PairwiseDisjoint (↑(Finset.Icc i g.N)) (fun j => g.select hh O L U i j e u z) := by
  intro j hj k hk hne
  obtain ⟨hij,hj'⟩ := Finset.mem_Icc.mp hj
  obtain ⟨hik,hk'⟩ := Finset.mem_Icc.mp hk
  refine disjoint_left.mpr fun w hw hw' => hne ?_
  exact g.first_unique hj' hk' ((g.first_feed hh hij hj' e u z w).mp hw)
    ((g.first_feed hh hik hk' e u z w).mp hw') hij hik

theorem select_sum_le (W : ProbabilityMeasure Curve) (Q : ProbabilityMeasure (Family S))
    (hh : 0 < h) (hr : 0 ≤ r) (O : Finset ℝ) (L U : ℝ → ℝ)
    (i : ℕ) (e : Bool) (u z : ℝ) :
    ∑ j ∈ Finset.Icc i g.N, (joint W Q).real (g.select hh O L U i j e u z) ≤ 1 := by
  rw [← measureReal_biUnion_finset (g.select_disjoint hh O L U i e u z)
    (fun j _ => g.measurable_select hh hr O L U i j e u z)]
  exact (measureReal_mono (subset_univ _)).trans_eq probReal_univ

theorem trial_sum (hW : IsBrownian W) (hQ : Coupled ν hh r ε Q) (hr : 1 ≤ r)
    (O : Finset ℝ) (L U : ℝ → ℝ) {i : ℕ} (hi : i ≤ g.N)
    {e : Bool} {u : ℝ} (hu : g.Starts i e u) (z : ℝ) :
    (joint W Q).real (g.tailTest hh O L U i e u z) =
      ∑ j ∈ Finset.Icc i g.N, ((joint W Q).prod (joint W Q)).real
        (g.trial hh O L U i j e u z) := by
  let E := fun j => {w | (w,w) ∈ g.trial hh O L U i j e u z}
  have hs (j : ℕ) : E j ⊆ g.select hh O L U i j e u z := fun _ hw => hw.1
  have hd : PairwiseDisjoint (↑(Finset.Icc i g.N)) E :=
    fun j hj k hk hne => (g.select_disjoint hh O L U i e u z hj hk hne).mono (hs j) (hs k)
  have hm (j : ℕ) : MeasurableSet (E j) :=
    (g.measurable_trial hh (by linarith) O L U i j e u z).preimage
      (measurable_id.prodMk measurable_id)
  have he : g.tailTest hh O L U i e u z = ⋃ j ∈ Finset.Icc i g.N, E j := by
    ext w
    rw [mem_iUnion₂]
    refine (g.run_iff O L U i hi e (levels hh r u z w)).trans ?_
    constructor
    · rintro ⟨j,hj,hv⟩
      exact ⟨j,hj,(g.trial_iff hh O L U (Finset.mem_Icc.mp hj).1 (Finset.mem_Icc.mp hj).2 e u z w).mpr hv⟩
    rintro ⟨j,hj,hv⟩
    exact ⟨j,hj,(g.trial_iff hh O L U (Finset.mem_Icc.mp hj).1 (Finset.mem_Icc.mp hj).2 e u z w).mp hv⟩
  rw [he,measureReal_biUnion_finset hd (fun j _ => hm j)]
  exact Finset.sum_congr rfl fun j hj =>
    g.fresh_trial hW hQ hr O L U (Finset.mem_Icc.mp hj).1 (Finset.mem_Icc.mp hj).2 hu z

end Grid

end LPP.Switching
