module

public import LPP.LocalKernel.BarrierPath
public import LPP.Layer.Track
public import LPP.Directional.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Transferring stationary ray estimates to the unconditioned block -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.LocalKernel
open Layer Stationary Directional Contact LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p D δ Z M : ℝ}
    {ν : ProbabilityMeasure State} {h u T : ℤ} {hT : 0 < T}

/-- The comparison field is used only to estimate the probability.
The event on the left is a function of the original weights. -/
theorem bad_transfer (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hW : 0 < (width μ p hT:ℝ)) (hZ : Z+1 ≤ δ*width μ p hT/2)
    (htr : ∀ a : Site, (ν : Measure State).real
      {s | ¬ Tracks s a h (fraction (ρ μ p)) Z} ≤ M)
    (u : ℤ) (c₀ D : ℝ) :
    (iid μ).real (Bad μ p hT c₀ D δ u h) ≤ 2*M := by
  let v := fraction (ρ μ p)
  let E (σ : ℝ) := {s : State | ¬ Tracks s
    (barrierSite σ v c₀ (width μ p hT) D δ (u+h)) h v Z}
  have hp := (iid_halfTurn μ 0).comp (hν.weights_preserving rfl)
  rw [← hp.measureReal_preimage (measurableSet_bad ..).nullMeasurableSet,two_mul]
  have he (σ : ℝ) : (ν : Measure State).real (E σ) ≤ M := htr _
  refine le_trans ?_ ((measureReal_union_le _ _).trans (add_le_add (he 1) (he (-1))))
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  apply measure_mono_ae
  filter_upwards [hν.localRule,hp.quasiMeasurePreserving.ae (ae_unique_geodesic hμ)] with s hs hu
  intro hb
  by_contra hf
  obtain ⟨hl,hr⟩ := not_or.mp hf
  refine not_bad_of_tracks hs hu hW hZ ?_ hb
  intro σ hσ
  rcases (abs_eq (by norm_num : (0:ℝ) ≤ 1)).mp hσ with rfl | rfl
  · exact not_not.mp hl
  · exact not_not.mp hr

theorem bad_stretched (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ F c χ : ℝ, 0 < F ∧ 0 < c ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), ∀ {h : ℤ} (hh : 0 < h),
      ∀ {δ z : ℝ}, 1 ≤ z → z*width μ p hh + 1 ≤ δ*width μ p hT/2 →
      ∀ (u : ℤ) (c₀ D : ℝ),
        (iid μ).real (Bad μ p hT c₀ D δ u h) ≤ F*Real.exp (-c*z^χ) := by
  obtain ⟨C,hC,hfield⟩ := directional_field hμ hp₀ hI
  obtain ⟨F,c,χ,hF,hc,hχ,ht⟩ := track_tail hμ hp₀ hI hC
  refine ⟨2*F,c,χ,by positivity,hc,hχ,?_⟩
  intro p hp T hT h hh δ z hz he u c₀ D
  obtain ⟨ν,_,hν,_,_,_,hd,_,_,hmax⟩ := hfield p hp
  have hW : 0 < (width μ p hT:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  rw [mul_assoc]
  exact bad_transfer hμ hν hW he (fun a => ht p hp hν hd hmax hh a z hz) u c₀ D

end LPP.LocalKernel
