module

public import LPP.StripLaw.Resample
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Joint weak limits of the finite family of resampled fields, p. 149 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.StripLaw

open Landscape TightGrid LimitCut

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b h r y : ℝ}
  {N : ℕ} {S : Finset ℝ}

variable {ν : ProbabilityMeasure Landscape.Field} {k : ℕ → ℕ}

theorem tight_of_limit {P : ℕ → ProbabilityMeasure Landscape.Field}
    (ht : Tendsto P atTop (𝓝 ν)) (ε : ℝ≥0∞) (hε : 0 < ε) :
    ∃ K : Set Landscape.Field, IsCompact K ∧ ∀ n, (P n : Measure Landscape.Field) Kᶜ ≤ ε := by
  let : MetricSpace Landscape.Field := UniformSpace.metricSpace _
  have hc : IsCompact (closure (insert ν (range P))) := ht.isCompact_insert_range.closure
  have h := isTightMeasureSet_of_isCompact_closure hc
  obtain ⟨K,hK,h₁⟩ := isTightMeasureSet_iff_exists_isCompact_measure_compl_le.mp h ε hε
  exact ⟨K,hK,fun n => h₁ _ ⟨P n,Or.inr ⟨n,rfl⟩,rfl⟩⟩

theorem subsequence (hν : Tendsto (fun n => fieldLaw μ v α β d b (k n)) atTop (𝓝 ν))
    (h r : ℝ) (S : Finset ℝ) :
    ∃ (Q : ProbabilityMeasure (Family S)) (j : ℕ → ℕ), StrictMono j ∧
      Tendsto (fun n => joint μ (k (j n)) v α β d b h r S) atTop (𝓝 Q) := by
  refine AhlbergHoffman.WeakLimit.exists_subseq_tendsto_pi (ι:=Option ↥S)
    (E:=fun _ => Landscape.Field) (fun n => joint μ (k n) v α β d b h r S) ?_
  intro i ε hε
  obtain ⟨K,hK,h₀⟩ := tight_of_limit hν ε hε
  refine ⟨K,hK,fun n => ?_⟩
  have ht := h₀ n
  rw [← marginal μ (k n) v α β d b h r i,ProbabilityMeasure.toMeasure_map,
    Measure.map_apply (measurable_pi_apply i) hK.measurableSet.compl] at ht
  exact ht

theorem marginal_limit {Q : ProbabilityMeasure (Family S)}
    (hν : Tendsto (fun n => fieldLaw μ v α β d b (k n)) atTop (𝓝 ν))
    (hQ : Tendsto (fun n => joint μ (k n) v α β d b h r S) atTop (𝓝 Q))
    (i : Option ↥S) : Q.map (fun M => M i) = ν := by
  have ht := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hQ (continuous_apply i)
  simp_rw [marginal] at ht
  exact tendsto_nhds_unique ht hν

end LPP.StripLaw
