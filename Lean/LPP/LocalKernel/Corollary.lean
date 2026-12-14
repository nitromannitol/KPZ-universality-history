module

public import LPP.LocalKernel.Scaled
public import LPP.LocalKernel.Conditional
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Corollary 7.3, conditional density for an inner optimizer, pp. 94–95 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.LocalKernel
open Layer Priced BlockDensity Shape LowerTail Directional Contact Slab
open scoped Classical


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R D δ : ℝ}

theorem undo_scale {C A : ℝ} (hC : 0 ≤ C) (hA : 0 < A) {P : Set ℝ → ℝ≥0∞}
    (h : ∀ {E : Set ℝ}, MeasurableSet E →
      P ((fun y => y/A) ⁻¹' E) ≤ ENNReal.ofReal C * volume E)
    {E : Set ℝ} (hE : MeasurableSet E) :
    P E ≤ ENNReal.ofReal (C/A) * volume E := by
  have hh := h (E:=(fun z => A*z) ⁻¹' E) (hE.preimage (measurable_const.mul measurable_id :
    Measurable (fun z : ℝ => A*z)))
  have he : (fun y => y/A) ⁻¹' ((fun z => A*z) ⁻¹' E) = E := by
    ext y
    simp only [mem_preimage,mul_div_cancel₀ _ hA.ne']
  rw [he,Real.volume_preimage_mul_left hA.ne',abs_of_pos (inv_pos.mpr hA),← mul_assoc,
    ← ENNReal.ofReal_mul hC,← div_eq_mul_inv] at hh
  exact hh

/-- Equation (7.9). The price lists may be arbitrary measurable functions
of the exterior. The conditional bound is valid for every Borel set,
including sets of infinite volume. -/
theorem corollary_7_3 (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hR : 2 ≤ R) (hδ : 0 < δ) (hD : δ < D) :
    ∃ (C : ℝ) (T₀ : ℤ), 0 < C ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {s₀ s t : ℤ} {c₀ : ℝ} {X : ArrayEnv → Prices},
      let v := fraction (ρ μ p)
      let W := (width μ p hT:ℝ)
      let U := tube v c₀ W D
      let V := tube v c₀ W (D-δ)
      Measurable X →
      (∀ ω η, (∀ a, a ∉ U ∩ layers s t → ω a = η a) → X ω = X η) →
      (∀ ω, (X ω).InWindow v c₀ W R s₀ T s t) →
      (T:ℝ)/R ≤ (t:ℝ)-s → ∀ {E : Set ℝ}, MeasurableSet E →
      (iid μ)⁻[{ω | ω ∈ InnerHit (X ω) s t U V (Shape.slope μ p) (price μ p) E}.indicator
        (1 : ArrayEnv → ℝ≥0∞) | outsideField (U ∩ layers s t)] ≤ᵐ[iid μ]
        fun _ => ENNReal.ofReal (C / costScale μ p hT) * volume E := by
  obtain ⟨C,T₀,hC,hT₀,h⟩ := scaled_density hμ hp₀ hI hα hB hR hδ hD
  refine ⟨C,T₀,hC,hT₀,?_⟩
  intro p hp T hT ht hr s₀ s t c₀ X v W U V hm he hw hg E hE
  refine inner_conditional hm he hE ?_
  intro ω
  refine undo_scale (P:=fun F => iid μ (InnerHit (X ω) s t U V
    (Shape.slope μ p) (price μ p) F)) hC.le (costScale_pos hμ (hp₀.trans_le hp.1) hT)
    (fun {_} hf => h p hp hT ht hr (hw ω) hg hf) hE

end LPP.LocalKernel
