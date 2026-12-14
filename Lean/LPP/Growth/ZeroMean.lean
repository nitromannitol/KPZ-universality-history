module

public import LPP.Directional.Envelope
public import Mathlib.MeasureTheory.Function.ConvergenceInMeasure
import Mathlib.MeasureTheory.Integral.Layercake
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-! # First moments in the zero-limit case, p. 67 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Growth
open Directional LowerTail Shape

theorem mean_zero_of_tails {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {X : ℕ → Ω → ℝ} {c C : ℝ} (hc : 0 < c)
    (hi : ∀ n, Integrable (X n) P)
    (he : ∀ n, ∀ z : ℝ, 0 ≤ z → P.real {ω | z < |X n ω|} ≤ C * Real.exp (-c*z))
    (ht : TendstoInMeasure P X atTop (fun _ => 0)) :
    Tendsto (fun n => ∫ ω, |X n ω| ∂P) atTop (𝓝 0) := by
  let f (n : ℕ) (z : ℝ) := P.real {ω | z < |X n ω|}
  have hm (n) : Antitone (f n) :=
    fun _ _ h => measureReal_mono (fun _ hx => lt_of_le_of_lt h hx)
  have hf (z : ℝ) (hz : 0 < z) : Tendsto (fun n => f n z) atTop (𝓝 0) := by
    have h := tendstoInMeasure_iff_measureReal_norm.mp ht z hz
    simp only [sub_zero,Real.norm_eq_abs] at h
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h
      (fun _ => measureReal_nonneg) (fun n => measureReal_mono (fun ω hx => (show z < |X n ω| from hx).le))
  have hb : IntegrableOn (fun z => C * Real.exp (-c*z)) (Ioi 0) :=
    (integrableOn_exp_mul_Ioi (neg_neg_of_pos hc) 0).const_mul C
  have H := tendsto_integral_of_dominated_convergence (μ := volume.restrict (Ioi (0:ℝ)))
    (F := f) (f := fun _ => (0:ℝ)) _ (fun n => (hm n).measurable.aestronglyMeasurable)
    hb (fun n => ?_) ?_
  · rw [integral_zero] at H
    refine Tendsto.congr (fun n => ?_) H
    exact ((hi n).abs.integral_eq_integral_meas_lt (.of_forall fun _ => abs_nonneg _)).symm
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with z hz
    rw [Real.norm_of_nonneg (show 0 ≤ f n z from measureReal_nonneg)]
    exact he n z (le_of_lt hz)
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with z hz
    exact hf z hz

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ} {p : ℕ → ℝ} {m : ℕ → ℤ}

theorem freeAbsMean_div_zero (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hp : ∀ n, p n ∈ Icc p₀ p₁) (hm : ∀ n, 0 < m n)
    (ht : TendstoInMeasure (iid μ) (fun n ω =>
      freeScore (p n) (price μ (p n)) (hm n) ω / costScale μ (p n) (hm n)) atTop (fun _ => 0)) :
    Tendsto (fun n => freeAbsMean μ (p n) (hm n) / costScale μ (p n) (hm n)) atTop (𝓝 0) := by
  obtain ⟨c,C,hc,_,h⟩ := uniform_freeScore_tail hμ hp₀ hI
  have hp' (n) := hp₀.trans_le (hp n).1
  have hA (n) := costScale_pos hμ (hp' n) (hm n)
  have H := mean_zero_of_tails (C := C) hc (fun n =>
    (freeScore_spec hμ (hp' n) (hm n)).2.1.div_const _) (fun n z hz => ?_) ht
  · refine Tendsto.congr (fun n => ?_) H
    simp only [abs_div,abs_of_pos (hA n),integral_div,freeAbsMean,absMean]
  · simp only [abs_div,abs_of_pos (hA n)]
    exact h _ (hp n) (hm n) z hz

end LPP.Growth
