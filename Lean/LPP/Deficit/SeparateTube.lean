module

public import LPP.Deficit.SeparateBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Keeping paths above score −1 in a fixed tube -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Deficit
open Layer LocalKernel Shape Directional LowerTail Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B ε : ℝ}

/-- The upper bound (7.1) suffices for confinement at either of the
two fixed thresholds. The exceptional event is independent of the threshold. -/
theorem tube_scores (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hε : 0 < ε) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      IsRecord μ p hT α B → ∀ {a b : Site} (h : a ≤ b), layer b - layer a = T →
      let v := fraction (ρ μ p)
      let U := tube v (origin v a) (width μ p hT) D
      ∃ G : Set (Site → ℝ), (iid μ).real G ≤ ε ∧ ∀ ω ∉ G, ∀ r : ℝ, -1 ≤ r →
        r ≤ K ω (Shape.slope μ p) (price μ p) h / costScale μ p hT →
        ω ∈ reaches U a b (Shape.slope μ p) (price μ p) (costScale μ p hT) r := by
  obtain ⟨θ,d,N,M,hθ,hd,hN,_,hu⟩ := upper_tail hμ hp₀ hI hα hB
  have hl := Real.log_pos one_lt_two
  have ht : Tendsto (fun z : ℝ => M*Real.exp (-Real.log 2*z)) atTop (𝓝 0) := by
    simpa only [Function.comp_def,id_eq,neg_mul,mul_zero] using
      (Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop hl)).const_mul M
  obtain ⟨z,hz,hz'⟩ := ((eventually_ge_atTop (1:ℝ)).and (ht.eventually (Iio_mem_nhds hε))).exists
  have hX := mul_pos hN (zero_lt_one.trans_le hz)
  refine ⟨(1+(2*(N*z)+1)/d)*2,?_,?_⟩
  · linarith only [show 0 < (2*(N*z)+1)/d by positivity]
  intro p hp T hT hr a b h he v U
  refine ⟨_,(hu p hp hT hr (layer a) (origin v a) z hz).trans hz'.le,?_⟩
  intro ω hω r hr' hk
  have hh : Upper μ p hT (layer a) (origin v a) θ d (N*z) ω := by
    simp only [mem_ofPred_eq,not_not] at hω
    exact hω
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hT
  obtain ⟨π,hπ⟩ := exists_geodesic ω h
  rw [K_eq_geodesic_score ω _ _ h hπ] at hk
  refine ⟨π,?_,hk⟩
  have hlow := (le_div_iff₀ hA).mp (hr'.trans hk)
  intro u hv
  exact LowScore.confined hh hA hθ hd hX one_le_two π le_rfl (by omega)
    (by rw [x_origin]; norm_num) (by linarith only [hlow,hA]) u hv

end LPP.Deficit
