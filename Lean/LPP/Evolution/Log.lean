module

public import LPP.Evolution.Box
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Almost sure logarithmic growth of the normalized kernel on the plane -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

open ParabolicBox Real
open scoped ENNReal

def LogGrowth (hh : 0 < h) (M : Landscape.Field) : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ x y : ℝ,
    |kh hh M (x,y) + (x-y)^2| ≤ C * log (2+|x|+|y|)

private def budget (c : ℝ) (i : ℤ × ℤ) :=
  1 + (2/c)*(log (1+|(i.1:ℝ)|)+log (1+|(i.2:ℝ)|))

private theorem log_exceptions (hT : T2 ν) (hh : 0 < h) :
    ∃ c : ℝ, 0 < c ∧ ∀ᵐ M ∂(ν : Measure Landscape.Field),
      {i : ℤ × ℤ | budget c i < peak hh i.1 i.2 M}.Finite := by
  obtain ⟨C,c,hC,hc,he⟩ := hT.peak_bound
  refine ⟨c,hc,?_⟩
  let E (i : ℤ × ℤ) := {M | budget c i < peak hh i.1 i.2 M}
  let d (i : ℤ) := 1/(1+|(i:ℝ)|)^2
  have hs : Summable d := by
    have ha := (Real.summable_one_div_nat_pow (p:=2) |>.mpr (by norm_num)).comp_injective
      (show Function.Injective (fun n : ℕ => 1+n) from fun _ _ h => Nat.add_left_cancel h)
    rw [summable_int_iff_summable_nat_and_neg]
    constructor <;> simpa [d,Function.comp_def] using ha
  have hd (i : ℤ) : 0 ≤ d i := by unfold d; positivity
  have hp := hs.mul_of_nonneg hs hd hd
  refine ae_finite_setOfPred_mem (s:=E) (ne_top_of_le_ne_top
    (hp.mul_left C).tsum_ofReal_ne_top (tsum_le_tsum ?_))
  intro i
  have h₀ : 1 ≤ budget c i := by
    unfold budget
    exact le_add_of_nonneg_right (mul_nonneg (by positivity) (add_nonneg
      (log_nonneg (le_add_of_nonneg_right (abs_nonneg _)))
      (log_nonneg (le_add_of_nonneg_right (abs_nonneg _)))))
  refine (ENNReal.ofReal_toReal (measure_ne_top _ _)).symm.le.trans
    (ENNReal.ofReal_le_ofReal ((he hh i.1 i.2 _ h₀).trans ?_))
  apply mul_le_mul_of_nonneg_left _ hC.le
  have hd' (j : ℤ) : d j = exp (-(2*log (1+|(j:ℝ)|))) := by
    unfold d
    rw [exp_neg,show (2:ℝ) = ((2:ℕ):ℝ) by norm_num,exp_nat_mul,
      exp_log (by positivity),one_div]
  change _ ≤ d i.1 * d i.2
  rw [hd',hd',← exp_add,exp_le_exp,budget,neg_mul,mul_add,mul_one,← mul_assoc,
    mul_div_cancel₀ _ hc.ne']
  linarith only [hc]

theorem ae_logGrowth (hT : T2 ν) (hh : 0 < h) :
    ∀ᵐ M ∂(ν : Measure Landscape.Field), LogGrowth hh M := by
  obtain ⟨c,hc,he⟩ := log_exceptions hT hh
  filter_upwards [he] with M hM
  obtain ⟨K,hK⟩ := (hM.image (fun i => peak hh i.1 i.2 M)).bddAbove
  have hp : 0 < log 2 := log_pos (by norm_num)
  refine ⟨(|K|+1)/log 2 + 4/c,by positivity,?_⟩
  intro x y
  let i : ℤ × ℤ := (⌊x⌋,⌊y⌋)
  have hi (z : ℝ) : z ∈ Icc (⌊z⌋:ℝ) (⌊z⌋+1) := ⟨Int.floor_le _,(Int.lt_floor_add_one _).le⟩
  have hf (z : ℝ) : |(⌊z⌋:ℝ)| ≤ |z|+1 := by
    rw [abs_le]
    constructor <;> linarith only [Int.floor_le z,Int.lt_floor_add_one z,
      neg_le_abs z,le_abs_self z]
  let L := log (2+|x|+|y|)
  have hl : log 2 ≤ L := log_le_log (by norm_num)
    (by linarith only [abs_nonneg x,abs_nonneg y])
  have h₁ : |K|+1 ≤ (|K|+1)/log 2 * L := by
    exact le_trans (div_mul_cancel₀ _ hp.ne').symm.le
      (mul_le_mul_of_nonneg_left hl (by positivity))
  have hm : peak hh i.1 i.2 M ≤ ((|K|+1)/log 2 + 4/c)*L := by
    by_cases hbad : budget c i < peak hh i.1 i.2 M
    · have hb := hK (mem_image_of_mem (fun j : ℤ × ℤ => peak hh j.1 j.2 M) hbad)
      linarith only [hb,le_abs_self K,h₁,mul_nonneg
        (show 0 ≤ 4/c by positivity) (hp.le.trans hl)]
    refine (not_lt.mp hbad).trans ?_
    have hx : log (1+|(i.1:ℝ)|) ≤ L := log_le_log (by positivity) (by
      change 1+|(⌊x⌋:ℝ)| ≤ _
      linarith only [hf x,abs_nonneg y])
    have hy : log (1+|(i.2:ℝ)|) ≤ L := log_le_log (by positivity) (by
      change 1+|(⌊y⌋:ℝ)| ≤ _
      linarith only [hf y,abs_nonneg x])
    have h₂ := mul_le_mul_of_nonneg_left (add_le_add hx hy) (show 0 ≤ 2/c by positivity)
    unfold budget
    rw [show 2/c*(L+L) = 4/c*L by ring] at h₂
    rw [add_mul]
    exact add_le_add ((le_add_of_nonneg_left (abs_nonneg K)).trans h₁) h₂
  by_contra! hb
  exact hm.not_gt ((lt_peak_iff ..).mpr ⟨x,hi x,y,hi y,hb⟩)

end LPP.Evolution
