module

public import LPP.RewardScale.ChoiceScalar
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Uniform choices for all tests on the reward interval, pp. 104–105 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.RewardScale
open Layer Reward Directional Shape Contact LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- All test constants at once. The slice penalty and the error threshold
may be taken equal, and the upper window has degree two in the logarithm.
First choose the new record parameters, then the requested score, the
core radius factor, the core success probability and the long-height tail
constants. The short height threshold remains free at each sufficiently
large fixed M. -/
theorem choice (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ B' P η L : ℝ, 1 ≤ B' ∧ 0 < P ∧ η ∈ Ioo (0:ℝ) 1 ∧ 0 < L ∧
      ∀ {F₀ R r κ γ D g ρ₀ C₀ M₁ K₁ θ d₁ : ℝ}, 2 ≤ F₀ → 2 ≤ R → 0 < r → 0 < κ →
      γ ∈ Ioc (0:ℝ) 1 → 2 ≤ D → g ∈ Ioc (0:ℝ) 1 → 0 < ρ₀ → 0 < C₀ →
      0 < M₁ → 0 < K₁ → 0 < θ → 0 < d₁ →
      ∃ Q : ℝ, 0 < Q ∧ ∀ᶠ M : ℝ in atTop, 2 ≤ M ∧
      ∃ z δ : ℝ, 1 ≤ z ∧ δ ∈ Ioc (0:ℝ) 1 ∧ M₁*Real.exp (-Real.log 2*z) ≤ δ^2 ∧
      ∀ s₀ : ℤ, 0 < s₀ → ∃ T₀ : ℤ, 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∃ (s : ℤ) (hs : 0 < s) (E b : ℝ), s₀ ≤ s ∧ s ≤ T ∧ IsRecord μ p hs (α/2) B' ∧
        (T:ℝ)/(2*M^P) ≤ s ∧ (s:ℝ) ≤ (T:ℝ)/M ∧
        let A := costScale μ p hT
        let F := costScale μ p hs
        let W := (width μ p hT:ℝ)
        let u := (width μ p hs:ℝ)
        let j := J F₀ A F
        let t := τ F₀ A F s
        0 < j ∧ (j:ℝ) ≤ L*F₀*M^P ∧ F₀ ≤ (j:ℝ)*F/A ∧
        (t:ℝ)/T ≤ L*F₀*M^(-η) ∧ 0 < t ∧ t ≤ T ∧ C₀*u/W ≤ r/4 ∧
        Guarantee j ((t:ℝ)/T) E b (Q*(2+Real.log M)^2) z δ δ D R r κ γ g ρ₀ K₁ d₁ θ ∧
        ∀ (m : ℤ) (c₀ : ℝ), (iid μ).real {ω | ¬ SliceBound ω m s (fraction (ρ μ p))
          c₀ W (Shape.slope μ p) (price μ p) A E b δ} ≤ δ^2 := by
  obtain ⟨B',P,η,c,C,hB',hP,hη,hc,hC,hi⟩ := interval hμ hp₀ hI hα hB
  have hα' : α/2 ∈ Ioo (0:ℝ) 1 := ⟨half_pos hα.1,by linarith only [hα.2]⟩
  obtain ⟨C₂,d₂,M₂,c₂,hC₂,hd₂,hM₂,hc₂,hsl⟩ := slice_tail hμ hp₀ hI hα hB hα' hB'
  let L := 2*(c⁻¹+1)
  have hL : 0 < L := by unfold L; positivity
  refine ⟨B',P,η,L,hB',hP,hη,hL,?_⟩
  intro F₀ R r κ γ D g ρ₀ C₀ M₁ K₁ θ d₁ hF₀ hR hr hκ hg hD hg₀ hρ hC₀ hM₁ hK₁ hθ hd₁
  let Z := max 1 (max ((M₁+2*(P+1))/Real.log 2) ((M₂+2*(P+1))/c₂))
  have hZ : 1 ≤ Z := le_max_left ..
  have hZ₁ : (M₁+2*(P+1))/Real.log 2 ≤ Z := (le_max_left ..).trans (le_max_right ..)
  have hZ₂ : (M₂+2*(P+1))/c₂ ≤ Z := (le_max_right ..).trans (le_max_right ..)
  have hF₀' := (by norm_num : (0:ℝ)<2).trans_le hF₀
  have hC' := zero_lt_one.trans_le hC
  obtain ⟨Q,hQ,hscalar⟩ := choose_scalar hP hη.1 (mul_pos hL hF₀') (add_pos hF₀' hC')
    (zero_lt_one.trans_le hC₂) (mul_pos hd₂ hc)
    ((by norm_num : (0:ℝ)<2).trans_le hD) ((by norm_num : (0:ℝ)<2).trans_le hR)
    hr hκ hg hg₀.1 hρ hK₁ hd₁ hθ hZ
  refine ⟨Q,hQ,?_⟩
  filter_upwards [hi (one_le_two.trans hF₀) hC₀ hr,hscalar] with M hM hguar
  obtain ⟨hm,hsel⟩ := hM
  have hm₁ := one_le_two.trans hm
  have hm' := zero_lt_one.trans_le hm₁
  let z := Z*window M
  let δ := M^(-(P+1))
  have hz : 1 ≤ z := one_le_mul_of_one_le_of_one_le hZ (window_one hm₁)
  have hδ : δ ∈ Ioc (0:ℝ) 1 := ⟨by unfold δ; positivity,
    Real.rpow_le_one_of_one_le_of_nonpos hm₁ (by linarith only [hP])⟩
  refine ⟨hm,z,δ,hz,hδ,tail_error hm₁ hM₁ (Real.log_pos one_lt_two) hP hZ₁,?_⟩
  intro s₀ hs₀
  obtain ⟨T₀,hT₀,h⟩ := hsel s₀ hs₀
  refine ⟨T₀,hT₀,?_⟩
  intro p hp T hT hge hrec
  obtain ⟨s,hs,hg₁,hst,hrs,hlo,hhi,hN,hn,hb,hj,hj',hsc,hsc',ht,ht₀,htt,hcore⟩ :=
    h p hp hT hge hrec
  let A := costScale μ p hT
  let F := costScale μ p hs
  let W := (width μ p hT:ℝ)
  let u := (width μ p hs:ℝ)
  let j := J F₀ A F
  let t := τ F₀ A F s
  let E := C₂*(F/A)*(z+1+Real.log ((T:ℝ)/s)+|Real.log δ|)^2
  let b := d₂*(F*W/(A*u))
  have hA : 0 < A := costScale_pos hμ (hp₀.trans_le hp.1) hT
  have hF : 0 < F := costScale_pos hμ (hp₀.trans_le hp.1) hs
  have hN₁ := hm₁.trans hN
  have ht' : (t:ℝ)/T ≤ L*F₀*M^(-η) := ht.trans
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
      (le_mul_of_one_le_left (by positivity) one_le_two) hF₀'.le) (by positivity))
  refine ⟨s,hs,E,b,hg₁,hst,hrs,hlo,hhi,hj,hj',hsc,ht',ht₀,htt,hcore,?_,?_⟩
  · have hfc : F/A ≤ C := ((le_max_left ..).trans hb.high).trans
      (mul_le_of_le_one_right hC'.le (Real.rpow_le_one_of_one_le_of_nonpos hN₁
        (neg_nonpos.mpr hη.1.le)))
    have hcost : (j:ℝ)*(F/A) ≤ F₀+C := by
      rw [← mul_div_assoc]
      exact hsc'.trans (add_le_add le_rfl hfc)
    have hgain : d₂*c*M^η ≤ b := by
      rw [mul_assoc]
      exact mul_le_mul_of_nonneg_left (hb.gain_at hm'.le hN hη.1 hc.le) hd₂.le
    exact hguar (Nat.cast_nonneg j) hj' (div_pos (Int.cast_pos.mpr ht₀) (Int.cast_pos.mpr hT))
      ht' (div_pos hF hA) hcost hN₁ hn hgain
  · intro m c₀
    exact (hsl p hp hT hrec hs hst hrs m c₀ δ hδ z (zero_le_one.trans hz)).trans
      (tail_error hm₁ hM₂ hc₂ hP hZ₂)

end LPP.RewardScale
