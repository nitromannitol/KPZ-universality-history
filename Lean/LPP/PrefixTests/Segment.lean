module

public import LPP.PrefixTests.Auxiliary
public import LPP.Reward.Tested
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Product probabilities and exterior checks for the seven prefix intervals -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PrefixTests
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open scoped Classical

open RewardTrial

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {s t u : ℤ}
    {E F : Set ArrayEnv} {U : Set Site} {ω ξ : ArrayEnv} {a b : ℝ}

structure Segment (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (s t : ℤ) (a : ℝ) (E : Set ArrayEnv) : Prop where
  reads : Reads (layers s t) E
  lower : a ≤ (iid μ).real E
  nonneg : 0 ≤ a

theorem Segment.append (h : Segment μ s t a E) (h' : Segment μ t u b F)
    (hl : s ≤ t) (hr : t ≤ u) : Segment μ s u (a*b) (E ∩ F) := by
  have hd : Disjoint (layers s t) (layers t u) :=
    Set.disjoint_left.mpr fun _ he hf => (not_lt.mpr he.2) hf.1
  refine ⟨(h.reads.mono ?_).inter (h'.reads.mono ?_),?_,mul_nonneg h.nonneg h'.nonneg⟩
  · exact fun _ ha => ⟨ha.1,ha.2.trans hr⟩
  · exact fun _ ha => ⟨hl.trans_lt ha.1,ha.2⟩
  rw [h.reads.inter_real μ h'.reads hd]
  exact mul_le_mul h.lower h'.lower h'.nonneg measureReal_nonneg

theorem Segment.inter (h : Segment μ s t a E) (h' : Segment μ s t b F)
    (hab : 1 ≤ a+b) : Segment μ s t (a+b-1) (E ∩ F) := by
  refine ⟨h.reads.inter h'.reads,?_,sub_nonneg.mpr hab⟩
  have he := probReal_compl_eq_one_sub (μ:=iid μ) h.reads.1
  have hf := probReal_compl_eq_one_sub (μ:=iid μ) h'.reads.1
  have hu := probReal_compl_eq_one_sub (μ:=iid μ) (h.reads.1.inter h'.reads.1)
  rw [compl_inter] at hu
  linarith only [he,hf,hu,h.lower,h'.lower,measureReal_union_le (μ:=iid μ) Eᶜ Fᶜ]

theorem regular (he : Reads (layers s t) E) (ho : ω ∈ tolerable μ U (1/100) E) :
    Segment μ s t (99/100) (test U ω E) := by
  have hr := reads_test U ω he
  refine ⟨hr,?_,by norm_num⟩
  have h : (iid μ).real (test U ω E)ᶜ ≤ 1/100 := ho
  rw [probReal_compl_eq_one_sub hr.1] at h
  linarith

theorem regular_pair (he : Reads (layers s t) E) (hf : Reads (layers s t) F)
    (ho : ω ∈ tolerable μ U (1/100) E) (hi : ξ ∈ tolerable μ U (1/100) F) :
    Segment μ s t (98/100) (test U ω E ∩ test U ξ F) := by
  rw [show (98/100:ℝ) = 99/100+99/100-1 by norm_num]
  exact (regular he ho).inter (regular hf hi) (by norm_num)

end LPP.PrefixTests
