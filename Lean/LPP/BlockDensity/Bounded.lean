module

public import LPP.BlockDensity.Sites
import Mathlib.MeasureTheory.Measure.Decomposition.RadonNikodym

/-! # A bounded version of the density of the site sum -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.BlockDensity

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {k : ℕ}

/-- The site sum has a Borel version of its density bounded everywhere. -/
theorem sites_bounded_density (hμ : ConditionB μ) (hk : Regular μ k)
    {u : Fin k → Site} (hu : Function.Injective u) :
    ∃ f : ℝ → ℝ≥0∞, Measurable f ∧ (∀ x, f x ≤ ENNReal.ofReal (bound μ k)) ∧
      (iid μ).map (fun ω => ∑ i, ω (u i)) = volume.withDensity f := by
  let ν := (iid μ).map (fun ω => ∑ i, ω (u i))
  let C := ENNReal.ofReal (bound μ k)
  have hm : Measurable (fun ω : Site → ℝ => ∑ i, ω (u i)) := by fun_prop
  have h (E : Set ℝ) : ν E ≤ C * volume E := by
    refine (measure_mono (μ := ν) (subset_toMeasurable volume E)).trans ?_
    unfold ν
    rw [Measure.map_apply hm (measurableSet_toMeasurable ..)]
    have hs := sites_density hμ hk hu 0 (measurableSet_toMeasurable volume E)
    simp only [add_zero,measure_toMeasurable] at hs
    exact hs
  have hac : ν ≪ volume := by
    intro E hE
    exact nonpos_iff_eq_zero.mp ((h E).trans (by simp [hE]))
  have hd : ν.rnDeriv volume ≤ᵐ[volume] fun _ => C := by
    refine ae_le_of_forall_setLIntegral_le_of_sigmaFinite
      (ν.measurable_rnDeriv volume) fun E _ _ => ?_
    rw [setLIntegral_const]
    exact (Measure.setLIntegral_rnDeriv_le E).trans (h E)
  refine ⟨fun x => min (ν.rnDeriv volume x) C,
    (ν.measurable_rnDeriv volume).min measurable_const,fun _ => min_le_right ..,?_⟩
  refine (Measure.withDensity_rnDeriv_eq ν volume hac).symm.trans (withDensity_congr_ae ?_)
  filter_upwards [hd] with x hx using (min_eq_left hx).symm

/-- A single block size and density bound suffice for every injection
of sites, with no geometric restriction. -/
theorem exists_bounded_density (hμ : ConditionB μ) :
    ∃ k : ℕ, 2 ≤ k ∧ ∃ C : ℝ, 0 < C ∧ ∀ u : Fin k → Site, Function.Injective u →
      ∃ f : ℝ → ℝ≥0∞, Measurable f ∧ (∀ x, f x ≤ ENNReal.ofReal C) ∧
        (iid μ).map (fun ω => ∑ i, ω (u i)) = volume.withDensity f := by
  obtain ⟨k,hk⟩ := exists_regular hμ
  exact ⟨k,hk.1,bound μ k,bound_pos hμ k,fun _ hu => sites_bounded_density hμ hk hu⟩

end LPP.BlockDensity
