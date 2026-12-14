module

public import LPP.RewardScale.Selection
public import LPP.RewardScale.Variable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Uniform parameters for the short slices of a reward interval, p. 104 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.RewardScale
open Slab LowerTail

/-- At fixed requested score and core factor the reward interval is inside
the long interval, and its core is at most a quarter of the given radius.
This applies to any choice of the short record. -/
theorem eventually_fits {η c C F₀ C₀ r : ℝ} (hη : η ∈ Ioo (0:ℝ) 1) (hc : 0 < c)
    (hC : 1 ≤ C) (hF₀ : 1 ≤ F₀) (hC₀ : 0 < C₀) (hr : 0 < r) :
    ∀ᶠ M : ℝ in atTop, ∀ {A W F u : ℝ} {T s : ℤ}, 0 < T → 0 < s → M ≤ (T:ℝ)/s →
      0 < A → 0 < F → Bounds A W F u ((T:ℝ)/s) η c C →
      τ F₀ A F s ≤ T ∧ C₀*u/W ≤ r/4 := by
  have hlim (K : ℝ) : Tendsto (fun M : ℝ => K*M^(-η)) atTop (𝓝 0) := by
    simpa only [mul_zero] using (tendsto_rpow_neg_atTop hη.1).const_mul K
  filter_upwards [eventually_ge_atTop (1:ℝ),
    (hlim ((c⁻¹+1)*F₀)).eventually (Iio_mem_nhds zero_lt_one),
    (hlim (C₀*C)).eventually (Iio_mem_nhds (by positivity : 0 < r/4))]
    with M hM ht hu
  intro A W F u T s hT hs hN hA hF h
  constructor
  · have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
    have hle := (div_le_one hT').mp ((h.τ_relative hs hT hM hN hη hc hF₀ hA hF).trans ht.le)
    exact_mod_cast hle
  · rw [mul_div_assoc]
    refine (mul_le_mul_of_nonneg_left (h.rel_width (zero_lt_one.trans_le hM) hN hη.1
      (zero_le_one.trans hC)) hC₀.le).trans ?_
    rw [← mul_assoc]
    exact hu.le

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- The choice in (8.4), with uniform comparisons, the rounded total score
and the smallness conditions on the duration and core radius. -/
theorem interval (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ B' P η c C : ℝ, 1 ≤ B' ∧ 0 < P ∧ η ∈ Ioo (0:ℝ) 1 ∧ 0 < c ∧ 1 ≤ C ∧
      ∀ {F₀ C₀ r : ℝ}, 1 ≤ F₀ → 0 < C₀ → 0 < r →
      ∀ᶠ M : ℝ in atTop, 2 ≤ M ∧
      ∀ s₀ : ℤ, 0 < s₀ → ∃ T₀ : ℤ, 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∃ (s : ℤ) (hs : 0 < s), s₀ ≤ s ∧ s ≤ T ∧ IsRecord μ p hs (α/2) B' ∧
        (T:ℝ)/(2*M^P) ≤ s ∧ (s:ℝ) ≤ (T:ℝ)/M ∧ M ≤ (T:ℝ)/s ∧ (T:ℝ)/s ≤ 2*M^P ∧
        let A := costScale μ p hT
        let F := costScale μ p hs
        let W := (width μ p hT:ℝ)
        let u := (width μ p hs:ℝ)
        Bounds A W F u ((T:ℝ)/s) η c C ∧ 0 < J F₀ A F ∧
        (J F₀ A F:ℝ) ≤ (2*(c⁻¹+1))*F₀*M^P ∧
        F₀ ≤ (J F₀ A F:ℝ)*F/A ∧ (J F₀ A F:ℝ)*F/A ≤ F₀+F/A ∧
        (τ F₀ A F s:ℝ)/T ≤ (c⁻¹+1)*F₀*M^(-η) ∧
        0 < τ F₀ A F s ∧ τ F₀ A F s ≤ T ∧ C₀*u/W ≤ r/4 := by
  obtain ⟨B',P,hB',hP,hsel⟩ := short_record hμ hp₀ hI hα hB
  obtain ⟨η,c,C,hη,hc,hC,hbounds⟩ := scale_bounds hμ hp₀ hI hα hB
  refine ⟨B',P,η,c,C,hB',hP,hη,hc,hC,?_⟩
  intro F₀ C₀ r hF₀ hC₀ hr
  filter_upwards [eventually_ge_atTop (2:ℝ),eventually_fits hη hc hC hF₀ hC₀ hr] with M hM hfits
  refine ⟨hM,?_⟩
  intro s₀ hs₀
  obtain ⟨T₀,hT₀,h⟩ := hsel M hM s₀ hs₀
  refine ⟨T₀,hT₀,?_⟩
  intro p hp T hT ht hrec
  obtain ⟨s,hs,hg,hst,hrs,hlo,hhi,hN,hn,_⟩ := h p hp hT ht hrec
  have hb := hbounds p hp hT hrec hs hst
  have hM' := one_le_two.trans hM
  have hF₀' := zero_lt_one.trans_le hF₀
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hT
  have hF := costScale_pos hμ (hp₀.trans_le hp.1) hs
  obtain ⟨h₁,h₂⟩ := J_score hF₀' hA hF
  exact ⟨s,hs,hg,hst,hrs,hlo,hhi,hN,hn,hb,J_pos hF₀' hA hF,
    hb.J_le_power (hM'.trans hN) hn hη hc hF₀ hA hF,h₁,h₂,
    hb.τ_relative hs hT hM' hN hη hc hF₀ hA hF,τ_pos hF₀' hA hF hs,
    hfits hT hs hN hA hF hb⟩

end LPP.RewardScale
