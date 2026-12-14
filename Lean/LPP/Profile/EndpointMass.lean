module

public import LPP.Profile.EndpointAge
public import LPP.Profile.TranslationBasic
public import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-! # The sign of the linear endpoint term and its mass at lift zero, p. 55 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Profile
open Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    {k : ℤ}

theorem endpoint_pair (hμ : ConditionB μ) (hk : 0 ≤ k)
    (s : ℕ) (x : ℤ) (a d : ℝ) (σ : State) :
    (∫ p, endGap (Tk d k ∘ endpointRow s x a σ)
      (fun z => endpointRow s x a σ z k) p ∂μ.prod μ) =
    -(∫ z in {z : ℝ × ℝ | MarkedPair s x 0 k a (z.1+a) z.2 σ},
      KF μ z.1 z.2 ∂noiseSquare) := by
  have h : TwoSite (fun u v => modified s x a (u+a) v σ) x := by
    simpa only [add_zero] using (modified_twoSite s x a σ).offset a 0
  exact h.endpoint_linear (later s σ) s 0 k hμ hk (d * k)

theorem endpoint_nonpos (hμ : ConditionB μ) (hk : 0 ≤ k)
    (s : ℕ) (x : ℤ) (a d : ℝ) :
    endpointTerm ν μ k s x a (Tk d k) ≤ 0 := by
  unfold endpointTerm
  apply integral_nonpos
  intro σ
  simp only [Pi.zero_apply, endpoint_pair hμ hk]
  exact neg_nonpos.mpr (integral_nonneg fun z => KF_nonneg ..)

theorem integral_piece (hμ : ConditionB μ) (s : ℕ) (x i j : ℤ) (f : Trial → ℝ) :
    (∫ t, f t ∂piece μ ν i j s x) =
      ∫ t in pairEvent s x i j, KF μ t.1.1 t.1.2 * f t ∂trialLaw ν := by
  have hm : Measurable (fun t : Trial => KF μ t.1.1 t.1.2) :=
    (KF_continuous hμ).measurable.comp measurable_fst
  rw [piece,integral_withDensity_eq_integral_toReal_smul hm.ennreal_ofReal
    (ae_of_all _ fun _ => ENNReal.ofReal_lt_top)]
  simp only [ENNReal.toReal_ofReal (KF_nonneg ..),smul_eq_mul]

theorem piece_real (hμ : ConditionB μ) (s : ℕ) (x i j : ℤ) :
    (piece μ ν i j s x).real univ =
      ∫ σ, ∫ z in {z : ℝ × ℝ | MarkedPair s x i j 0 z.1 z.2 σ},
        KF μ z.1 z.2 ∂noiseSquare ∂(ν : Measure State) := by
  let f (t : Trial) := KF μ t.1.1 t.1.2
  have hi : Integrable f (trialLaw ν) := by
    have hm : Measurable f := (KF_continuous hμ).measurable.comp measurable_fst
    refine Integrable.of_bound hm.aestronglyMeasurable 1 (ae_of_all _ fun t => ?_)
    rw [Real.norm_eq_abs, abs_of_nonneg (KF_nonneg ..)]
    exact KF_le_one ..
  have hh := integral_piece ν hμ s x i j (fun _ => 1)
  simp only [integral_const, smul_eq_mul, mul_one] at hh
  have hs := measurableSet_pairEvent s x i j
  refine hh.trans ?_
  rw [← integral_indicator hs]
  refine (integral_prod_symm _ (hi.indicator hs)).trans ?_
  apply integral_congr_ae
  filter_upwards with σ
  have he : MeasurableSet {z : ℝ × ℝ | MarkedPair s x i j 0 z.1 z.2 σ} :=
    hs.preimage (measurable_id.prodMk measurable_const)
  exact integral_indicator he

theorem endpoint_zero (hμ : ConditionB μ) (hk : 0 ≤ k) (s : ℕ) (x : ℤ) (d : ℝ) :
    endpointTerm ν μ k s x 0 (Tk d k) = -(piece μ ν 0 k s x).real univ := by
  rw [endpointTerm, piece_real ν hμ, ← integral_neg]
  apply integral_congr_ae
  filter_upwards with σ
  simpa only [add_zero] using endpoint_pair hμ hk s x 0 d σ

end LPP.Profile
