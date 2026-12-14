module

public import LPP.Walk.Scale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # (7.1) on arbitrary intervals in a comparable moving frame -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory Layer LowerTail Directional Contact Slab
open Real (log)
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ω : ArrayEnv} {π : Trace}
    {p A W K θ c d Z : ℝ} {l U s t : ℤ} {hU : 0 < U}

theorem ordinary_bound
    (hk : Comparable A W (costScale μ p hU) (width μ p hU) K)
    (hd : 0 < d) (hZ : 0 ≤ Z) (hu : Upper μ p hU l c θ d Z ω)
    (hl : l ≤ s) (ht : t ≤ l+U) (hs : s < t) (hπ : Valid none s t π) :
    Bound μ none ω (x (fraction (ρ μ p)) c W) (Shape.slope μ p) (Shape.price μ p) A
      (d*(((U:ℝ)/((t:ℝ)-s))^θ)/K^2) (scaleLog K*(Z*(((t:ℝ)-s)/U)^θ)) s t π := by
  let v := fraction (ρ μ p)
  let W' := (width μ p hU:ℝ)
  obtain ⟨a,ha,he⟩ := hπ.ordinary hs.le μ ω (Shape.slope μ p) (Shape.price μ p) A
  have hm := hu a (by rwa [layer_vertex]) (by rwa [layer_vertex])
    (by rwa [layer_vertex,layer_vertex]) _ (Or.inl rfl)
  simp only [layer_vertex,Int.cast_sub] at hm
  refine ⟨K*diam v W' a,?_,?_⟩
  · intro u hu' w hw
    exact (hk.span v c _ _).trans (mul_le_mul_of_nonneg_left
      (abs_sub_le_diam v c W' a (visit a ha hu') (visit a ha hw))
      (zero_le_one.trans hk.one))
  rw [he]
  have hU' : 0 < (U:ℝ) := Int.cast_pos.mpr hU
  have hh : 0 < (t:ℝ)-s := sub_pos.mpr (Int.cast_lt.mpr hs)
  exact hk.score (by positivity) (by positivity) (diam_nonneg ..) v c (vertex π s) hm

theorem ordinary_coarse
    (hk : Comparable A W (costScale μ p hU) (width μ p hU) K)
    (hθ : 0 < θ) (hd : 0 < d) (hZ : 0 ≤ Z) (hu : Upper μ p hU l c θ d Z ω)
    (hl : l ≤ s) (ht : t ≤ l+U) (hs : s ≤ t) (hπ : Valid none s t π)
    {b₀ M : ℝ} (hb : b₀ ≤ d/K^2) (hm : 0 ≤ M)
    (hM : scaleLog K*(Z*(((t:ℝ)-s)/U)^θ) ≤ M) :
    Bound μ none ω (x (fraction (ρ μ p)) c W) (Shape.slope μ p) (Shape.price μ p) A
      b₀ M s t π := by
  rcases hs.eq_or_lt with rfl|hst
  · exact bound_self _ _ _ _ _ _ _ _ hm _ _
  have he : (1:ℝ) ≤ (U:ℝ)/((t:ℝ)-s) := by
    have hr : 0 < (t:ℝ)-s := sub_pos.mpr (Int.cast_lt.mpr hst)
    exact (one_le_div hr).mpr (by exact_mod_cast (show t-s ≤ U by omega))
  exact (ordinary_bound hk hd hZ hu hl ht hst hπ).weaken hst.le
    (hb.trans (div_le_div_of_nonneg_right
      (le_mul_of_one_le_right hd.le (Real.one_le_rpow he hθ.le)) (sq_nonneg _))) hM

theorem all_options
    (hk : Comparable A W (costScale μ p hU) (width μ p hU) K)
    (hθ : 0 < θ) (hd : 0 < d) (hZ : 0 ≤ Z) (hu : Upper μ p hU l c θ d Z ω)
    (hv : |fraction (ρ μ p)| ≤ 1) (hw : ∀ a, ω a ∈ Icc (0:ℝ) 1)
    (hl : l ≤ s) (ht : t ≤ l+U) (hs : s ≤ t) {o : Option Site} (hπ : Valid o s t π)
    {b₀ M : ℝ} (hb : 0 < b₀) (hb' : 2*b₀ ≤ d/K^2) (hm : 0 < M)
    (hM : scaleLog K*(Z*(((t:ℝ)-s)/U)^θ) ≤ M)
    (he : (1+|Shape.slope μ p|+|Shape.price μ p|)/A + 2*b₀*(2/W) ≤ M) :
    Bound μ o ω (x (fraction (ρ μ p)) c W) (Shape.slope μ p) (Shape.price μ p) A
      b₀ (loss b₀ M M) s t π := by
  apply option_upper hb hm hm.le hs hπ
  · intro i j hi hij hj ho
    refine ordinary_coarse hk hθ hd hZ hu (hl.trans hi) (hj.trans ht) hij ho hb' hm.le ?_
    have h₁ := scaleLog_pos hk.one
    have h₂ : 0 ≤ (j:ℝ)-i := sub_nonneg.mpr (Int.cast_le.mpr hij)
    have h₃ : 0 < (U:ℝ) := Int.cast_pos.mpr hU
    refine le_trans ?_ hM
    gcongr
  intro r hr hr'
  have h := hπ.sub hr hr'
  exact (add_le_add ((le_abs_self _).trans (step_energy h hk.cost μ (hw _) _ _))
    (mul_le_mul_of_nonneg_left (step_x h hv c hk.width) (by positivity))).trans he

end LPP.Walk
