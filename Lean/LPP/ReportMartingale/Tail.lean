module

public import LPP.ReportMartingale.Spaced
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Combining the residue classes of the report filtration -/

@[expose] public section
noncomputable section
open Set MeasureTheory Real
open scoped Classical

namespace LPP.ReportMartingale

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {H : ℕ → MeasurableSpace Ω} {B E T : ℕ → Set Ω} {M ℓ : ℕ}

def count (M : ℕ) (B : ℕ → Set Ω) (ω : Ω) : ℝ :=
  (((Finset.range M).filter fun i => ω ∈ B i).card:ℝ)

omit [MeasurableSpace Ω] in
theorem count_mono (M : ℕ) (B E : ℕ → Set Ω) (ω : Ω)
    (he : ∀ i < M, ω ∈ B i → ω ∈ E i) : count M B ω ≤ count M E ω := by
  apply Nat.cast_le.mpr
  apply Finset.card_le_card
  intro i hi
  obtain ⟨ha,hb⟩ := Finset.mem_filter.mp hi
  exact Finset.mem_filter.mpr ⟨ha,he i (Finset.mem_range.mp ha) hb⟩

omit [MeasurableSpace Ω] in
theorem count_eq (M : ℕ) (B : ℕ → Set Ω) (ω : Ω) :
    count M B ω = ∑ i ∈ Finset.range M, if ω ∈ B i then 1 else 0 := by
  simp [count]

omit [MeasurableSpace Ω] in
theorem count_lower (M : ℕ) (B E T : ℕ → Set Ω) (ω : Ω)
    (ht : ∀ i < M, ω ∈ T i → ω ∈ E i) :
    log (3/2)*(count M B ω - 3 * count M (fun i => (T i)ᶜ) ω) ≤
      ∑ i ∈ Finset.range M, score (B i) (E i) ω := by
  have hh : count M (fun i => (E i)ᶜ) ω ≤ count M (fun i => (T i)ᶜ) ω :=
    count_mono M _ _ ω fun i hi => mt (ht i hi)
  refine le_trans (mul_le_mul_of_nonneg_left
    (sub_le_sub_left (mul_le_mul_of_nonneg_left hh (by norm_num : (0:ℝ) ≤ 3)) _) rate_pos.le) ?_
  have hs := Finset.sum_le_sum (s := Finset.range M) (fun i _ => score_lower (B i) (E i) ω)
  rw [← Finset.mul_sum,Finset.sum_sub_distrib,← Finset.mul_sum] at hs
  rw [count_eq,count_eq]
  simpa only [mem_compl_iff] using hs

theorem Trials.sum_tail (h : Trials P H B E M ℓ) (hl : 0 < ℓ) (t : ℝ) :
    P.real {ω | t < ∑ i ∈ Finset.range M, score (B i) (E i) ω} ≤
      ℓ * exp (-(t/ℓ)) := by
  let S := Finset.range M
  let R (r : ℕ) := S.filter fun i => i%ℓ = r
  let F (r : ℕ) := {ω | t/ℓ ≤ ∑ i ∈ R r, score (B i) (E i) ω}
  have hf (r : ℕ) : P.real (F r) ≤ exp (-(t/ℓ)) := by
    have hh := h.spaced (S := R r)
      (fun _ hi => Finset.mem_range.mp (Finset.mem_filter.mp hi).1)
      (fun _ hi _ hj h => TestLayers.same_mod_gap h
        ((Finset.mem_filter.mp hi).2.trans (Finset.mem_filter.mp hj).2.symm))
      (F := univ) (fun _ _ => MeasurableSet.univ) (t/ℓ)
    rwa [univ_inter,probReal_univ,one_mul] at hh
  have hs : {ω | t < ∑ i ∈ S, score (B i) (E i) ω} ⊆ ⋃ r ∈ Finset.range ℓ, F r := by
    intro ω hw
    by_contra hh
    have hle (r) (hr : r ∈ Finset.range ℓ) :
        ∑ i ∈ S.filter (fun i => i%ℓ = r), score (B i) (E i) ω ≤ t/ℓ :=
      le_of_not_ge fun h => hh (mem_iUnion₂.mpr ⟨r,hr,h⟩)
    have ht := Finset.sum_le_sum hle
    have hu : ∀ i ∈ S, i%ℓ ∈ Finset.range ℓ :=
      fun i _ => Finset.mem_range.mpr (Nat.mod_lt _ hl)
    rw [Finset.sum_fiberwise_of_maps_to hu,Finset.sum_const,nsmul_eq_mul,Finset.card_range,
      mul_div_cancel₀ _ (by positivity : (ℓ:ℝ) ≠ 0)] at ht
    exact (not_lt_of_ge ht) hw
  refine (measureReal_mono hs (measure_ne_top _ _)).trans
    ((measureReal_biUnion_finset_le _ _).trans ((Finset.sum_le_sum
      (fun r _ => hf r)).trans_eq ?_))
  rw [Finset.sum_const,nsmul_eq_mul,Finset.card_range]

/-- The event T can be the original, unprojected success event. It need not itself
be measurable at any report. -/
theorem Trials.count_tail (h : Trials P H B E M ℓ) (hl : 0 < ℓ)
    (ht : ∀ᵐ ω ∂P, ∀ i < M, ω ∈ T i → ω ∈ E i) (t : ℝ) :
    P.real {ω | 3 * count M (fun i => (T i)ᶜ) ω + t < count M B ω} ≤
      ℓ * exp (-(log (3/2)*t/ℓ)) := by
  apply le_trans _ (h.sum_tail hl (log (3/2)*t))
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  apply measure_mono_ae
  filter_upwards [ht] with ω hw hh
  exact (mul_lt_mul_of_pos_left (lt_sub_iff_add_lt'.mpr hh) rate_pos).trans_le
    (count_lower M B E T ω hw)

end LPP.ReportMartingale
