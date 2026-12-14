module

public import LPP.Priced.OscillationCompletion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The three kernel bounds on a single half-interval in (7.7) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer BlockDensity Shape LowerTail Directional Contact

/-- On each half we need a lower bound in the initial window, a linear
penalty when one endpoint is far away, and spatial regularity on an
enlarged window. All are expressed in units of the full scale A. -/
structure HalfBounds (s t : ℤ) (v c W d q A R L M U e θ X : ℝ)
    (ω : ArrayEnv) : Prop where
  lower : ∀ i j : ℤ, |x v c W (site i s)| ≤ R → |x v c W (site j t)| ≤ R →
    ∀ h : site i s ≤ site j t, -M ≤ K ω d q h / A
  upper : ∀ i j : ℤ, (|x v c W (site i s)| ≤ R ∨ |x v c W (site j t)| ≤ R) →
    ∀ h : site i s ≤ site j t, K ω d q h / A ≤
      U - e * |x v c W (site i s) - x v c W (site j t)|
  spatial : ∀ i j i' j' : ℤ,
    |x v c W (site i s)| ≤ L → |x v c W (site j t)| ≤ L →
    |x v c W (site i' s)| ≤ L → |x v c W (site j' t)| ≤ L →
    ∀ (h : site i s ≤ site j t) (h' : site i' s ≤ site j' t),
      |K ω d q h/A - K ω d q h'/A| ≤ X*((|(i:ℝ)-i'|+|(j:ℝ)-j'|)/W)^θ

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T s₀ s t : ℤ} {hT : 0 < T}
  {p c R r L M θ E e X Z : ℝ} {ω η : ArrayEnv}

theorem halfBounds_of_completion
    (hs : s₀ ≤ s) (hst : s ≤ t) (ht : t ≤ s₀+T)
    (hr : 0 < r) (hR : R ≤ r) (hL : r ≤ L) (hg : (T:ℝ)/r ≤ (t:ℝ)-s)
    (hA : 0 < costScale μ p hT) (hE : 0 < E) (he : 0 < e) (hZ : 0 ≤ Z)
    (hsmall : UniformPairs μ p hT s₀ c r θ M η)
    (hu : Upper μ p hT s₀ c E e Z η)
    (hlarge : UniformPairs μ p hT s₀ c L θ X η)
    (h : ∀ a ∈ layers s t, ω a = η a) :
    HalfBounds s t (fraction (ρ μ p)) c (width μ p hT) (Shape.slope μ p) (price μ p)
      (costScale μ p hT) R L M (Z*(1+R)) e θ X ω := by
  let v := fraction (ρ μ p)
  let W : ℝ := width μ p hT
  have hw {i u : ℤ} {P : ℝ} (hl : s ≤ u) (hr : u ≤ t) (hx : |x v c W (site i u)| ≤ P) :
      inWindow v c W P s₀ T (site i u) :=
    ⟨by rw [layer_site]; omega,by rw [layer_site]; omega,hx⟩
  constructor
  · intro i j hi hj hij
    rw [K_of_layers _ _ hij h,le_div_iff₀ hA,neg_mul]
    exact (abs_le.mp (hsmall.score _ _ (hw le_rfl hst (hi.trans hR))
      (hw hst le_rfl (hj.trans hR)) (by simpa only [layer_site] using hg) hij)).1
  · intro i j hx hij
    obtain ⟨y,hy,hxy⟩ : ∃ y : Site, (y = site i s ∨ y = site j t) ∧ |x v c W y| ≤ R := by
      rcases hx with hl|hr
      · exact ⟨site i s,.inl rfl,hl⟩
      · exact ⟨site j t,.inr rfl,hr⟩
    obtain ⟨π,hπ⟩ := exists_geodesic η hij
    rw [K_of_layers _ _ hij h,K_eq_geodesic_score _ _ _ hij hπ]
    refine (hu.coarse hE he hZ π (by rw [layer_site]; exact hs)
      (by rw [layer_site]; exact ht) y hy).trans ?_
    exact sub_le_sub (mul_le_mul_of_nonneg_left (add_le_add le_rfl hxy) hZ)
      (mul_le_mul_of_nonneg_left (abs_sub_le_diam v c W π π.visits_start π.visits_end) he.le)
  intro i j i' j' hi hj hi' hj' hij hij'
  have hgap := (div_le_div_of_nonneg_left (Int.cast_pos.mpr hT).le hr hL).trans hg
  rw [K_of_layers _ _ hij h,K_of_layers _ _ hij' h,← sub_div,abs_div,
    abs_of_pos hA,div_le_iff₀ hA,mul_right_comm X _ (costScale μ p hT)]
  exact hlarge.spatial _ _ _ _ (hw le_rfl hst hi) (hw hst le_rfl hj)
    (hw le_rfl hst hi') (hw hst le_rfl hj') (by simp only [layer_site])
    (by simp only [layer_site]) (by simpa only [layer_site] using hgap) hij hij'

end LPP.Priced
