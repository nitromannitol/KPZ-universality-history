module

public import LPP.Finer.Offer
public import LPP.ReportMarks.Resample
import Mathlib.Tactic.Linarith

/-! # Leave one of the two tubes fresh and freeze the complementary field -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Finer
open BlockDensity InnerBox Priced LocalKernel Layer
open ReportMarks (Data row resample ordinaryDiff)

/-- The unscaled fixed-price density inequality on one tube. -/
def Density (μ : Measure ℝ) [IsProbabilityMeasure μ] (v c W r d q C : ℝ)
    (s t : ℤ) : Prop :=
  ∀ X : Prices, (∀ i ∈ X.input, site i s ∈ tube v c W r) →
    (∀ j ∈ X.output, site j t ∈ tube v c W r) → ∀ E : Set ℝ, MeasurableSet E →
      iid μ (InnerHit X s t (tube v c W r) (tube v c W (r-r/2)) d q E) ≤
        ENNReal.ofReal C * volume E

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v c W r d q C : ℝ} {s t t₀ : ℤ}
    {I : Set ℝ} {E : Set Data} {k : ℕ} {U S : Set Site}

private theorem refilled_same (U S : Set Site) (s t : ℤ) (z : Data) (ω η ξ : ArrayEnv) :
    Same U s t (resample S z (splice (U ∩ layers s t) (ω,η)))
      (resample S z (splice (U ∩ layers s t) (ω,ξ))) := by
  refine ⟨rfl,?_⟩
  intro a ha
  simp only [resample,splice,ite_eq_right ha]

theorem Density.apply (hd : Density μ v c W r d q C s t) (hW : 0 < W) (hr : 0 < r)
    (hl : t₀ ≤ s) (hst : s ≤ t) (ht : t ≤ 0) (hI : MeasurableSet I)
    (hE : MeasurableSet E) (he : ∀ y ∈ E, ordinaryDiff t₀ k y ∈ I ∧
      Within (x v c W) s t (r/2) (chosen t₀ 0 y) ∧ Avoid (tube v c W r) s t (chosen t₀ k y))
    (hf : tube v c W r ∩ layers s t ⊆ S) (z : Data) :
    iid μ (resample S z ⁻¹' E) ≤ ENNReal.ofReal C * volume I := by
  let U := tube v c W r
  let A := U ∩ layers s t
  have ho : Outside A univ := ⟨MeasurableSet.univ,fun _ _ _ => Iff.rfl⟩
  have hm := hE.preimage (ReportMarks.measurable_resample S z)
  suffices h : ∀ ω ∈ (univ : Set ArrayEnv),
      iid μ {η | splice A (ω,η) ∈ resample S z ⁻¹' E} ≤ ENNReal.ofReal C * volume I by
    simpa only [univ_inter,measure_univ,mul_one] using splice_le ho hm h
  intro ω _
  let Y := fun η => resample S z (splice A (ω,η))
  by_cases hn : ∃ η, Y η ∈ E
  · obtain ⟨η,hη⟩ := hn
    obtain ⟨_,hπ,hτ⟩ := he _ hη
    obtain ⟨hi,hj⟩ := offer_ne hW hl hst ht (t₀:=t₀) (y:=Y η)
      (fun i hv => (hπ i hv).trans (by linarith only [hr] : r/2 ≤ r))
    let X := offer (Y η) t₀ s t v c W r d q hi hj
    let a := row t₀ 0 (Y η) k
    let J := (fun x : ℝ => x-a) ⁻¹' I
    have hJ : MeasurableSet J := hI.preimage (measurable_id.sub_const a)
    have hvol : volume J = volume I :=
      by simpa only [J,sub_eq_add_neg] using measure_preimage_add_right volume (-a) I
    have hb := hd X (fun _ h => (mem_band hW).mp h)
      (fun _ h => (mem_band hW).mp (Finset.mem_filter.mp h).1) J hJ
    rw [hvol] at hb
    refine (measure_mono ?_).trans hb
    intro ξ hξ
    change Y ξ ∈ E at hξ
    obtain ⟨hI',hx,hy⟩ := he _ hξ
    have hsame : Same U s t (Y η) (Y ξ) := refilled_same ..
    have heq := hsame.avoid_eq (hl.trans (hst.trans ht)) hτ hy
    have hj' : row t₀ 0 (Y ξ) 0 ∈ J := by
      unfold J a
      rw [mem_preimage,heq]
      exact hI'
    have hw := offer_hit d q hW hr hi hj hsame hl hst ht hx hj'
    refine (innerHit_congr X ?_).mp hw
    intro b hu hb
    have hmem : b ∈ A := ⟨hu,hb⟩
    exact (ite_eq_left (hf hmem)).trans (ite_eq_left hmem)
  have he' : {η | splice A (ω,η) ∈ resample S z ⁻¹' E} = ∅ :=
    eq_empty_of_forall_notMem fun η h => hn ⟨η,h⟩
  rw [he',measure_empty]
  exact bot_le

end LPP.Finer

