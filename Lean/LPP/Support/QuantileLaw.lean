module

public import LPP.Support.Quantile
public import LPP.Support.GaussianBasic

/-!
# Transport of the Gaussian product to the original weights, p. 63

The logarithm of the normal CDF has the negative exponential law.
Consequently the transformed maximum has exactly the prescribed law,
also when the dimension is zero.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology

namespace LPP.Support
open LowerTail

theorem exists_gaussianLog {u : ℝ} (hu : u < 0) :
    ∃ x, gaussianCdf x = Real.exp u ∧ gaussianLog x = u := by
  obtain ⟨a,ha⟩ := ((tendsto_cdf_atBot (gaussianReal 0 1)).eventually
    (Iio_mem_nhds (Real.exp_pos u))).exists
  obtain ⟨b,hb⟩ := ((tendsto_cdf_atTop (gaussianReal 0 1)).eventually
    (Ioi_mem_nhds (Real.exp_lt_one_iff.mpr hu))).exists
  obtain ⟨z,hz⟩ := intermediate_value_univ a b continuous_gaussianCdf
    (show Real.exp u ∈ Icc (gaussianCdf a) (gaussianCdf b) from
      ⟨(show gaussianCdf a < Real.exp u from ha).le,(show Real.exp u < gaussianCdf b from hb).le⟩)
  exact ⟨z,hz,by rw [gaussianLog,hz,Real.log_exp]⟩

theorem gaussianLog_preserving :
    MeasurePreserving gaussianLog (gaussianReal 0 1) ConditionB.negExp := by
  have hm := differentiable_gaussianLog.continuous.measurable
  refine ⟨hm,Measure.ext_of_Iic _ _ ?_⟩
  intro u
  rw [Measure.map_apply hm measurableSet_Iic]
  rcases lt_or_ge u 0 with hu | hu
  · obtain ⟨x,hx,hx'⟩ := exists_gaussianLog hu
    have he : gaussianLog ⁻¹' Iic u = Iic x := by
      ext z
      rw [mem_preimage,mem_Iic,mem_Iic,← hx',strictMono_gaussianLog.le_iff_le]
    rw [he,← ofReal_cdf,ConditionB.negExp_Iic hu.le]
    exact congrArg ENNReal.ofReal hx
  · have he : gaussianLog ⁻¹' Iic u = univ :=
      eq_univ_of_forall fun z => (gaussianLog_neg z).le.trans hu
    rw [he,measure_univ]
    symm
    exact le_antisymm (prob_le_one) (by
      have h := measure_mono (μ := ConditionB.negExp) (Iic_subset_Iic.mpr hu)
      simpa only [ConditionB.negExp_Iic le_rfl,Real.exp_zero,ENNReal.ofReal_one] using h)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)

theorem gaussianQuantile_preserving :
    MeasurePreserving (fun z => hμ.logQuantile (gaussianLog z)) (gaussianReal 0 1) μ :=
  (show MeasurePreserving hμ.logQuantile ConditionB.negExp μ from
    ⟨hμ.measurable_logQuantile,hμ.map_logQuantile⟩).comp gaussianLog_preserving

theorem gaussianQuantile_pi_preserving (α : Type*) [Fintype α] :
    MeasurePreserving (fun x : α → ℝ => fun i => hμ.logQuantile (gaussianLog (x i)))
      (Measure.pi fun _ : α => gaussianReal 0 1) (Measure.pi fun _ : α => μ) :=
  measurePreserving_pi _ _ (f := fun _ z => hμ.logQuantile (gaussianLog z))
    (fun _ => gaussianQuantile_preserving hμ)

variable {n : ℕ} {ι : Type*} [Fintype ι] [Nonempty ι]

theorem quantileMax_map (a : ι → Fin n → ℝ) (b : ι → ℝ) :
    (Measure.pi (fun _ : Fin n => gaussianReal 0 1)).map (quantileMax hμ gaussianLog a b) =
      (Measure.pi (fun _ : Fin n => μ)).map (affineMax a b) := by
  have h := gaussianQuantile_pi_preserving hμ (Fin n)
  exact (Measure.map_map (continuous_affineMax a b).measurable h.measurable).symm.trans
    (congrArg (fun ρ => Measure.map (affineMax a b) ρ) h.map_eq)

end LPP.Support
