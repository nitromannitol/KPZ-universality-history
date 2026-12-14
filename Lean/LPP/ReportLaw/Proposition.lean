module

public import LPP.ReportLaw.Cells

/-! # Integration of a test on all unflagged reports, p. 114 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.ReportLaw
open Profile Stationary ReportMarks ReportGrid Reports
open SeparationLaw (Source Sample point)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {v ℓ : ℝ} {t₀ : ℤ} {g : Grid} {S : Finset Cell} {T : Cell → ℤ → Data → ℝ≥0∞}

/-- A test of the state may be specified by its values at each possible
unflagged report. The integrals on the right use counting measure in both
discrete coordinates. -/
theorem ordinary_cells (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (k : ℕ)
    (hℓ : 0 < ℓ) (hg : g.Valid) (hc : ∀ c ∈ S, Inside t₀ g c)
    (ht : ∀ c ∈ S, ∀ j, Measurable (T c j))
    (R : State → ℝ≥0∞)
    (hr : ∀ σ, ∀ o : Source, SeparationLaw.meeting k o σ → g.locate (point o) ∈ S →
      R σ = T (g.locate (point o)) (index ℓ (H 0 σ 0 - H 0 σ k))
        (report t₀ g (g.locate (point o)) σ)) :
    (∫⁻ σ in ordinaryKept k g S, R σ ∂(ν : Measure State)) =
      ∑ c ∈ S, ∑' j, ∫⁻ y, T c j y * score μ t₀ k (bin ℓ j) .ordinary g c y
        ∂reference μ (pinnedLaw ν) t₀ (g.box c) := by
  rw [ordinaryKept_eq hg,lintegral_biUnion_finset (ordinary_disjoint hg k S)
    (fun _ _ => measurableSet_ordinaryEvent _ _ _ MeasurableSet.univ)]
  refine Finset.sum_congr rfl fun c h => ?_
  rw [← ordinary_bins hμ hν hv hlim k hℓ (hc c h) (ht c h)]
  refine lintegral_congr_ae ?_
  filter_upwards [ae_restrict_mem (measurableSet_ordinaryEvent k g c MeasurableSet.univ)]
    with σ he
  obtain ⟨⟨o,ho,hm⟩,_⟩ := he
  have hx := g.mem_cell.mp (hg.mem_sites.mp ho)
  simpa only [hx] using hr σ o hm (by rwa [hx])


theorem displaced_cells (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (k : ℕ)
    (hℓ : 0 < ℓ) (hg : g.Valid) (hc : ∀ c ∈ S, Inside t₀ g c)
    (ht : ∀ c ∈ S, ∀ j, Measurable (T c j))
    (R : Sample → ℝ≥0∞)
    (hr : ∀ r : Sample, g.locate (point r.1) ∈ S →
      R r = T (g.locate (point r.1))
        (index ℓ (SeparationLaw.observed μ r 0 - SeparationLaw.observed μ r k))
        (report t₀ g (g.locate (point r.1)) r.2)) :
    (∫⁻ r in displacedKept g S, R r ∂SeparationLaw.displaced μ ν k) =
      ∑ c ∈ S, ∑' j, ∫⁻ y, T c j y * score μ t₀ k (bin ℓ j) .displaced g c y
        ∂reference μ (pinnedLaw ν) t₀ (g.box c) := by
  rw [displacedKept_eq μ hg k,lintegral_biUnion_finset (displaced_disjoint μ hg k S)
    (fun _ _ => measurableSet_displacedEvent _ _ _ _ MeasurableSet.univ)]
  refine Finset.sum_congr rfl fun c h => ?_
  rw [← displaced_bins hμ hν hv hlim k hℓ (hc c h) (ht c h)]
  refine lintegral_congr_ae ?_
  filter_upwards [ae_restrict_mem (measurableSet_displacedEvent μ k g c MeasurableSet.univ)]
    with r he
  have hx := g.mem_cell.mp (hg.mem_sites.mp he.1)
  simpa only [hx] using hr r (by rwa [hx])

end LPP.ReportLaw

