module

public import LPP.Alternation.Regular
import Mathlib.Tactic.Linarith

/-! # Uniform high-probability regularity of near-optimal paths, p. 98 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Alternation
open Layer Shape Directional LowerTail Contact BlockDensity Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- There is no lower threshold on the record height here. The exponent
is the time exponent from (7.1), independent of the radius and error. -/
theorem regularity (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ : ℝ, 0 < θ ∧ ∀ {R δ : ℝ}, 1 ≤ R → 0 < δ →
    ∃ M : ℝ, 1 ≤ M ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      IsRecord μ p hT α B → ∀ c : ℝ,
      (iid μ).real {ω | ¬ Regular ω (Shape.slope μ p) (price μ p) (costScale μ p hT)
        (fraction (ρ μ p)) c (width μ p hT) R M θ T} ≤ δ := by
  obtain ⟨θ,d,K,F,hθ,hd,hK,_,h₁⟩ := upper_tail hμ hp₀ hI hα hB
  obtain ⟨ξ,D,a,b,_,_,ha,hb,h₂⟩ := fixed_tail hμ hp₀ hI hα hB
  refine ⟨θ,hθ,?_⟩
  intro R δ hR hδ
  obtain ⟨N,_,hN⟩ := h₂ (R+1) (by linarith)
  have hf : Tendsto (fun z : ℝ => F*Real.exp (-Real.log 2*z)) atTop (𝓝 0) := by
    simpa only [Function.comp_def,neg_mul,mul_zero,id_eq] using
      (Real.tendsto_exp_neg_atTop_nhds_zero.comp
        (tendsto_id.const_mul_atTop (Real.log_pos (by norm_num : (1:ℝ) < 2)))).const_mul F
  have hg : Tendsto (fun z : ℝ => D*Real.exp (-a*z^b)) atTop (𝓝 0) := by
    simpa only [Function.comp_def,neg_mul,mul_zero,id_eq] using
      (Real.tendsto_exp_neg_atTop_nhds_zero.comp
        ((tendsto_rpow_atTop hb).const_mul_atTop ha)).const_mul D
  obtain ⟨z,hz,hz'⟩ := ((eventually_ge_atTop 1).and
    ((hf.add hg).eventually (Iio_mem_nhds (by simpa only [add_zero] using hδ :
      (0:ℝ)+0 < δ)))).exists
  let L := reach (R+1) (K*z) (N*z) d
  let H := modulus (R+1) (K*z) (N*z) d
  let M := max 1 (max L H)
  refine ⟨M,le_max_left ..,?_⟩
  intro p hp T hT hr c
  refine le_trans ?_ (((measureReal_union_le _ _).trans
    (add_le_add (h₁ p hp hT hr 0 c z hz) (hN p hp hT hr 0 c z hz))).trans hz'.le)
  apply measureReal_mono _ (measure_ne_top _ _)
  intro ω hω
  by_contra h
  simp only [mem_union,mem_ofPred,not_or,not_not] at h
  exact hω (regular_of_pairs (costScale_pos hμ (hp₀.trans_le hp.1) hT) hR hθ hd
    (mul_nonneg hK.le (zero_le_one.trans hz)) h.1 h.2 (zero_le_one.trans (le_max_left ..))
    ((le_max_left ..).trans (le_max_right ..)) ((le_max_right ..).trans (le_max_right ..)))

end LPP.Alternation
