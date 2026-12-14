module

public import LPP.Refinements.Reference
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Identifying the two integrands for a translated descendant, p. 130 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Refinements
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

open Reports Reports.Experiment

namespace Reference

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {R : Reference} {h : View}
    {δ q : ℝ} {g : Grid} {d : Cell} {w o : Site} {ω : ArrayEnv} {z : Data}

structure Matches (R : Reference) (h : View) (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (δ q : ℝ) (g : Grid) (d : Cell) (w : Site) (ω : ArrayEnv) (z : Data) : Prop where
  ordinary_bin : ordinaryDiff h.t₀ h.k z ∈ h.bin ↔ (ω,q) ∈ R.accepts δ none
  ordinary_path : ordinaryDiff h.t₀ h.k z ∈ h.bin →
    ((∃ o ∈ g.sites (d+g.locate w), meeting h.t₀ h.k o z) ↔ R.meet ω ∈ g.cell d)
  marked_bin : ∀ o ∈ g.sites d,
    markedDiff μ h.t₀ h.k (o+w) z ∈ h.bin ↔ (ω,q) ∈ R.accepts δ (some o)
  marked_path : ∀ o ∈ g.sites d, markedDiff μ h.t₀ h.k (o+w) z ∈ h.bin →
    (success μ h.t₀ h.k (o+w) z ↔ ω ∈ R.hits o)

theorem Matches.ordinary_iff (hm : R.Matches h μ δ q g d w ω z) :
    z ∈ ordinaryEvent h.t₀ h.k h.bin g (d+g.locate w) ↔ (ω,q) ∈ R.meets δ g d := by
  constructor
  · intro hz
    obtain ⟨o,ho,hm',hb⟩ := mem_iUnion₂.mp hz
    exact ⟨(hm.ordinary_path hb).mp ⟨o,ho,hm'⟩,hm.ordinary_bin.mp hb⟩
  rintro ⟨hr,hb⟩
  have hb' := hm.ordinary_bin.mpr hb
  obtain ⟨o,ho,hm'⟩ := (hm.ordinary_path hb').mpr hr
  exact mem_iUnion₂.mpr ⟨o,ho,hm',hb'⟩

theorem Matches.source (hm : R.Matches h μ δ q g d w ω z) (hg : g.Valid)
    (hz : ∀ a ∈ g.box d, z.2 (a+w) = ω a) (ho : o ∈ g.sites d) :
    sourcePayoff μ h.t₀ h.k (o+w) h.bin z = R.reward μ δ o (ω,q) := by
  have hr : right (o+w) = right o+w := by
    ext <;> simp [right,layer,site] <;> omega
  have hcell := hg.mem_sites.mp ho
  have he : weight μ (o+w) z = weight μ o (0,ω) := by
    unfold weight marks
    rw [hr,hz o (hg.cell_box hcell),hz (right o) (hg.cell_next_box hcell)]
  let U : Set (ArrayEnv × ℝ) := {y | y.1 ∈ R.hits o} ∩ R.accepts δ (some o)
  have hi : (success μ h.t₀ h.k (o+w) z ∧ markedDiff μ h.t₀ h.k (o+w) z ∈ h.bin) ↔
      (ω,q) ∈ U := by
    constructor
    · exact fun ⟨hs,hb⟩ => ⟨(hm.marked_path o ho hb).mp hs,(hm.marked_bin o ho).mp hb⟩
    rintro ⟨hs,hb⟩
    have hb' := (hm.marked_bin o ho).mpr hb
    exact ⟨(hm.marked_path o ho hb').mpr hs,hb'⟩
  unfold sourcePayoff reward
  by_cases ha : (ω,q) ∈ U
  · rw [indicator_of_mem (hi.mpr ha),indicator_of_mem ha,he]
  rw [indicator_of_notMem (mt hi.mp ha),indicator_of_notMem ha]

theorem Matches.total_eq (hm : R.Matches h μ δ q g d w ω z) (hg : g.Valid)
    (hw : g.Period w) (hz : ∀ a ∈ g.box d, z.2 (a+w) = ω a) (e : Experiment) :
    total μ h.t₀ h.k h.bin e g (d+g.locate w) z = R.value μ δ g d e (ω,q) := by
  cases e
  · rw [total_ordinary]
    by_cases h' : (ω,q) ∈ R.meets δ g d
    · rw [indicator_of_mem (hm.ordinary_iff.mpr h'),value,indicator_of_mem h']
    rw [indicator_of_notMem (mt hm.ordinary_iff.mp h'),value,indicator_of_notMem h']
  have he (o : Site) : o+w ∈ g.sites (d+g.locate w) ↔ o ∈ g.sites d := by
    rw [hg.mem_sites,hg.mem_sites,hw.cell hg]
  symm
  refine Finset.sum_bij (fun o _ => o+w) (fun o ho => (he o).mpr ho)
    (fun x _ y _ h => add_right_cancel h) ?_ (fun _ ho => (hm.source hg hz ho).symm)
  intro o ho
  exact ⟨o-w,(he _).mp (by simpa using ho),sub_add_cancel ..⟩

end Reference

end LPP.Refinements
