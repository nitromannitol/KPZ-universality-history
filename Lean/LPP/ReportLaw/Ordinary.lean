module

public import LPP.ReportLaw.Point

/-! # The ordinary law has the report density in (9.5) -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal Classical

namespace LPP.ReportLaw
open Profile Stationary ReportMarks ReportGrid Reports
open SeparationLaw (Source point)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {v : ℝ} {t₀ : ℤ} {g : Grid} {c : Cell} {I : Set ℝ} {T : Data → ℝ≥0∞}
  {σ : State}

theorem selection_iff (hc : Inside t₀ g c) (hs : ∀ a, Update a σ)
    (k : ℕ) (I : Set ℝ) {o : Source} (ho : o ∈ sources g c) :
    actual t₀ σ ∈ selection t₀ k (point o) I ↔
      SeparationLaw.meeting k o σ ∧ H 0 σ 0 - H 0 σ k ∈ I := by
  have ht := source_layer hc ho
  have hz : Represents t₀ σ (actual t₀ σ) := represents_actual ..
  rw [selection,mem_ofPred,hz.meeting_iff hs k o ht.le,hz.ordinaryDiff_eq hs (by omega)]

/-- For every unflagged ordinary sample only the first meeting contributes. -/
theorem ordinary_total (μ : Measure ℝ) [IsProbabilityMeasure μ] (hc : Inside t₀ g c)
    (hs : ∀ a, Update a σ) (k : ℕ) (I : Set ℝ) :
    total μ t₀ k I .ordinary g c (actual t₀ σ) =
      (ordinaryEvent k g c I).indicator (fun _ => (1:ℝ≥0∞)) σ := by
  rw [total,← sum_sources hc]
  simp only [Reports.payoff]
  by_cases hh : σ ∈ ordinaryEvent k g c I
  · rw [indicator_of_mem hh]
    obtain ⟨⟨o,ho,hm⟩,hi⟩ := hh
    have ho' := (mem_sources hc).mpr ho
    rw [Finset.sum_eq_single_of_mem o ho']
    · rw [indicator_of_mem ((selection_iff hc hs k I ho').mpr ⟨hm,hi⟩)]
    · intro a ha hne
      refine indicator_of_notMem ?_ _
      intro h
      exact hne (((selection_iff hc hs k I ha).mp h).1.unique hm)
  · rw [indicator_of_notMem hh]
    refine Finset.sum_eq_zero fun a ha => indicator_of_notMem ?_ _
    intro h
    obtain ⟨hm,hi⟩ := (selection_iff hc hs k I ha).mp h
    exact hh ⟨⟨a,(mem_sources hc).mp ha,hm⟩,hi⟩


theorem ordinary_density (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (k : ℕ)
    (hi : MeasurableSet I) (hc : Inside t₀ g c) (ht : Measurable T) :
    (∫⁻ σ in ordinaryEvent k g c I, T (report t₀ g c σ) ∂(ν : Measure State)) =
      ∫⁻ y, T y * score μ t₀ k I .ordinary g c y ∂reference μ (pinnedLaw ν) t₀ (g.box c) := by
  rw [← actual_density hμ hν hv hlim k hi .ordinary hc ht,
    ← lintegral_indicator (measurableSet_ordinaryEvent k g c hi)]
  refine lintegral_congr_ae ?_
  filter_upwards [hν.localRule] with σ hs
  rw [ordinary_total μ hc hs]
  by_cases he : σ ∈ ordinaryEvent k g c I
  · rw [indicator_of_mem he,indicator_of_mem he,mul_one]
  · rw [indicator_of_notMem he,indicator_of_notMem he,mul_zero]

end LPP.ReportLaw

