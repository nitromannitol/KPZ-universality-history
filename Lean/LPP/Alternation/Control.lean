module

public import LPP.Alternation.Blocks
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Uniform control within an endpoint block, p. 99 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Alternation
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity LocalKernel
open scoped Classical


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B p c R θ X e ε : ℝ}
    {T i j : ℤ} {hT : 0 < T} {D : Prices} {ω : Site → ℝ}

theorem Covers.bound
    (h : Covers (fraction (ρ μ p)) c (width μ p hT) R e T i j D)
    (hR : 1 ≤ R) (hθ : 0 < θ) (hX : 0 ≤ X) (hA : 0 < costScale μ p hT)
    (hu : UniformPairs μ p hT 0 c (R+1) θ X ω)
    (he : X*(4*e)^θ ≤ ε) (hij : site i 0 ≤ site j T) :
    ∀ k ∈ D.input, ∀ l ∈ D.output, ∀ hkl : site k 0 ≤ site l T,
      K ω (Shape.slope μ p) (price μ p) hkl ≤
        K ω (Shape.slope μ p) (price μ p) hij + ε * costScale μ p hT := by
  let v := fraction (ρ μ p)
  let W := (width μ p hT:ℝ)
  have lo (k : ℤ) (hk : k ∈ D.input) : inWindow v c W (R+1) 0 T (site k 0) :=
    ⟨by simp,by simp [hT.le], (h.lower k hk).trans (le_add_of_nonneg_right zero_le_one)⟩
  have up (l : ℤ) (hl : l ∈ D.output) : inWindow v c W (R+1) 0 T (site l T) :=
    ⟨by simp [hT.le],by simp,(h.upper l hl).trans (le_add_of_nonneg_right zero_le_one)⟩
  intro k hk l hl hkl
  have ht : (T:ℝ)/(R+1) ≤ (layer (site l T):ℝ)-layer (site k 0) := by
    rw [layer_site,layer_site,Int.cast_zero,sub_zero]
    exact div_le_self (by positivity) (by linarith only [hR])
  have hb := hu.spatial _ _ _ _ (lo k hk) (up l hl) (lo i h.left) (up j h.right)
    (by simp) (by simp) ht hkl hij
  rw [add_comm _ (ε * _),← sub_le_iff_le_add]
  refine ((le_abs_self _).trans hb).trans ?_
  rw [mul_right_comm]
  exact mul_le_mul_of_nonneg_right ((mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow (by positivity) (h.near k hk l hl) hθ.le) hX).trans he) hA.le

theorem endpoint_control (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ : ℝ, θ ∈ Ioc (0:ℝ) 1 ∧ ∀ {R δ : ℝ}, 1 ≤ R → 0 < δ →
    ∃ X : ℝ, 0 < X ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      IsRecord μ p hT α B → ∀ c : ℝ,
      (iid μ).real {ω | ¬ UniformPairs μ p hT 0 c (R+1) θ X ω} ≤ δ := by
  obtain ⟨θ,D,a,b,hθ,_,ha,hb,h⟩ := fixed_tail hμ hp₀ hI hα hB
  refine ⟨θ,hθ,?_⟩
  intro R δ hR hδ
  obtain ⟨U,hU,hg⟩ := h (R+1) (by linarith)
  have hf : Tendsto (fun z : ℝ => D*Real.exp (-a*z^b)) atTop (𝓝 0) := by
    simpa only [Function.comp_def,neg_mul,mul_zero] using
      (Real.tendsto_exp_neg_atTop_nhds_zero.comp
        ((tendsto_rpow_atTop hb).const_mul_atTop ha)).const_mul D
  obtain ⟨z,hz,hz'⟩ := ((eventually_ge_atTop 1).and (hf.eventually (Iio_mem_nhds hδ))).exists
  exact ⟨U*z,mul_pos hU (zero_lt_one.trans_le hz),fun p hp _ hT hr c =>
    (hg p hp hT hr 0 c z hz).trans hz'.le⟩

end LPP.Alternation
