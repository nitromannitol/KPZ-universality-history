module

public import LPP.Evolution.Deterministic
public import LPP.ParabolicBox.Maximum
public import LPP.Tube.JensenSum
import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Simultaneous bounds in the normalized space coordinates -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

open ParabolicBox
open scoped ENNReal

def weight (i : ℤ × ℤ) : ℝ := 1 + |(i.1:ℝ)| + |(i.2:ℝ)|

theorem exceptions (hT : T2 ν) (hh : 0 < h) :
    ∀ᵐ M ∂(ν : Measure Landscape.Field),
      {i : ℤ × ℤ | weight i < peak hh i.1 i.2 M}.Finite := by
  obtain ⟨C,c,hC,hc,he⟩ := hT.peak_bound
  let E (i : ℤ × ℤ) := {M | weight i < peak hh i.1 i.2 M}
  have hs := Tube.summable_exp_int hc
  have hp := hs.mul_of_nonneg hs (fun _ => (Real.exp_pos _).le)
    (fun _ => (Real.exp_pos _).le)
  refine ae_finite_setOfPred_mem (s := E) (ne_top_of_le_ne_top
    (hp.mul_left C).tsum_ofReal_ne_top (tsum_le_tsum ?_))
  intro i
  have h₀ : 1 ≤ weight i := by unfold weight; linarith [abs_nonneg (i.1:ℝ),abs_nonneg (i.2:ℝ)]
  refine (ENNReal.ofReal_toReal (measure_ne_top _ _)).symm.le.trans
    (ENNReal.ofReal_le_ofReal ((he hh i.1 i.2 _ h₀).trans ?_))
  rw [← Real.exp_add]
  apply mul_le_mul_of_nonneg_left _ hC.le
  rw [Real.exp_le_exp,weight]
  linarith

theorem ae_normalized_growth (hT : T2 ν) (hh : 0 < h) :
    ∀ᵐ M ∂(ν : Measure Landscape.Field), ∃ C : ℝ, 0 < C ∧
      ∀ x y : ℝ, |kh hh M (x,y) + (x-y)^2| ≤ C*(1+|x|+|y|) := by
  filter_upwards [exceptions hT hh] with M hM
  obtain ⟨K,hK⟩ := (hM.image (fun i => peak hh i.1 i.2 M)).bddAbove
  refine ⟨max 3 K,by positivity,?_⟩
  intro x y
  let i : ℤ × ℤ := (⌊x⌋,⌊y⌋)
  have hi (z : ℝ) : z ∈ Icc (⌊z⌋:ℝ) (⌊z⌋+1) := ⟨Int.floor_le _,(Int.lt_floor_add_one _).le⟩
  have hf (z : ℝ) : |(⌊z⌋:ℝ)| ≤ |z|+1 := by
    rw [abs_le]
    constructor <;> linarith only [Int.floor_le z,Int.lt_floor_add_one z,
      neg_le_abs z,le_abs_self z]
  have hm : peak hh i.1 i.2 M ≤ max 3 K*(1+|x|+|y|) := by
    by_cases hbad : weight i < peak hh i.1 i.2 M
    · exact (hK (mem_image_of_mem (fun j : ℤ × ℤ => peak hh j.1 j.2 M) hbad)).trans
        ((le_max_right ..).trans (le_mul_of_one_le_right (by positivity)
          (by linarith only [abs_nonneg x,abs_nonneg y])))
    refine (not_lt.mp hbad).trans (le_trans ?_
      (mul_le_mul_of_nonneg_right (le_max_left ..) (by positivity)))
    change 1+|(⌊x⌋:ℝ)|+|(⌊y⌋:ℝ)| ≤ _
    linarith only [hf x,hf y,abs_nonneg x,abs_nonneg y]
  by_contra! hb
  exact hm.not_gt ((lt_peak_iff ..).mpr ⟨x,hi x,y,hi y,hb⟩)

end LPP.Evolution
