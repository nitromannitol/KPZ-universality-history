module

public import LPP.SeparationLaw.Displaced

/-! # Exceptional displaced mass at finitely many sites or bounded age -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State) (k : ℕ)

/-- Almost every displaced sample realizes the successful option named
by its source. -/
theorem ae_success : ∀ᵐ r ∂displaced μ ν k, success μ k r.1 r.2 := by
  have hs : MeasurableSet {r : Sample | success μ k r.1 r.2} := by
    apply measurableSet_setOfPred.mpr
    refine measurable_from_prod_countable_right fun o => ?_
    exact measurableSet_setOfPred.mp (measurableSet_success μ k o)
  rw [ae_iff]
  refine (displaced_apply μ ν k hs.compl).trans ?_
  apply tsum_eq_zero_iff.mpr
  intro o
  have h : ∀ᵐ σ ∂sourceLaw μ ν k o, success μ k o σ := by
    apply (withDensity_absolutelyContinuous _ _).ae_le
    exact ae_restrict_mem (measurableSet_success μ k o)
  exact ae_iff.mp h

theorem ae_ordinary {P : State → Prop} (hm : MeasurableSet {σ | P σ})
    (h : ∀ᵐ σ ∂(ν : Measure State), P σ) :
    ∀ᵐ r ∂displaced μ ν k, P r.2 := by
  rw [ae_iff]
  refine (displaced_apply μ ν k (hm.compl.preimage measurable_snd)).trans ?_
  apply tsum_eq_zero_iff.mpr
  intro o
  exact le_antisymm ((sourceLaw_le μ ν k o _).trans_eq (ae_iff.mp h)) bot_le

theorem finite_bound (S : Finset Source) (E : Set State) :
    displaced μ ν k {r | r.1 ∈ S ∧ r.2 ∈ E} ≤
      (S.card:ℝ≥0∞) * (ν : Measure State) E := by
  let G := toMeasurable (ν : Measure State) E
  have h : MeasurableSet {r : Sample | r.1 ∈ S ∧ r.2 ∈ G} :=
    (S.measurableSet.preimage measurable_fst).inter
      ((measurableSet_toMeasurable _ _).preimage measurable_snd)
  refine le_trans (measure_mono (show {r : Sample | r.1 ∈ S ∧ r.2 ∈ E} ⊆
    {r : Sample | r.1 ∈ S ∧ r.2 ∈ G} from fun _ hr =>
      ⟨hr.1,subset_toMeasurable (ν : Measure State) E hr.2⟩)) ?_
  rw [displaced_apply μ ν k h,tsum_eq_sum (s := S) (fun o ho => ?_)]
  · have hh : (S.card:ℝ≥0∞) * (ν : Measure State) E =
        ∑ _o ∈ S, (ν : Measure State) G := by
      simp [G,nsmul_eq_mul]
    rw [hh]
    exact Finset.sum_le_sum fun o _ => (sourceLaw_le μ ν k o _).trans
      (measure_mono fun _ h => h.2)
  simp [ho]

def candidates (H : ℕ) : Finset Source :=
  (Finset.range (H+1)) ×ˢ (Finset.Icc (-(H:ℤ)) 0)

theorem card_candidates (H : ℕ) : (candidates H).card = (H+1)^2 := by
  rw [candidates,Finset.card_product,Finset.card_range,Int.card_Icc,sq]
  congr 1
  omega

omit [IsProbabilityMeasure μ] in
theorem mem_candidates {o : Source} {σ : State} (h : success μ k o σ)
    {H : ℕ} (ho : o.1 ≤ H) : o ∈ candidates H := by
  rw [candidates,Finset.mem_product,Finset.mem_range,Finset.mem_Icc]
  obtain ⟨h₀,h₁⟩ := h.range.1
  exact ⟨Nat.lt_succ_of_le ho,by omega,h₁⟩

/-- At most (H+1)² possible sources occur up to age H. The event E
may refer to arbitrary data in the original stationary state. -/
theorem age_bound (H : ℕ) (E : Set State) :
    displaced μ ν k {r | r.1.1 ≤ H ∧ r.2 ∈ E} ≤
      ((H:ℝ≥0∞)+1)^2 * (ν : Measure State) E := by
  have h := finite_bound μ ν k (candidates H) E
  rw [card_candidates,Nat.cast_pow,Nat.cast_add,Nat.cast_one] at h
  refine le_trans (measure_mono_ae ?_) h
  filter_upwards [ae_success μ ν k] with r hr
  exact fun he => ⟨mem_candidates μ k hr he.1,he.2⟩

theorem age_real_bound (H : ℕ) (E : Set State) :
    (displaced μ ν k).real {r | r.1.1 ≤ H ∧ r.2 ∈ E} ≤
      ((H:ℝ)+1)^2 * (ν : Measure State).real E := by
  have h := ENNReal.toReal_mono (ENNReal.mul_ne_top (by finiteness) (measure_ne_top _ _))
    (age_bound μ ν k H E)
  rw [ENNReal.toReal_mul,ENNReal.toReal_pow,ENNReal.toReal_add (by finiteness) (by finiteness),
    ENNReal.toReal_natCast,ENNReal.toReal_one] at h
  exact h

end LPP.SeparationLaw
