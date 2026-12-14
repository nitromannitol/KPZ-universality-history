module

public import LPP.SeparationLaw.Transfer
public import LPP.Ancestors.Polynomial

/-! # Age marginals of the two measures at separation, pp. 113–114 -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped ENNReal

namespace LPP.ReportAges
open Stationary Profile Directional SeparationLaw

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v : ℝ}

theorem directed (hμ : ConditionB μ) (r : Realization μ v) :
    ∀ᵐ s ∂(r.ν : Measure State), DirectedState μ r.p s := by
  refine r.law.localRule.and ((r.law.identification hμ rfl r.integrable r.label_gt
    (C := r.C) ?_).mono fun _ hs => hs.2.2)
  intro n _
  have h := r.maximal 0 (1,0) (Or.inl rfl) 1 le_rfl n
  rw [ENNReal.ofReal_one,mul_one] at h
  apply le_trans _ h
  apply eLpNorm_mono_ae (((continuous_increment ..).sub continuous_const).measurable.aestronglyMeasurable)
  refine ae_of_all _ fun s => ?_
  rw [Real.norm_eq_abs,Real.norm_eq_abs]
  refine le_trans ?_ (le_abs_self _)
  simpa [centered,Prod.smul_mk,mul_comm] using
    le_centeredMax r.p (Shape.price μ r.p) 0 (1,0)
      (show |(n:ℤ)| ≤ (n:ℤ) by simp) s

theorem tail_twoSiteLaw (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (i j : ℤ) (m : ℕ) :
    twoSiteLaw μ ν i j {x | m ≤ x.1} = remoteMass μ ν i j m := by
  let E := {x : Profile.Record | m ≤ x.1}
  have he : MeasurableSet E := measurableSet_le measurable_const measurable_fst
  let f (t : ℕ) := ageLaw μ ν i j t E
  have hf (t : ℕ) : f t = if m ≤ t then ageLaw μ ν i j t univ else 0 := by
    by_cases ht : m ≤ t
    · have ht' (x : ℤ) : tag t x ⁻¹' E = univ := by ext; simp [E,tag,ht]
      simp only [f,ageLaw,sum_apply,Measure.map_apply (Profile.measurable_tag ..) he,
        Measure.map_apply (Profile.measurable_tag ..) MeasurableSet.univ,ht',preimage_univ,ite_eq_left ht]
    · have ht' (x : ℤ) : tag t x ⁻¹' E = ∅ := by ext; simp [E,tag,ht]
      simp only [f,ageLaw,sum_apply,Measure.map_apply (Profile.measurable_tag ..) he,
        ht',measure_empty,Finset.sum_const_zero,ite_eq_right ht]
  have hg : Function.Injective (fun s : ℕ => s+m) := fun _ _ h => Nat.add_right_cancel h
  have hs : Function.support f ⊆ Set.range (fun s : ℕ => s+m) := by
    intro t ht
    have hw : m ≤ t := by
      by_contra hu
      exact ht ((hf t).trans (ite_eq_right hu))
    exact ⟨t-m,Nat.sub_add_cancel hw⟩
  rw [twoSiteLaw,Measure.sum_apply _ he,← hg.tsum_eq hs]
  exact tsum_congr fun s => (hf (s+m)).trans (ite_eq_left (Nat.le_add_left ..))

theorem displaced_age (hμ : ConditionB μ) (r : Realization μ v) (k m : ℕ) :
    displaced μ r.ν k {x | m ≤ x.1.1} = remoteMass μ r.ν 0 k m := by
  let E := {x : Source × Row | m ≤ x.1.1}
  have he : MeasurableSet E := measurableSet_le measurable_const measurable_fst.fst
  have hh := congrArg (fun η : Measure (Source × Row) => η E)
    (displaced_map hμ r.law r.interior r.limit k)
  simp only [Measure.map_apply (measurable_fst.prodMk (measurable_observed μ)) he,
    Measure.map_apply (measurable_recorded.prodMk measurable_result) he] at hh
  exact hh.trans (tail_twoSiteLaw μ r.ν 0 k m)

end LPP.ReportAges
