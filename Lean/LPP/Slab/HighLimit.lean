module

public import LPP.Slab.EndpointSupport
public import LPP.Growth.FreeLimitWeak
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Two tails of a subsequential limit, p. 78 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open LowerTail Shape Growth

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {X : ℕ → Ω → ℝ} {ν : ℕ → ProbabilityMeasure ℝ} {Q : ProbabilityMeasure ℝ} {F : ℝ}

omit [IsProbabilityMeasure P] in
/-- The low-score estimate for every fixed threshold rules out a
point mass. This only uses the closed-set direction of portmanteau. -/
theorem nonconstant_of_low (hν : ∀ n, (ν n : Measure ℝ) = P.map (X n))
    (hm : ∀ n, Measurable (X n)) (hlim : Tendsto ν atTop (𝓝 Q))
    (hlow : ∀ T : ℝ, 0 < T → ∃ a : ℝ, 0 < a ∧
      ∀ᶠ n in atTop, a ≤ P.real {ω | X n ω ≤ -T}) :
    ¬ ∃ a : ℝ, ∀ᵐ x ∂(Q : Measure ℝ), x = a := by
  rintro ⟨b,hb⟩
  let T := |b|+1
  obtain ⟨a,ha,hlo⟩ := hlow T (by unfold T; positivity)
  have hq : (Q : Measure ℝ) (Iic (-T)) = 0 := by
    rw [measure_eq_zero_iff_ae_notMem]
    filter_upwards [hb] with x hx
    exact (show -T < x by unfold T; linarith only [neg_le_abs b,hx]).not_ge
  have hl := ProbabilityMeasure.limsup_measure_closed_le_of_tendsto hlim
    (isClosed_Iic (a := -T))
  simp_rw [hν, Measure.map_apply (hm _) measurableSet_Iic, hq] at hl
  have ht : Tendsto (fun n => P {ω | X n ω ≤ -T}) atTop (𝓝 0) :=
    tendsto_of_le_liminf_of_limsup_le bot_le hl
  have hz : Tendsto (fun n => P.real {ω | X n ω ≤ -T}) atTop (𝓝 0) := by
    simpa only [Function.comp_def,measureReal_def,ENNReal.toReal_zero] using
      (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp ht
  exact ha.not_ge (ge_of_tendsto hz hlo)

/-- A bounded first absolute moment, uniform low scores and the upper
support property exclude a vanishing upper tail at any fixed level. -/
theorem nonvanishing_tail {B : ℝ} (hm : ∀ n, Measurable (X n))
    (hi : ∀ n, Integrable (X n) P) (hB : 0 < B) (hb : ∀ n, (∫ ω, |X n ω| ∂P) ≤ B)
    (hlow : ∀ T : ℝ, 0 < T → ∃ a : ℝ, 0 < a ∧
      ∀ᶠ n in atTop, a ≤ P.real {ω | X n ω ≤ -T})
    (hs : ∀ φ : ℕ → ℕ, StrictMono φ → ∀ ν : ℕ → ProbabilityMeasure ℝ,
      ∀ Q : ProbabilityMeasure ℝ, (∀ n, (ν n : Measure ℝ) = P.map (X (φ n))) →
      Tendsto ν atTop (𝓝 Q) → (¬ ∃ a : ℝ, ∀ᵐ x ∂(Q : Measure ℝ), x = a) →
      0 < (Q : Measure ℝ).real (Ioi F)) :
    ¬ Tendsto (fun n => P.real {ω | F < X n ω}) atTop (𝓝 0) := by
  intro hzero
  let ν (n : ℕ) : ProbabilityMeasure ℝ := ⟨P.map (X n),
    (Measure.isProbabilityMeasure_map_iff (hm n).aemeasurable).mpr inferInstance⟩
  have hν (n) : (ν n : Measure ℝ) = P.map (X n) := rfl
  obtain ⟨Q,φ,hφ,hlim⟩ := FreeLimit.weak_subseq hν hm hi hB hb
  have hnc := nonconstant_of_low (fun n => hν (φ n)) (fun n => hm (φ n)) hlim (by
    intro T hT
    obtain ⟨a,ha,hh⟩ := hlow T hT
    exact ⟨a,ha,hφ.tendsto_atTop.eventually hh⟩)
  have hq := hs φ hφ _ Q (fun n => hν (φ n)) hlim hnc
  have hl := ProbabilityMeasure.le_liminf_measure_open_of_tendsto hlim (isOpen_Ioi (a := F))
  simp_rw [hν,Measure.map_apply (hm _) measurableSet_Ioi] at hl
  have ht : Tendsto (fun n => P {ω | F < X n ω}) atTop (𝓝 0) :=
    (ENNReal.tendsto_toReal_zero_iff (fun _ => measure_ne_top _ _)).mp hzero
  have hz : (Q : Measure ℝ) (Ioi F) = 0 :=
    le_antisymm (hl.trans_eq (ht.comp hφ.tendsto_atTop).liminf_eq) bot_le
  rw [measureReal_def,hz,ENNReal.toReal_zero] at hq
  exact lt_irrefl _ hq

end LPP.Slab
