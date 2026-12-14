module

public import LPP.Old.Test
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Passing the realization test in both experiments, p. 119 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Old
open Profile Stationary ReportGrid ReportLaw ReportAges Ancestors
open Reports ReportMarks
open SeparationLaw (Source Sample point)
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {g : Grid} {c : Cell} {I : Set ℝ} {A : Conditions} {t₀ : ℤ}
    {k : ℕ} {v : ℝ}

theorem positive_terms (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
    (hi : MeasurableSet I) (hc : Inside t₀ g c) (ha : Local t₀ A) (k : ℕ) (x : Experiment) :
    ∀ᵐ σ ∂(ν : Measure State), ∀ o ∈ g.sites c, actual t₀ σ ∈ A x o →
      0 < Reports.payoff μ t₀ k I x o (actual t₀ σ) →
      report t₀ g c σ ∈ Test μ t₀ k I g c A := by
  refine ae_all_iff.mpr fun o => ae_all_iff.mpr fun ho => ?_
  filter_upwards [positive_actual hν hv hlim g c (measurable_term hμ hi ha k x o)
    (term_eq μ ha (hc o ho) k I x)] with σ hs hp he
  exact test_of_term ho (hs (by rwa [term,indicator_of_mem hp]))

theorem ordinary_pass (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
    (hi : MeasurableSet I) (hc : Inside t₀ g c) (ha : Local t₀ A) (k : ℕ) :
    ∀ᵐ σ ∂(ν : Measure State), ∀ o : Source, point o ∈ g.sites c →
      SeparationLaw.meeting k o σ → H 0 σ 0 - H 0 σ k ∈ I →
      actual t₀ σ ∈ A .ordinary (point o) → report t₀ g c σ ∈ Test μ t₀ k I g c A := by
  filter_upwards [positive_terms hμ hν hv hlim hi hc ha k .ordinary,hν.localRule]
    with σ hp hs o ho hm hb he
  have ht := (selection_iff hc hs k I ((mem_sources hc).mpr ho)).mpr ⟨hm,hb⟩
  apply hp _ ho he
  rw [Reports.payoff,indicator_of_mem ht]
  exact zero_lt_one

theorem displaced_pass (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
    (hi : MeasurableSet I) (hc : Inside t₀ g c) (ha : Local t₀ A) (k : ℕ) :
    ∀ᵐ r ∂SeparationLaw.displaced μ ν k, point r.1 ∈ g.sites c →
      SeparationLaw.observed μ r 0 - SeparationLaw.observed μ r k ∈ I →
      actual t₀ r.2 ∈ A .displaced (point r.1) → report t₀ g c r.2 ∈ Test μ t₀ k I g c A := by
  have ht := positive_terms hμ hν hv hlim hi hc ha k .displaced
  filter_upwards [SeparationLaw.transfer_ae μ ν k (ht.and hν.localRule),
    SeparationLaw.ae_success μ ν k,weight_positive hμ ν k] with r hp hs hw ho hb he
  apply hp.1 _ ho he
  have hz : Represents t₀ r.2 (actual t₀ r.2) := represents_actual ..
  rw [Reports.payoff,hz.sourcePayoff_eq hp.2 μ k (source_layer hc ((mem_sources hc).mpr ho)) I]
  rw [indicator_of_mem (show r.2 ∈ {s | SeparationLaw.success μ k r.1 s ∧
    SeparationLaw.output μ r.1 s 0 - SeparationLaw.output μ r.1 s k ∈ I} from ⟨hs,hb⟩)]
  exact hw

end LPP.Old
