module

public import LPP.Density.HeightKernelBasic

/-!
# Kernel weighting of the mixed product law, p. 60

After multiplying by the two-site kernel the two unit-interval indicators
are redundant. The unmarked factors are unchanged.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Density
open Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ι : Type*} [DecidableEq ι] {i j : ι}

def replacePdf (μ : Measure ℝ) (i j k : ι) : ℝ → ℝ :=
  if k = i ∨ k = j then (Ioo (0:ℝ) 1).indicator (fun _ => (1:ℝ)) else f₀ μ

theorem replacePdf_nonneg (hμ : ConditionB μ) (i j k : ι) (x : ℝ) :
    0 ≤ replacePdf μ i j k x := by
  unfold replacePdf
  split
  · exact indicator_nonneg (fun _ _ => zero_le_one) _
  · exact f₀_nonneg hμ _

theorem measurable_replacePdf (μ : Measure ℝ) [IsProbabilityMeasure μ] (i j k : ι) :
    Measurable (replacePdf μ i j k) := by
  unfold replacePdf
  split
  · exact measurable_const.indicator measurableSet_Ioo
  · exact measurable_f₀ μ

theorem integrable_replacePdf (hμ : ConditionB μ) (i j k : ι) :
    Integrable (replacePdf μ i j k) volume := by
  unfold replacePdf
  split
  · exact (integrable_indicator_iff measurableSet_Ioo).mpr
      (integrableOn_const measure_Ioo_lt_top.ne)
  · exact integrable_f₀ hμ

theorem withDensity_replacePdf (hμ : ConditionB μ) (i j k : ι) :
    replaceLaw μ i j k = volume.withDensity (fun x => ENNReal.ofReal (replacePdf μ i j k x)) := by
  by_cases h : k = i ∨ k = j
  · simp only [replaceLaw, replacePdf, ite_eq_left h, unitNoise]
    rw [← withDensity_indicator_one measurableSet_Ioo]
    congr 1
    funext x
    by_cases hx : x ∈ Ioo (0:ℝ) 1 <;> simp [hx]
  · simp only [replaceLaw, replacePdf, ite_eq_right h]
    exact withDensity_f₀ hμ

variable [Fintype ι]

theorem replaceLaw_density (hμ : ConditionB μ) (i j : ι) :
    Measure.pi (replaceLaw μ i j) =
      volume.withDensity (fun w : ι → ℝ => ENNReal.ofReal (∏ k, replacePdf μ i j k (w k))) := by
  apply Measure.pi_eq
  intro s hs
  rw [withDensity_apply _ (MeasurableSet.univ_pi hs), volume_pi, Measure.restrict_pi_pi]
  have hi (k : ι) : Integrable (replacePdf μ i j k) (volume.restrict (s k)) :=
    (integrable_replacePdf hμ i j k).integrableOn
  have hp := Integrable.fintype_prod (f := replacePdf μ i j) hi
  rw [← ofReal_integral_eq_lintegral_ofReal hp
    (.of_forall fun _ => Finset.prod_nonneg fun _ _ => replacePdf_nonneg hμ _ _ _ _),
    integral_fintype_prod_eq_prod (replacePdf μ i j),
    ENNReal.ofReal_prod_of_nonneg (fun _ _ =>
      integral_nonneg fun _ => replacePdf_nonneg hμ _ _ _ _)]
  refine Finset.prod_congr rfl fun k _ => ?_
  conv_rhs => rw [withDensity_replacePdf hμ, withDensity_apply _ (hs k)]
  exact ofReal_integral_eq_lintegral_ofReal (hi k)
    (.of_forall fun _ => replacePdf_nonneg hμ _ _ _ _)

theorem prod_replacePdf_mul_KF (hμ : ConditionB μ) (hij : i ≠ j) (w : ι → ℝ) :
    (∏ k, replacePdf μ i j k (w k)) * KF μ (w i) (w j) = kernelDensity μ i j w := by
  by_cases hw : (w i,w j) ∈ Ioo (0:ℝ) 1 ×ˢ Ioo (0:ℝ) 1
  · have hi : w i ∈ Ioo (0:ℝ) 1 := hw.1
    have hj : w j ∈ Ioo (0:ℝ) 1 := hw.2
    rw [mul_comm, kernelDensity, ← Finset.mul_prod_erase _ _ (Finset.mem_univ i),
      ← Finset.mul_prod_erase _ _ (show j ∈ Finset.univ.erase i by simp [hij.symm])]
    simp only [replacePdf, true_or, or_true, ite_true, indicator_of_mem hi,
      indicator_of_mem hj, one_mul]
    apply congrArg (KF μ (w i) (w j) * ·)
    refine Finset.prod_congr rfl fun k hk => ?_
    obtain ⟨hk',hk'',_⟩ := (show k ≠ j ∧ k ≠ i ∧ k ∈ (Finset.univ : Finset ι) by
      simpa only [Finset.mem_erase] using hk)
    simp [hk',hk'']
  · rw [kernelDensity, KF_zero_outside hμ hw, zero_mul, mul_zero]

theorem measurable_kernelDensity (hμ : ConditionB μ) (i j : ι) :
    Measurable (kernelDensity μ i j) :=
  ((KF_continuous hμ).measurable.comp
    ((measurable_pi_apply i).prodMk (measurable_pi_apply j))).mul
    (Finset.measurable_fun_prod _ (fun k _ => (measurable_f₀ μ).comp (measurable_pi_apply k)))

theorem kernelDensity_law (hμ : ConditionB μ) (hij : i ≠ j) :
    (Measure.pi (replaceLaw μ i j)).withDensity
      (fun w => ENNReal.ofReal (KF μ (w i) (w j))) =
      volume.withDensity (fun w => ENNReal.ofReal (kernelDensity μ i j w)) := by
  have hf : Measurable (fun w : ι → ℝ => ENNReal.ofReal (∏ k, replacePdf μ i j k (w k))) :=
    (Finset.measurable_fun_prod _ (fun k _ =>
      (measurable_replacePdf μ i j k).comp (measurable_pi_apply k))).ennreal_ofReal
  have hk : Measurable (fun w : ι → ℝ => (w i,w j)) :=
    (measurable_pi_apply i).prodMk (measurable_pi_apply j)
  have hg : Measurable (fun w : ι → ℝ => ENNReal.ofReal (KF μ (w i) (w j))) :=
    ((KF_continuous hμ).measurable.comp hk).ennreal_ofReal
  rw [replaceLaw_density hμ, ← withDensity_mul _ hf hg]
  congr 1
  funext w
  rw [Pi.mul_apply, ← ENNReal.ofReal_mul' (KF_nonneg ..), prod_replacePdf_mul_KF hμ hij]

end LPP.Density
