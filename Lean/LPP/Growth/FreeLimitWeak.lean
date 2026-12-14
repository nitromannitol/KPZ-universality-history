module
public import LPP.Vendor.FPP.WeakLimit
public import Mathlib.MeasureTheory.Function.ConvergenceInMeasure
public import Mathlib.MeasureTheory.Measure.Portmanteau
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-! Tightness from the first moment and concentration of a point-mass weak limit. -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology ENNReal

namespace LPP.Growth.FreeLimit

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {X : ℕ → Ω → ℝ} {ν : ℕ → ProbabilityMeasure ℝ} {Q : ProbabilityMeasure ℝ}

theorem weak_subseq (hν : ∀ n, (ν n : Measure ℝ) = P.map (X n))
    (hm : ∀ n, Measurable (X n)) (hi : ∀ n, Integrable (X n) P)
    {B : ℝ} (hB : 0 < B) (hb : ∀ n, (∫ ω, |X n ω| ∂P) ≤ B) :
    ∃ (Q : ProbabilityMeasure ℝ) (φ : ℕ → ℕ), StrictMono φ ∧
      Tendsto (fun n => ν (φ n)) atTop (𝓝 Q) := by
  apply AhlbergHoffman.WeakLimit.exists_subseq_tendsto_of_isTightMeasureSet
  rw [isTightMeasureSet_iff_exists_isCompact_measure_compl_le]
  intro ε hε
  rcases eq_or_ne ε ∞ with rfl | hfin
  · exact ⟨∅,isCompact_empty,fun _ _ => le_top⟩
  have he := ENNReal.toReal_pos hε.ne' hfin
  let R := B / ε.toReal
  have hR : 0 < R := div_pos hB he
  refine ⟨Icc (-R) R, isCompact_Icc, ?_⟩
  rintro _ ⟨n,rfl⟩
  change (ν n : Measure ℝ) _ ≤ ε
  rw [hν, Measure.map_apply (hm n) measurableSet_Icc.compl]
  refine le_trans (measure_mono (t := {ω | R ≤ |X n ω|}) ?_) ?_
  · intro ω hω
    exact le_of_not_gt fun h => hω (abs_le.mp h.le)
  have h := (mul_meas_ge_le_integral_of_nonneg (.of_forall fun _ => abs_nonneg _)
    (hi n).abs R).trans (hb n)
  rw [← ENNReal.toReal_le_toReal (measure_ne_top _ _) hfin]
  change P.real _ ≤ _
  exact le_of_mul_le_mul_left (h.trans_eq (div_mul_cancel₀ B he.ne').symm) hR

omit [IsProbabilityMeasure P] in
theorem weak_point_limit (hν : ∀ n, (ν n : Measure ℝ) = P.map (X n))
    (hm : ∀ n, Measurable (X n)) (hlim : Tendsto ν atTop (𝓝 Q))
    (hvan : ∀ u : ℝ, 0 < u → Tendsto (fun n => P {ω | u < X n ω}) atTop (𝓝 0))
    (hs : (¬ ∃ a : ℝ, ∀ᵐ x ∂(Q : Measure ℝ), x = a) →
      ∀ u : ℝ, 0 < (Q : Measure ℝ).real (Ioi u)) :
    ∃ b : ℝ, 0 ≤ b ∧ TendstoInMeasure P X atTop (fun _ => -b) := by
  have hz (u : ℝ) (hu : 0 < u) : (Q : Measure ℝ) (Ioi u) = 0 := by
    have h := ProbabilityMeasure.le_liminf_measure_open_of_tendsto hlim (isOpen_Ioi (a := u))
    simp_rw [hν, Measure.map_apply (hm _) measurableSet_Ioi] at h
    exact le_antisymm (h.trans_eq (hvan u hu).liminf_eq) bot_le
  have hc : ∃ a : ℝ, ∀ᵐ x ∂(Q : Measure ℝ), x = a := by
    by_contra he
    have h := hs he 1
    rw [measureReal_def, hz 1 one_pos, ENNReal.toReal_zero] at h
    exact lt_irrefl _ h
  obtain ⟨a,ha⟩ := hc
  have han : a ≤ 0 := by
    by_contra! h
    obtain ⟨x,hx,hx'⟩ := (ha.and (measure_eq_zero_iff_ae_notMem.mp (hz _ (half_pos h)))).exists
    exact hx' (show a / 2 < x by linarith)
  refine ⟨-a, neg_nonneg.mpr han, ?_⟩
  rw [neg_neg, tendstoInMeasure_iff_dist]
  intro ε hε
  let S := {x : ℝ | ε ≤ dist x a}
  have hS : IsClosed S := isClosed_le continuous_const (continuous_id.dist continuous_const)
  have hq : (Q : Measure ℝ) S = 0 := by
    rw [measure_eq_zero_iff_ae_notMem]
    filter_upwards [ha] with x hx
    exact (show dist x a < ε by simpa [hx] using hε).not_ge
  have hl := ProbabilityMeasure.limsup_measure_closed_le_of_tendsto hlim hS
  simp_rw [hν, Measure.map_apply (hm _) hS.measurableSet, hq] at hl
  exact tendsto_of_le_liminf_of_limsup_le bot_le hl

end LPP.Growth.FreeLimit

