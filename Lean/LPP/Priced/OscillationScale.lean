module

public import LPP.Priced.OscillationTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Choosing the two window sizes before the oscillation radius, p. 94 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Priced
open Layer BlockDensity Shape LowerTail Directional Contact Slab

private theorem small_tail {c χ δ : ℝ} (C : ℝ) (hc : 0 < c) (hχ : 0 < χ)
    (hδ : 0 < δ) (R : ℝ) :
    ∃ y : ℝ, R ≤ y ∧ C*Real.exp (-c*y^χ) ≤ δ := by
  have ht : Tendsto (fun y : ℝ => C*Real.exp (-c*y^χ)) atTop (𝓝 0) := by
    simpa only [Function.comp_def,neg_mul,mul_zero] using
      (Real.tendsto_exp_neg_atTop_nhds_zero.comp
        ((tendsto_rpow_atTop hχ).const_mul_atTop hc)).const_mul C
  obtain ⟨y,hy,h⟩ := ((eventually_ge_atTop R).and (ht.eventually (Iio_mem_nhds hδ))).exists
  exact ⟨y,hy,h.le⟩

private theorem small_radius {N θ ξ : ℝ} (hN : 0 < N) (hθ : 0 < θ) (hξ : 0 < ξ) :
    ∃ ν : ℝ, 0 < ν ∧ 2*N*(2*ν)^θ ≤ ξ := by
  have h : 0 < ξ / (2*N) := by positivity
  refine ⟨(ξ/(2*N))^(θ⁻¹)/2,by positivity,?_⟩
  rw [mul_div_cancel₀ _ (by norm_num : (2:ℝ) ≠ 0),
    Real.rpow_inv_rpow h.le hθ.ne',mul_div_cancel₀ _ (by positivity)]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R ξ δ : ℝ}

/-- All constants are uniform over the labels, interval locations, and
price lists. The same estimate can be applied to either half. -/
theorem half_estimates (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hR : 2 ≤ R) (hξ : 0 < ξ) (hδ : 0 < δ) :
    ∃ (ν L M U e θ N : ℝ) (T₀ : ℤ), 0 < ν ∧ 0 < T₀ ∧ 3*R ≤ L ∧
      0 < e ∧ R+(2*U+2*M)/e ≤ L ∧ 0 ≤ N ∧ 0 ≤ θ ∧ 2*N*(2*ν)^θ ≤ ξ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ (s₀ : ℤ) (c : ℝ), WindowCommunicates μ p hT s₀ c L ∧
      ∀ s t : ℤ, s₀ ≤ s → s ≤ t → t ≤ s₀+T → (T:ℝ)/(3*R) ≤ (t:ℝ)-s →
        ∃ G : Set ArrayEnv, OnLayers s t G ∧ (iid μ).real G ≤ δ ∧
          ∀ ω ∉ G, HalfBounds s t (fraction (ρ μ p)) c (width μ p hT)
            (Shape.slope μ p) (price μ p) (costScale μ p hT) R L M U e θ N ω := by
  obtain ⟨K,P,θ,D,a,χ,hK,_,hθ,_,ha,hχ,hpair⟩ := uniform_pairs hμ hp₀ hI hα hB
  obtain ⟨B',e,C,F,hB',he,hC,_,hupper⟩ := upper_tail hμ hp₀ hI hα hB
  have ht : 0 < δ/3 := by positivity
  have hlog : 0 < Real.log 2 := Real.log_pos (by norm_num)
  obtain ⟨z,hz,hz'⟩ := small_tail F hlog zero_lt_one ht 1
  rw [Real.rpow_one] at hz'
  obtain ⟨r,hr,hr'⟩ := small_tail D ha hχ ht (3*R)
  have hr₁ : 2 ≤ r := by linarith only [hR,hr]
  let U := C*z*(1+R)
  let M := K*r^P
  obtain ⟨L,hL,hL'⟩ := small_tail D ha hχ ht (max r (R+(2*U+2*M)/e))
  obtain ⟨hl,hb⟩ := max_le_iff.mp hL
  have hl' := hr₁.trans hl
  let N := K*L^P
  have hk := zero_lt_one.trans_le hK
  have hN : 0 < N := mul_pos hk (Real.rpow_pos_of_pos (by linarith only [hl']) _)
  obtain ⟨ν,hν,hsmall⟩ := small_radius hN hθ.1 hξ
  obtain ⟨T₀,hT₀⟩ := exists_int_gt (max M N)
  obtain ⟨hm,hn⟩ := max_lt_iff.mp hT₀
  refine ⟨ν,L,M,U,e,θ,N,T₀,hν,Int.cast_pos.mp (hN.trans hn),hr.trans hl,
    he,hb,hN.le,hθ.1.le,hsmall,?_⟩
  intro p hp T hT hlarge hrec s₀ c
  have ht₀ : (T₀:ℝ) ≤ T := by exact_mod_cast hlarge
  have h₁ := (hpair p hp hT hrec r hr₁ (hm.le.trans ht₀) s₀ c).2.trans hr'
  have h₂ := (hupper p hp hT hrec s₀ c z hz).trans hz'
  obtain ⟨hc,h₃⟩ := hpair p hp hT hrec L hl' (hn.le.trans ht₀) s₀ c
  refine ⟨hc,?_⟩
  intro s t hs hst ht hg
  let E₁ := {ω | ¬ UniformPairs μ p hT s₀ c r θ M ω}
  let E₂ := {ω | ¬ Upper μ p hT s₀ c B' e (C*z) ω}
  let E₃ := {ω | ¬ UniformPairs μ p hT s₀ c L θ N ω}
  have hex : (iid μ).real (E₁ ∪ (E₂ ∪ E₃)) ≤ δ := by
    refine (measureReal_union_le _ _).trans ((add_le_add h₁
      ((measureReal_union_le _ _).trans (add_le_add h₂ (h₃.trans hL')))).trans ?_)
    linarith
  obtain ⟨G,ho,hg',hg''⟩ := onLayers_completion μ s t (E₁ ∪ (E₂ ∪ E₃))
  refine ⟨G,ho,hg'.trans hex,?_⟩
  intro ω hω
  obtain ⟨η,hη,heq⟩ := hg'' ω hω
  simp only [E₁,E₂,E₃,mem_union,mem_ofPred,not_or,not_not] at hη
  have hgap :=
    (div_le_div_of_nonneg_left (Int.cast_pos.mpr hT).le
      (show 0 < 3*R by linarith only [hR]) hr).trans hg
  exact halfBounds_of_completion hs hst ht (by linarith only [hr₁])
    (by linarith only [hR,hr]) hl hgap (costScale_pos hμ (hp₀.trans_le hp.1) hT)
    hB' he (mul_nonneg hC.le (zero_le_one.trans hz)) hη.1 hη.2.1 hη.2.2 heq

end LPP.Priced
