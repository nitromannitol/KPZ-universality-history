module

public import LPP.Priced.StripGeometry
public import LPP.Layer.UniformAnchor
import Mathlib.Tactic.Linarith

/-! # A priced hit forces a sufficiently high score on at least one half -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer BlockDensity Shape Directional LowerTail Contact

/-- A path from the central window to a given strip, in either orientation,
whose normalized score is at least −D. -/
def stripAlarm (v c W R D : ℝ) (l s t : ℤ) (d q A : ℝ) : Set ArrayEnv :=
  {ω | ∃ i j : ℤ, ∃ h : site i s ≤ site j t,
    ((|x v c W (site i s)| ≤ R ∧ |x v c W (site j t)-l| ≤ 1) ∨
     (|x v c W (site j t)| ≤ R ∧ |x v c W (site i s)-l| ≤ 1)) ∧
     -D ≤ K ω d q h/A}

theorem onLayers_stripAlarm (v c W R D : ℝ) (l s t : ℤ) (d q A : ℝ) :
    OnLayers s t (stripAlarm v c W R D l s t d q A) := by
  refine onLayers_iff.mpr ⟨?_,?_⟩
  · simp only [stripAlarm,ofPred_exists,ofPred_and]
    exact MeasurableSet.iUnion fun i => MeasurableSet.iUnion fun j => MeasurableSet.iUnion fun h =>
      (measurableSet_setOfPred.mpr measurable_const).inter
        (measurableSet_le measurable_const ((measurable_K d q h).div_const A))
  · intro ω η he
    simp only [stripAlarm,mem_ofPred_eq]
    exact exists_congr fun i => exists_congr fun j => exists_congr fun h => by
      rw [K_of_layers d q h (s := s) (t := t) he]

variable {s₀ T s m t l : ℤ} {v c W R D d q A : ℝ} {X : Prices} {E : Set ℝ}

theorem Prices.stripHit_subset (hw : X.InWindow v c W R s₀ T s t)
    (hW : 0 < W) (hA : 0 < A) (hD : 0 ≤ D) (hE : E ⊆ Icc (-D) D) :
    X.stripHit s m t (strip v c W m l) d q A E ⊆
    stripAlarm v c W R D l s m d q A ∪ stripAlarm v c W R D l m t d q A := by
  rintro ω ⟨hf,he⟩
  obtain ⟨y,hy,hy'⟩ := strip_attained d q ω hf
  obtain ⟨hy,hl,hr⟩ := mem_eligible.mp hy
  obtain ⟨i,hi,hi',hu⟩ := left_attained d q ω hl
  obtain ⟨j,hj,hj',hv⟩ := right_attained d q ω hr
  have h := (le_div_iff₀ hA).mp (hE he).1
  rw [hy',hu,hv] at h
  have h₁ := strip_abs hW hy
  by_cases hk : -D ≤ K ω d q hi'/A
  · exact .inl ⟨i,y,hi',.inl ⟨(hw.1 i hi).2.2,h₁⟩,hk⟩
  · refine .inr ⟨y,j,hj',.inr ⟨(hw.2 j hj).2.2,h₁⟩,(le_div_iff₀ hA).mpr ?_⟩
    linarith only [h,price_le_m hi hj,(div_lt_iff₀ hA).mp (lt_of_not_ge hk),mul_nonneg hD hA.le]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p θ F : ℝ} {hT : 0 < T} {ω : ArrayEnv}

private theorem strip_estimate {a b u w : ℝ}
    (ha : |a| ≤ R) (hb : |b-u| ≤ 1) (hw : |a-b| ≤ w) :
    |u|-1-R ≤ w := by
  rw [abs_sub_comm] at hw hb
  linarith only [ha,hb,hw,abs_sub_abs_le_abs_sub u b,abs_sub_abs_le_abs_sub b a]

theorem stripAlarm_bound
    (h : ω ∈ stripAlarm (fraction (ρ μ p)) c (width μ p hT) R D l s t
      (Shape.slope μ p) (price μ p) (costScale μ p hT))
    (hs : s₀ ≤ s) (ht : t ≤ s₀+T)
    (hθ : 0 < θ) (hd : 0 < d) (hF : 0 ≤ F) (hu : Upper μ p hT s₀ c θ d F ω) :
    d*(|(l:ℝ)|-1-R) ≤ D + F*(1+R) := by
  obtain ⟨i,j,hij,hij',he⟩ := h
  obtain ⟨π,hπ⟩ := exists_geodesic ω hij
  rw [K_eq_geodesic_score ω _ _ hij hπ] at he
  let v := fraction (ρ μ p)
  let W := (width μ p hT:ℝ)
  have h₁ := hu.coarse hθ hd hF π (by simpa using hs) (by simpa using ht)
  have h₂ {a b : Site} (ha : a = site i s ∨ a = site j t)
      (aa : π.Visits a) (bb : π.Visits b)
      (h₃ : |x v c W a| ≤ R) (h₄ : |x v c W b-l| ≤ 1) :
      d*(|(l:ℝ)|-1-R) ≤ D + F*(1+R) := by
    have hx := strip_estimate h₃ h₄ (abs_sub_le_diam v c W π aa bb)
    have h₅ := (h₁ a ha).trans (sub_le_sub (mul_le_mul_of_nonneg_left
      (add_le_add le_rfl h₃) hF) (mul_le_mul_of_nonneg_left hx hd.le))
    linarith only [he,h₅]
  rcases hij' with ⟨h₃,h₄⟩ | ⟨h₃,h₄⟩
  · exact h₂ (.inl rfl) π.visits_start π.visits_end h₃ h₄
  · exact h₂ (.inr rfl) π.visits_end π.visits_start h₃ h₄

end LPP.Priced
