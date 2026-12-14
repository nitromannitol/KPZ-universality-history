module

public import LPP.Profile.Endpoint
public import LPP.Profile.TranslationMeasurable

/-! # Measurability and integrability of the paired endpoint terms, p. 55 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped NNReal Interval

namespace LPP.Profile

variable {F J : ℝ × ℝ → ℝ} {L M : ℝ≥0}

theorem measurable_ends (hf : Continuous F) (hj : Continuous J) : Measurable (ends F J) := by
  exact (measurable_lineIntegral (a := fun _ : ℝ × ℝ => 0)
    (F := fun p t => F (t,p.2)) (J := fun p t => J (t,p.2))
    (hf.measurable.comp (measurable_snd.prodMk measurable_fst.snd))
    (hj.comp (continuous_snd.prodMk continuous_fst.snd)) measurable_const measurable_fst).sub
    (measurable_lineIntegral (a := fun _ : ℝ × ℝ => 0)
      (F := fun p t => F (p.1,t)) (J := fun p t => J (p.1,t))
      (hf.measurable.comp (measurable_fst.fst.prodMk measurable_snd))
      (hj.comp (continuous_fst.fst.prodMk continuous_snd)) measurable_const measurable_snd)

theorem integrable_ends {ρ : Measure (ℝ × ℝ)} [IsFiniteMeasure ρ]
    (hf : Continuous F) (hj : LipschitzWith M J)
    (hs : ∀ᵐ p ∂ρ, p ∈ Icc (0:ℝ) 1 ×ˢ Icc (0:ℝ) 1) : Integrable (ends F J) ρ := by
  obtain ⟨C,hC⟩ := ((isCompact_Icc (a := (0:ℝ)) (b := 1)).prod (isCompact_Icc (a := (0:ℝ)) (b := 1))).exists_bound_of_continuousOn
    (f := F) hf.continuousOn
  have hb (p : ℝ × ℝ) (hp : p ∈ Icc (0:ℝ) 1 ×ˢ Icc (0:ℝ) 1) : |F p| ≤ C := by
    simpa only [Real.norm_eq_abs] using hC p hp
  have hc := (abs_nonneg _).trans (hb (0,0) (by simp))
  refine Integrable.of_bound (measurable_ends hf hj.continuous).aestronglyMeasurable
    (C*M + C*M) ?_
  filter_upwards [hs] with p hp
  obtain ⟨hx,hy⟩ := hp
  have ha := mul_nonneg hc (NNReal.coe_nonneg M)
  unfold ends horizontalLine verticalLine
  rw [Real.norm_eq_abs]
  refine (abs_sub ..).trans (add_le_add ?_ ?_)
  · refine (abs_lineIntegral_le (lipschitz_horizontal hj p.2) (C := C) ?_).trans
      (mul_le_of_le_one_right ha ?_)
    · intro t ht
      rw [uIcc_of_le hx.1] at ht
      exact hb (t,p.2) ⟨⟨ht.1,ht.2.trans hx.2⟩,hy⟩
    · rw [sub_zero, abs_of_nonneg hx.1]
      exact hx.2
  · refine (abs_lineIntegral_le (lipschitz_vertical hj p.1) (C := C) ?_).trans
      (mul_le_of_le_one_right ha ?_)
    · intro t ht
      rw [uIcc_of_le hy.1] at ht
      exact hb (p.1,t) ⟨hx,⟨ht.1,ht.2.trans hy.2⟩⟩
    · rw [sub_zero, abs_of_nonneg hy.1]
      exact hy.2

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]

theorem ae_noise_pair (hμ : ConditionB μ) :
    ∀ᵐ p ∂μ.prod μ, p.1 ∈ Ioo (0:ℝ) 1 ∧ p.2 ∈ Ioo (0:ℝ) 1 :=
  ((measurePreserving_fst (ν := μ)).quasiMeasurePreserving.ae hμ.ae_open_unit).and
    ((measurePreserving_snd (μ := μ)).quasiMeasurePreserving.ae hμ.ae_open_unit)

theorem integrable_endGap (hμ : ConditionB μ) (hf : Continuous F) (hj : LipschitzWith M J) :
    Integrable (endGap F J) (μ.prod μ) := by
  let d (p : ℝ × ℝ) := (p.1,p.1)
  have hd : Measurable d := measurable_fst.prodMk measurable_fst
  have h₁ : Integrable (ends F J) ((μ.prod μ).map d) := by
    refine integrable_ends hf hj ((ae_map_iff hd.aemeasurable
      (measurableSet_Icc.prod measurableSet_Icc)).mpr ?_)
    filter_upwards [ae_noise_pair hμ] with p hp
    exact ⟨Ioo_subset_Icc_self hp.1,Ioo_subset_Icc_self hp.1⟩
  have h₂ : Integrable (ends F J) (μ.prod μ) :=
    integrable_ends hf hj ((ae_noise_pair hμ).mono fun _ hp =>
      ⟨Ioo_subset_Icc_self hp.1,Ioo_subset_Icc_self hp.2⟩)
  exact (h₁.comp_measurable hd).sub h₂

end LPP.Profile
