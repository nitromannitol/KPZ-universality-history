module

public import LPP.ReportRatio.Jensen
public import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Bounded tests of the initial report, p. 134 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportRatio
open ReportGrid ReportLaw ReportAges Reports Refinements Stationary
open SeparationLaw (Sample)
open Profile (Realization)
open ReportMarks (Data)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {x : Model μ}
    {g : Grid} {η ε M C a b : ℝ} {f : Report → ℝ}

theorem Model.restrict_Q (x : Model μ) (hg : x.Ready g) :
    (x.Q g).restrict (x.singular g)ᶜ =
      (x.P g).withDensity (fun y => ENNReal.ofReal (x.Y g y)) := by
  ext A hA
  rw [Measure.restrict_apply hA,withDensity_apply _ hA,x.lintegral_Y hg hA]
  rfl

theorem Model.test_Q (x : Model μ) (hg : x.Ready g)
    (hf : Integrable f (x.Q g)) :
    ∫ y, f y ∂x.Q g = (∫ y in x.singular g, f y ∂x.Q g) +
      ∫ y, x.Y g y*f y ∂x.P g := by
  rw [← integral_add_compl (x.measurable_singular g) hf,x.restrict_Q hg,
    integral_withDensity_eq_integral_toReal_smul (x.measurable_Y g).ennreal_ofReal
      (ae_of_all _ fun _ => ENNReal.ofReal_lt_top)]
  simp only [smul_eq_mul,ENNReal.toReal_ofReal (x.Y_nonneg g _)]

theorem Bounds.test (h : Bounds x g M ε)
    (ha : ∫ y, |x.Y g y-a| ∂x.P g ≤ η) (hf : Measurable f) (hC : 0 ≤ C)
    (hb : ∀ y, |f y| ≤ C) :
    |(∫ y, f y ∂x.Q g) - a*(∫ y, f y ∂x.P g)| ≤ (η+ε)*C := by
  have hi (P : Measure Report) [IsFiniteMeasure P] : Integrable f P :=
    (integrable_const C).mono' hf.aestronglyMeasurable
      (ae_of_all _ fun y => by rw [Real.norm_eq_abs]; exact hb y)
  have hm := x.integrable_Y h.ready
  have hs : |∫ y in x.singular g, f y ∂x.Q g| ≤ ε*C := by
    refine abs_integral_le_integral_abs.trans
      ((integral_mono (hi _).abs (integrable_const C) hb).trans ?_)
    rw [setIntegral_const,smul_eq_mul]
    have hl := h.loss.2
    rw [← x.Q_mass g,x.expected_loss h.ready] at hl
    exact mul_le_mul_of_nonneg_right hl hC
  have hj := hm.mul_bdd (c:=C) hf.aestronglyMeasurable
    (ae_of_all _ fun y => by rw [Real.norm_eq_abs]; exact hb y)
  have ht : |(∫ y, x.Y g y*f y ∂x.P g) - a*(∫ y, f y ∂x.P g)| ≤ η*C := by
    rw [← integral_const_mul,← integral_sub hj ((hi _).const_mul a)]
    have hint : Integrable (fun y => |x.Y g y-a|) (x.P g) := (hm.sub (integrable_const a)).abs
    refine abs_integral_le_integral_abs.trans
      ((integral_mono (hj.sub ((hi _).const_mul a)).abs (hint.mul_const C) ?_).trans ?_)
    · intro y
      change |x.Y g y*f y-a*f y| ≤ |x.Y g y-a| * C
      rw [← sub_mul,abs_mul]
      exact mul_le_mul_of_nonneg_left (hb y) (abs_nonneg _)
    rw [integral_mul_const]
    exact mul_le_mul_of_nonneg_right ha hC
  rw [x.test_Q h.ready (hi _),add_sub_assoc,add_comm η,add_mul]
  exact (abs_add_le ..).trans (add_le_add hs ht)

theorem Bounds.test_actual (h : Bounds x g M ε)
    (ha : ∫ y, |x.Y g y-a| ∂x.P g ≤ η) (hf : Measurable f) (hC : 0 ≤ C)
    (hb : ∀ y, |f y| ≤ C) :
    |(∫ z, f (x.alt g z) ∂truncated μ x.r.ν x.root x.n x.k x.K) -
      a*(∫ s, f (x.obs g s) ∂(x.r.ν : Measure State))| ≤ (η+ε)*C := by
  have hh := h.test ha hf hC hb
  rwa [Model.Q,Model.P,integral_map (x.measurable_alt g).aemeasurable hf.aestronglyMeasurable,
    integral_map (x.measurable_obs g).aemeasurable hf.aestronglyMeasurable] at hh

end LPP.ReportRatio
