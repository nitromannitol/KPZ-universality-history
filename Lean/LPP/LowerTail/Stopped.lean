module

public import LPP.LowerTail.Horizon
import Mathlib.Tactic.Linarith

/-!
# Nonpositive expected score at a bounded stopping time, p. 37

The stopping height is measured in rows, so a bounded stop on any fixed
slab grid is included. The proof does not require a moment bound on the
terminal column. The value may be any integrable reward dominated by the
free optimum at the selected height.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.LowerTail
open Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ} {M : ℕ}

private theorem split_integral {Ω : Type*} [MeasurableSpace Ω] {ν : Measure Ω}
    {τ : Ω → ℕ} (hτ : Measurable τ) (hM : ∀ᵐ ω ∂ν, τ ω ∈ Finset.Icc 1 M)
    {f : Ω → ℝ} (hf : Integrable f ν) :
    (∫ ω, f ω ∂ν) = ∑ i ∈ Finset.Icc 1 M,
      ∫ ω, {x | τ x = i}.indicator f ω ∂ν := by
  have he (i : ℕ) : MeasurableSet {x | τ x = i} := measurableSet_eq_fun hτ measurable_const
  rw [← integral_finsetSum _ (fun i _ => hf.indicator (he i))]
  refine integral_congr_ae ?_
  filter_upwards [hM] with ω hω
  rw [Finset.sum_eq_single_of_mem (τ ω) hω]
  · simp
  · intro i _ hi
    exact indicator_of_notMem (show ω ∉ {x | τ x = i} from Ne.symm hi) _

theorem stopped_mean (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    {τ : (Site → ℝ) → ℕ} (hτ : Measurable τ)
    (hM : ∀ᵐ ω ∂iid μ, τ ω ∈ Finset.Icc 1 M)
    (hr : ∀ i : ℕ, ∀ ω η, (∀ v : Site, v.2 < i → ω v = η v) → (τ ω = i ↔ τ η = i))
    {X : (Site → ℝ) → ℝ} (hx : Integrable X (iid μ))
    (hb : ∀ᵐ ω ∂iid μ, X ω ≤ atHeight p (price μ p) (τ ω) ω) :
    (∫ ω, X ω ∂iid μ) ≤ 0 := by
  let U := atHeight p (price μ p)
  let F (n : ℕ) := ∫ ω, U n ω ∂iid μ
  have hf (n : ℕ) (hn : 0 < n) : F n ≤ 0 := by
    unfold F U
    rw [atHeight_pos _ _ hn]
    exact (freeScore_spec hμ hp _).2.2.1
  by_contra! hh
  let ε := (∫ ω, X ω ∂iid μ) / ((M:ℝ)+1)
  have hε : 0 < ε := by unfold ε; positivity
  obtain ⟨n,hn,h⟩ := exists_horizon F hf M hε
  have hi : Integrable (U n) (iid μ) := by
    unfold U
    rw [atHeight_pos _ _ (by omega : 0 < n)]
    exact (freeScore_spec hμ hp _).2.1
  have hg : (∫ ω, X ω + (F n - ε*M) ∂iid μ) ≤ ∫ ω, U n ω ∂iid μ := by
    rw [split_integral hτ hM (f := fun ω => X ω + (F n - ε*M))
      (hx.add (integrable_const _)), split_integral hτ hM hi]
    refine Finset.sum_le_sum fun i hi => ?_
    obtain ⟨hi₁,hi₂⟩ := Finset.mem_Icc.mp hi
    refine stopped_component hμ hp hi₁ (hi₂.trans_lt hn)
      (measurableSet_eq_fun hτ measurable_const) (hr i) hx ?_ (h i hi₂)
    filter_upwards [hb] with ω hω he
    change τ ω = i at he
    exact he ▸ hω
  rw [integral_add hx (integrable_const _), integral_const, probReal_univ, one_smul] at hg
  change _ ≤ F n at hg
  have he : ε*((M:ℝ)+1) = ∫ ω, X ω ∂iid μ := div_mul_cancel₀ _ (by positivity)
  linarith only [he,hg,hε]

/-- Independent auxiliary randomness is allowed. After conditioning on its
value the stopping decisions must still depend only on revealed rows. -/
theorem randomized_stopped_mean (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    {Ω : Type*} [MeasurableSpace Ω] (ν : Measure Ω) [IsProbabilityMeasure ν]
    {τ : Ω × (Site → ℝ) → ℕ} (hτ : Measurable τ)
    (hM : ∀ᵐ z ∂ν.prod (iid μ), τ z ∈ Finset.Icc 1 M)
    (hr : ∀ a, ∀ i : ℕ, ∀ ω η, (∀ v : Site, v.2 < i → ω v = η v) →
      (τ (a,ω) = i ↔ τ (a,η) = i))
    {X : Ω × (Site → ℝ) → ℝ} (hx : Integrable X (ν.prod (iid μ)))
    (hb : ∀ᵐ z ∂ν.prod (iid μ), X z ≤ atHeight p (price μ p) (τ z) z.2) :
    (∫ z, X z ∂ν.prod (iid μ)) ≤ 0 := by
  rw [integral_prod _ hx]
  refine integral_nonpos_of_ae ?_
  filter_upwards [hx.prod_right_ae, Measure.ae_ae_of_ae_prod hM,
    Measure.ae_ae_of_ae_prod hb] with a hi ha he
  exact stopped_mean hμ hp (τ := fun ω => τ (a,ω))
    (hτ.comp (measurable_const.prodMk measurable_id)) ha (hr a) hi he

end LPP.LowerTail
