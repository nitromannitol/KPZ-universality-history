module

public import LPP.Profile.AverageTk
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Cancellation under a measure-preserving exchange, p. 80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Record
open Profile

variable {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    {P : Measure Ω} {Q : Measure Ω'} {X : Ω → ℝ} {M : ℝ}

/-- Transport a numerical observable without needing an inverse map. -/
theorem integral_preserved {f : Ω → Ω'} (hf : MeasurePreserving f P Q)
    {Y : Ω' → ℝ} (hy : Measurable Y) :
    (∫ ω, Y (f ω) ∂P) = ∫ z, Y z ∂Q := by
  have h := integral_map_of_stronglyMeasurable (μ := P) hf.measurable hy.stronglyMeasurable
  rw [hf.map_eq] at h
  exact h.symm

variable [IsProbabilityMeasure P]

private theorem restricted_mean (hm : Measurable X) (hi : Integrable (fun ω => X ω ^ 2) P)
    {E : Set Ω} (hE : MeasurableSet E) :
    |∫ ω, E.indicator X ω ∂P| ≤ Real.sqrt (∫ ω, X ω ^ 2 ∂P) * Real.sqrt (P.real E) := by
  let Y := E.indicator (fun _ => (1:ℝ))
  have hy : MemLp Y 2 P := (memLp_const 1).indicator hE.nullMeasurableSet
  have hx := (memLp_two_iff_integrable_sq hm.aestronglyMeasurable).mpr hi
  have he : (fun ω => X ω * Y ω) = E.indicator X := by
    funext ω
    by_cases hw : ω ∈ E <;> simp [Y,hw]
  have h₂ : (fun ω => Y ω ^ 2) = E.indicator (fun _ => (1:ℝ)) := by
    funext ω
    by_cases hw : ω ∈ E <;> simp [Y,hw]
  have h := abs_integral_mul_le_sqrt_sq hx hy
  rw [he,h₂,integral_indicator_const 1 hE,smul_eq_mul,mul_one] at h
  exact h

/-- On the good event, changing one sample to its exchanged version
reverses the sign. Both exceptional integrals have a common L² bound. -/
theorem exchange_mean_bound (hm : Measurable X) (hi : Integrable (fun ω => X ω ^ 2) P)
    {τ : Ω → Ω} (hτ : MeasurePreserving τ P P) :
    |∫ ω, X ω ∂P| ≤ Real.sqrt (∫ ω, X ω ^ 2 ∂P) *
      Real.sqrt (P.real {ω | X ω ≠ -X (τ ω)}) := by
  let E := {ω | X ω ≠ -X (τ ω)}
  have hE : MeasurableSet E := (measurableSet_eq_fun hm (hm.comp hτ.measurable).neg).compl
  have h₁ := restricted_mean hm hi hE
  have h₂ := restricted_mean (hm.comp hτ.measurable)
    (hτ.integrable_comp_of_integrable hi) hE
  have hx : Integrable X P :=
    ((memLp_two_iff_integrable_sq hm.aestronglyMeasurable).mpr hi).integrable (by norm_num)
  have hx' : Integrable (X ∘ τ) P := hτ.integrable_comp_of_integrable hx
  have he : E.indicator X + E.indicator (X ∘ τ) = X + X ∘ τ := by
    funext ω
    by_cases hw : X ω = -X (τ ω)
    · simp [E,hw]
    · simp [E,hw]
  have hsum := (abs_add_le _ _).trans (add_le_add h₁ h₂)
  rw [← integral_add (hx.indicator hE) (hx'.indicator hE)] at hsum
  change |∫ ω, (E.indicator X + E.indicator (X ∘ τ)) ω ∂P| ≤ _ at hsum
  rw [he,Pi.add_def,integral_add hx hx'] at hsum
  simp only [Function.comp_def] at hsum
  rw [integral_preserved hτ hm,integral_preserved hτ (hm.pow_const 2),← two_mul,
    abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)] at hsum
  exact le_of_mul_le_mul_left (hsum.trans_eq (two_mul _).symm) (by norm_num : (0:ℝ)<2)

end LPP.Record
