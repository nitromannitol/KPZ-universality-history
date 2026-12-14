module

public import LPP.Priced.Lower
public import Mathlib.MeasureTheory.Measure.Decomposition.RadonNikodym
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Pointwise upper and almost everywhere lower density bounds, Lemma 7.2 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Priced
open LowerTail
open scoped Classical


variable {ν : Measure ℝ} [IsFiniteMeasure ν] {C c : ℝ} {f : ℝ → ℝ≥0∞} {E : Set ℝ}

/-- The clipped Radon–Nikodym derivative is bounded at *all* points. -/
def density (ν : Measure ℝ) (C : ℝ) (x : ℝ) : ℝ≥0∞ :=
  min (ν.rnDeriv volume x) (ENNReal.ofReal C)

theorem density_bounded (h : ν ≤ ENNReal.ofReal C • (volume : Measure ℝ)) :
    Measurable (density ν C) ∧ (∀ x, density ν C x ≤ ENNReal.ofReal C) ∧
    ν = volume.withDensity (density ν C) := by
  have hac : ν ≪ volume := by
    intro E hE
    exact nonpos_iff_eq_zero.mp ((h E).trans (by simp [hE]))
  have hd : ν.rnDeriv volume ≤ᵐ[volume] fun _ => ENNReal.ofReal C := by
    refine ae_le_of_forall_setLIntegral_le_of_sigmaFinite
      (ν.measurable_rnDeriv volume) fun E _ _ => ?_
    rw [setLIntegral_const]
    exact (Measure.setLIntegral_rnDeriv_le E).trans (h E)
  refine ⟨(ν.measurable_rnDeriv volume).min measurable_const,fun _ => min_le_right ..,?_⟩
  refine (Measure.withDensity_rnDeriv_eq ν volume hac).symm.trans (withDensity_congr_ae ?_)
  filter_upwards [hd] with x hx using (min_eq_left hx).symm

omit [IsFiniteMeasure ν] in
/-- The lower bound holds for every version of the density. -/
theorem density_lower_ae (hE : MeasurableSet E) (he : ν = volume.withDensity f)
    (hl : ENNReal.ofReal c • (volume : Measure ℝ).restrict E ≤ ν) :
    ∀ᵐ x ∂(volume : Measure ℝ).restrict E, ENNReal.ofReal c ≤ f x := by
  have h : E.indicator (fun _ => ENNReal.ofReal c) ≤ᵐ[volume] f := by
    refine ae_le_of_forall_setLIntegral_le_of_sigmaFinite (measurable_const.indicator hE)
      fun S hS _ => ?_
    rw [lintegral_indicator hE,Measure.restrict_restrict hE,setLIntegral_const,
      ← withDensity_apply f hS,← he,inter_comm]
    have h₁ := hl S
    rwa [smul_apply,smul_eq_mul,Measure.restrict_apply hS] at h₁
  rw [ae_restrict_iff' hE]
  filter_upwards [h] with x hx hx'
  rwa [Set.indicator_of_mem hx'] at hx

end LPP.Priced
