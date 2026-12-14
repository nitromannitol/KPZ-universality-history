module

public import Mathlib.MeasureTheory.Integral.Layercake
public import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
public import Mathlib.MeasureTheory.Measure.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Integrating exponential tails for a finite, unnormalized measure -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.RecoveryError

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsFiniteMeasure P]
    {f : Ω → ℝ} {b c a : ℝ}

theorem exponential_mean (hf : Measurable f) (hn : ∀ ω, 0 ≤ f ω) (ha : 0 ≤ a)
    (ht : ∀ t : ℝ, 0 ≤ t → P.real {ω | t < f ω} ≤ a*Real.exp (-t)) :
    Integrable f P ∧ (∫ ω, f ω ∂P) ≤ a := by
  have hnn : 0 ≤ᵐ[P] f := ae_of_all _ hn
  have hi : Integrable (fun t => a*Real.exp (-t)) (volume.restrict (Ioi (0:ℝ))) :=
    (integrableOn_exp_neg_Ioi 0).const_mul a
  have h : (∫⁻ ω, ENNReal.ofReal (f ω) ∂P) ≤ ENNReal.ofReal a := by
    rw [lintegral_eq_lintegral_meas_lt P hnn hf.aemeasurable]
    calc
      _ ≤ ∫⁻ t in Ioi (0:ℝ), ENNReal.ofReal (a*Real.exp (-t)) := by
        refine lintegral_mono_ae ?_
        filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht'
        exact (ofReal_measureReal (measure_ne_top _ _)).symm.le.trans
          (ENNReal.ofReal_le_ofReal (ht t (le_of_lt ht')))
      _ = _ := by
        rw [← ofReal_integral_eq_lintegral_ofReal hi
          (ae_of_all _ fun t => mul_nonneg ha (Real.exp_pos _).le),
          integral_const_mul,integral_exp_neg_Ioi_zero,mul_one]
  refine ⟨⟨hf.aestronglyMeasurable, (hasFiniteIntegral_iff_ofReal hnn).mpr
    (h.trans_lt ENNReal.ofReal_lt_top)⟩, ?_⟩
  rw [integral_eq_lintegral_of_nonneg_ae hnn hf.aestronglyMeasurable]
  exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top h).trans_eq (ENNReal.toReal_ofReal ha)

/-- Integrate above a deterministic threshold b only. The price of the
part below is b times the total mass of the measure. -/
theorem shifted_mean (hf : Measurable f) (hn : ∀ ω, 0 ≤ f ω) (ha : 0 ≤ a) (hc : 0 < c)
    (ht : ∀ t : ℝ, 0 ≤ t → P.real {ω | b+c*t < f ω} ≤ a*Real.exp (-t)) :
    Integrable f P ∧ (∫ ω, f ω ∂P) ≤ P.real univ * b + c*a := by
  let z := fun ω => max ((f ω - b)/c) 0
  have hm : Measurable z := ((hf.sub_const b).div_const c).max measurable_const
  have htail (t : ℝ) (ht' : 0 ≤ t) : P.real {ω | t < z ω} ≤ a*Real.exp (-t) := by
    refine (measureReal_mono ?_ (measure_ne_top _ _)).trans (ht t ht')
    intro ω hω
    have hu := (lt_div_iff₀ hc).mp ((lt_max_iff.mp hω).resolve_right (not_lt.mpr ht'))
    change b + c*t < f ω
    linarith only [hu]
  obtain ⟨hzi,hz⟩ := exponential_mean hm (fun _ => le_max_right _ _) ha htail
  have hi : Integrable (fun ω => b+c*z ω) P := (integrable_const b).add (hzi.const_mul c)
  have hh (ω : Ω) : f ω ≤ b+c*z ω := by
    have h := (div_le_iff₀ hc).mp (show (f ω - b)/c ≤ z ω from le_max_left _ _)
    linarith only [h]
  have hfi := hi.mono' hf.aestronglyMeasurable
    (ae_of_all _ fun ω => (Real.norm_of_nonneg (hn ω)).le.trans (hh ω))
  refine ⟨hfi,(integral_mono hfi hi hh).trans ?_⟩
  rw [integral_add (integrable_const _) (hzi.const_mul c),integral_const,
    smul_eq_mul,integral_const_mul]
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_left hz hc.le)

end LPP.RecoveryError
