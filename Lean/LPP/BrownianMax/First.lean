module

public import LPP.BrownianSupport.Independent
public import LPP.ProfileMeasure.Neg
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # First upcrossing and the one-sided Gaussian maximal inequality -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BrownianMax

open Evolution TwoSided BrownianSupport

variable {W : ProbabilityMeasure Curve} {a b x u : ℝ}

def above (a u t : ℝ) : Set Curve := {w | u < increment a t w}

theorem isOpen_above (a u t : ℝ) : IsOpen (above a u t) :=
  isOpen_lt continuous_const (continuous_increment a t)

def first (a u : ℝ) (s : Finset ℝ) (t : ℝ) : Set Curve :=
  above a u t \ ⋃ y ∈ s.filter (· < t), above a u y

theorem measurableSet_first (a u : ℝ) (s : Finset ℝ) (t : ℝ) :
    MeasurableSet (first a u s t) :=
  (isOpen_above ..).measurableSet.diff
    (Finset.measurableSet_biUnion _ (fun _ _ => (isOpen_above ..).measurableSet))

theorem first_disjoint (a u : ℝ) (s : Finset ℝ) : PairwiseDisjoint (↑s) (first a u s) := by
  intro x hx y hy hxy
  refine disjoint_left.mpr fun w hw hw' => ?_
  rcases lt_or_gt_of_ne hxy with h|h
  · exact hw'.2 (mem_iUnion₂.mpr ⟨x,Finset.mem_filter.mpr ⟨hx,h⟩,hw.1⟩)
  exact hw.2 (mem_iUnion₂.mpr ⟨y,Finset.mem_filter.mpr ⟨hy,h⟩,hw'.1⟩)

theorem first_union (a u : ℝ) (s : Finset ℝ) :
    (⋃ x ∈ s, first a u s x) = ⋃ x ∈ s, above a u x := by
  classical
  refine Subset.antisymm (iUnion₂_mono fun _ _ => sdiff_subset) ?_
  intro w hw
  let I := s.filter (fun x => w ∈ above a u x)
  obtain ⟨x,hx,hw⟩ := mem_iUnion₂.mp hw
  have hI : I.Nonempty := ⟨x,Finset.mem_filter.mpr ⟨hx,hw⟩⟩
  obtain ⟨hi,h⟩ := Finset.mem_filter.mp (I.min'_mem hI)
  refine mem_iUnion₂.mpr ⟨_,hi,h,?_⟩
  intro h'
  obtain ⟨y,hy,hy'⟩ := mem_iUnion₂.mp h'
  obtain ⟨hy,hy''⟩ := Finset.mem_filter.mp hy
  exact hy''.not_ge (I.min'_le y (Finset.mem_filter.mpr ⟨hy,hy'⟩))

def up (t b : ℝ) : Set Curve := {w | 0 ≤ increment t b w}

theorem measurableSet_up (t b : ℝ) : MeasurableSet (up t b) :=
  measurableSet_le measurable_const (continuous_increment t b).measurable

theorem half (hW : IsBrownian W) (t b : ℝ) :
    1 ≤ 2 * (W : Measure Curve).real (up t b) := by
  let P := (W : Measure Curve)
  have hp : P.real (Neg.neg ⁻¹' up t b) = P.real (up t b) := by
    rw [measureReal_def,measureReal_def,← Measure.map_apply measurable_neg (measurableSet_up _ _),
      (ProfileMeasure.neg_brownian hW).map_eq]
  have hu : Set.univ ⊆ up t b ∪ (Neg.neg ⁻¹' up t b) := by
    intro w _
    change 0 ≤ w b - w t ∨ 0 ≤ -w b - -w t
    rcases le_total (w t) (w b) with h|h
    · left; linarith
    right; linarith
  have h := (measureReal_mono (μ:=P) hu).trans (measureReal_union_le _ _)
  rw [hp,probReal_univ,← two_mul] at h
  exact h

theorem first_independent (hW : IsBrownian W) (s : Finset ℝ)
    (hs : ∀ x ∈ s, x ∈ Icc a b) (u : ℝ) (hx : x ∈ s) :
    (W : Measure Curve).real (up x b ∩ first a u s x) =
      (W : Measure Curve).real (up x b) * (W : Measure Curve).real (first a u s x) := by
  have h := hs x hx
  rcases h.2.eq_or_lt with he|hb
  · subst b
    have hu : up x x = univ := by ext w; simp [up,increment]
    rw [hu,univ_inter,probReal_univ,one_mul]
  have he (y : ℝ) (hy : y ≤ x) (w : Curve) :
      residual x b w ∈ above a u y ↔ w ∈ above a u y := by
    change u < w y - (ramp x b y / (b-x)) * increment x b w -
      (w a - (ramp x b a / (b-x)) * increment x b w) ↔ u < w y - w a
    have hxy : ramp x b y = ramp x b a := by
      simp only [ramp_apply,clip,max_eq_left hy,max_eq_left h.1]
    rw [hxy,sub_sub_sub_cancel_right]
  have hp : residual x b ⁻¹' first a u s x = first a u s x := by
    ext w
    simp only [first,mem_preimage,Set.mem_sdiff,mem_iUnion,Finset.mem_filter,he x le_rfl w]
    have hh : (∃ y, ∃ _ : y ∈ s ∧ y < x, residual x b w ∈ above a u y) ↔
        ∃ y, ∃ _ : y ∈ s ∧ y < x, w ∈ above a u y := by
      exact exists_congr fun y => exists_congr fun hy => he y hy.2.le w
    rw [hh]
  have hh := indepFun_iff_measure_inter_preimage_eq_mul.mp (independent hW hb)
    (Ici 0) (first a u s x) measurableSet_Ici (measurableSet_first ..)
  rw [hp] at hh
  exact (congrArg ENNReal.toReal hh).trans ENNReal.toReal_mul

theorem finite_max (hW : IsBrownian W) (s : Finset ℝ)
    (hs : ∀ x ∈ s, x ∈ Icc a b) (u : ℝ) :
    (W : Measure Curve).real (⋃ x ∈ s, above a u x) ≤ 2 * (W : Measure Curve).real (above a u b) := by
  let F (x : ℝ) := up x b ∩ first a u s x
  have hd : PairwiseDisjoint (↑s) F := fun x hx y hy hxy =>
    (first_disjoint a u s hx hy hxy).mono inter_subset_right inter_subset_right
  have hm (x : ℝ) (_ : x ∈ s) : MeasurableSet (F x) :=
    (measurableSet_up ..).inter (measurableSet_first ..)
  have hh : (⋃ x ∈ s, F x) ⊆ above a u b := by
    intro w hw
    obtain ⟨x,_,h₁,h₂,_⟩ := mem_iUnion₂.mp hw
    change 0 ≤ w b - w x at h₁
    change u < w x - w a at h₂
    change u < w b - w a
    linarith
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (measureReal_mono hh) zero_le_two)
  rw [← first_union,measureReal_biUnion_finset (first_disjoint ..) (fun _ _ => measurableSet_first ..),
    measureReal_biUnion_finset hd hm,Finset.mul_sum]
  refine Finset.sum_le_sum fun x hx => ?_
  unfold F
  rw [first_independent hW s hs u hx,← mul_assoc]
  exact le_mul_of_one_le_left measureReal_nonneg (half hW x b)

end LPP.BrownianMax
