module

public import Mathlib.MeasureTheory.Integral.Layercake
public import Mathlib.MeasureTheory.Measure.Real
import Mathlib.Tactic.Linarith

/-! # Comparing a conditional mean through upper tails, p. 81 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Record

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ}

private theorem layer_pos (hx : Integrable X P) :
    ENNReal.ofReal (∫ ω, (X ω)⁺ ∂P) = ∫⁻ t in Ioi (0:ℝ), P {ω | t < X ω} := by
  have hi : Integrable (fun ω => (X ω)⁺) P := hx.pos_part
  have hn : 0 ≤ᵐ[P] (fun ω => (X ω)⁺) := ae_of_all _ fun _ => posPart_nonneg _
  rw [ofReal_integral_eq_lintegral_ofReal hi hn,
    lintegral_eq_lintegral_meas_lt P hn hi.aemeasurable]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
  have ht' : 0 < t := ht
  simp only [posPart_def, lt_max_iff,not_lt.mpr ht'.le,or_false]

private theorem layer_neg (hx : Integrable X P) :
    ENNReal.ofReal (∫ ω, (X ω)⁻ ∂P) = ∫⁻ t in Ioi (0:ℝ), P {ω | X ω ≤ -t} := by
  have hi : Integrable (fun ω => (X ω)⁻) P := hx.neg_part
  have hn : 0 ≤ᵐ[P] (fun ω => (X ω)⁻) := ae_of_all _ fun _ => negPart_nonneg _
  rw [ofReal_integral_eq_lintegral_ofReal hi hn,
    lintegral_eq_lintegral_meas_le P hn hi.aemeasurable]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
  have ht' : 0 < t := ht
  simp only [negPart_def,le_max_iff,not_le.mpr ht',or_false]
  congr 1
  ext ω
  change t ≤ -X ω ↔ X ω ≤ -t
  constructor <;> intro h <;> linarith only [h]

private theorem below_tail [IsFiniteMeasure P] (hx : Integrable X P) (t : ℝ) :
    P.real {ω | X ω ≤ t} = P.real univ - P.real {ω | t < X ω} := by
  have hm : NullMeasurableSet {ω | t < X ω} P :=
    hx.aemeasurable.nullMeasurableSet_preimage measurableSet_Ioi
  rw [← measureReal_compl₀ hm]
  simp only [compl_ofPred, not_lt]

private theorem split_integral (hx : Integrable X P) :
    (∫ ω, X ω ∂P) = (∫ ω, (X ω)⁺ ∂P) - ∫ ω, (X ω)⁻ ∂P := by
  have hp : Integrable (fun ω => (X ω)⁺) P := hx.pos_part
  have hn : Integrable (fun ω => (X ω)⁻) P := hx.neg_part
  rw [← integral_sub hp hn]
  simp only [posPart_sub_negPart]

/-- Dominance of the upper tails on E controls the conditional mean.
The comparison also covers null events and integrable signed scores. -/
theorem mean_order [IsProbabilityMeasure P] {E : Set Ω} (hE : MeasurableSet E)
    (hx : Integrable X P) (hy : Integrable Y P)
    (h : ∀ t : ℝ, P.real E * P.real {ω | t < Y ω} ≤ P.real (E ∩ {ω | t < X ω})) :
    P.real E * (∫ ω, Y ω ∂P) ≤ ∫ ω in E, X ω ∂P := by
  have hi : Integrable X (P.restrict E) := hx.integrableOn
  have h₁ (t : ℝ) :
      P.real E * P.real {ω | t < Y ω} ≤ (P.restrict E).real {ω | t < X ω} := by
    rw [measureReal_restrict_apply' hE,inter_comm]
    exact h t
  have h₂ (t : ℝ) :
      (P.restrict E).real {ω | X ω ≤ t} ≤ P.real E * P.real {ω | Y ω ≤ t} := by
    rw [below_tail hi,below_tail hy,measureReal_restrict_apply' hE,univ_inter,probReal_univ]
    linarith only [h₁ t]
  rw [split_integral hy,split_integral hi,mul_sub]
  apply sub_le_sub
  · apply (ENNReal.ofReal_le_ofReal_iff (integral_nonneg fun _ => posPart_nonneg _)).mp
    rw [ENNReal.ofReal_mul measureReal_nonneg,layer_pos hy,layer_pos hi,
      ofReal_measureReal,← lintegral_const_mul' _ _ (measure_ne_top P E)]
    refine lintegral_mono fun t => ?_
    have ht := ENNReal.ofReal_le_ofReal (h₁ t)
    rw [ENNReal.ofReal_mul measureReal_nonneg,ofReal_measureReal,ofReal_measureReal,
      ofReal_measureReal] at ht
    exact ht
  · apply (ENNReal.ofReal_le_ofReal_iff (mul_nonneg measureReal_nonneg
      (integral_nonneg fun _ => negPart_nonneg _))).mp
    rw [ENNReal.ofReal_mul measureReal_nonneg,layer_neg hi,layer_neg hy,
      ofReal_measureReal,← lintegral_const_mul' _ _ (measure_ne_top P E)]
    refine lintegral_mono fun t => ?_
    have ht := ENNReal.ofReal_le_ofReal (h₂ (-t))
    rw [ENNReal.ofReal_mul measureReal_nonneg,ofReal_measureReal,ofReal_measureReal,
      ofReal_measureReal] at ht
    exact ht

end LPP.Record
