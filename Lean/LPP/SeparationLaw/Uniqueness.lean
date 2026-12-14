module

public import LPP.SeparationLaw.Untied

/-! # Simultaneous uniqueness for every option on the original state -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State} {v : ℝ}

theorem untied_pin (h : Row) : Untied (pin h) ↔ Untied h := by
  simp only [Untied,pin,ne_eq,sub_left_inj]

theorem ordinary_untied (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) :
    ∀ᵐ σ ∂(ν : Measure State), ∀ t, Untied (H t σ) := by
  rw [ae_all_iff]
  intro t
  have ht := ae_update_untied hμ hν (measurable_pinned (t-1))
    (indep_pinned_W hν hv hlim (by omega : t-1 < t))
  filter_upwards [ht,pinned_update hν] with σ hσ hs
  rw [← untied_pin,← pinned,hs,untied_pin]
  exact hσ

def shiftedBase (x : ℤ) (h : Row) : Row := fun i =>
  if i ≤ x then base h (i+1) else base h i

theorem measurable_shiftedBase (x : ℤ) : Measurable (shiftedBase x) := by
  refine Measurable.of_eval fun i => ?_
  simp only [shiftedBase,base]
  split <;> fun_prop

def noise (μ : Measure ℝ) (x i : ℤ) (a : ℝ) :=
  if i = x ∨ i = x+1 then cdf μ a else a

theorem noise_nonatomic (hμ : ConditionB μ) (x i : ℤ) (a : ℝ) :
    ∀ᵐ y ∂μ, noise μ x i y ≠ a := by
  have := hμ.nullSingleton
  by_cases h : i = x ∨ i = x+1
  · have he : ∀ᵐ y ∂unitNoise, y ≠ a := by
      unfold unitNoise
      exact ae_restrict_of_ae (volume.ae_ne a)
    simpa only [noise,h,ite_true] using (cdf_preserving hμ).quasiMeasurePreserving.ae he
  simpa only [noise,h,ite_false] using μ.ae_ne a

theorem replacement_eq (μ : Measure ℝ) (o : Source) (σ : State) :
    replacement μ o σ = fun i =>
      shiftedBase o.2 (pinned (-(o.1:ℤ)-1) σ) i + noise μ o.2 i (W (-(o.1:ℤ)) σ i) := by
  funext i
  simp only [replacement,modified,marked,marks,shiftedBase,noise]
  split_ifs <;> first | omega | simp_all

theorem replacement_untied (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (o : Source) :
    ∀ᵐ σ ∂(ν : Measure State), Untied (replacement μ o σ) := by
  have hm (i : ℤ) : Measurable (noise μ o.2 i) := by
    unfold noise
    split
    · exact hμ.continuous_cdf.measurable
    exact measurable_id
  have ht := fresh_untied hν (measurable_pinned (-(o.1:ℤ)-1))
    (indep_pinned_W hν hv hlim (by omega : -(o.1:ℤ)-1 < -(o.1:ℤ)))
    _ (measurable_shiftedBase o.2) _ hm (noise_nonatomic hμ o.2)
  filter_upwards [ht] with σ hs
  rw [replacement_eq]
  exact hs

theorem modified_untied (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) :
    ∀ᵐ σ ∂(ν : Measure State), ∀ (o : Source) (j : ℕ), Untied (evolved μ o j σ) := by
  rw [ae_all_iff]
  intro o
  rw [ae_all_iff]
  intro j
  cases j with
  | zero => exact replacement_untied hμ hν hv hlim o
  | succ j =>
    have he := (adapted_evolved (μ := μ) hv hlim o j).indep hν
      (show -(o.1:ℤ)+j < -(o.1:ℤ)+j+1 by omega)
    exact ae_update_untied hμ hν (measurable_evolved o j) he

end LPP.SeparationLaw
