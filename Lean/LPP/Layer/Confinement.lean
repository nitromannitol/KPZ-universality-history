module

public import LPP.Layer.Fixed
public import LPP.Layer.UniformAnchor
public import LPP.Slab.LocalizationUnion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Confinement in Proposition 7.1, p. 91 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open Directional Shape Contact LowerTail Slab
open scoped Classical



variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ}
    {s T : ℤ} {hT : 0 < T} {c₀ R D θ d X Y ξ : ℝ} {ω : Site → ℝ}

/-- The same window contains all the geodesics and all paths whose
normalized score is at least −D. -/
def Confined (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {T : ℤ} (hT : 0 < T)
    (s : ℤ) (c₀ R D X : ℝ) (ω : Site → ℝ) : Prop :=
  ∀ ⦃a b : Site⦄ (π : Path a b),
    inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s T a →
    inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s T b →
    (T:ℝ)/R ≤ (layer b:ℝ)-layer a →
    (π.IsGeodesic ω ∨ -D ≤
      π.centeredArrival ω (Shape.slope μ p) (price μ p) / costScale μ p hT) →
    ∀ ⦃u : Site⦄, π.Visits u →
      inWindow (fraction (ρ μ p)) c₀ (width μ p hT) X s T u

theorem Confined.mono (h : Confined μ p hT s c₀ R D X ω) (he : X ≤ Y) :
    Confined μ p hT s c₀ R D Y ω :=
  fun _ _ π ha hb ht hs _ hu => (h π ha hb ht hs hu).mono he

theorem confined_of_pairs (hA : 0 < costScale μ p hT) (hθ : 0 < θ) (hd : 0 < d)
    (hX : 0 ≤ X) (hu : Upper μ p hT s c₀ θ d X ω)
    (hl : UniformPairs μ p hT s c₀ R ξ Y ω) :
    Confined μ p hT s c₀ R D (R+(X*(1+R)+max Y D)/d) ω := by
  intro a b π ha hb ht hs u hv
  have h₁ := (hu.coarse hθ hd hX π ha.1 hb.2.1 a (.inl rfl)).trans
    (sub_le_sub (mul_le_mul_of_nonneg_left (add_le_add le_rfl ha.2.2) hX) le_rfl)
  have h₂ : -max Y D ≤ π.centeredArrival ω (Shape.slope μ p) (price μ p) /
      costScale μ p hT := by
    rcases hs with h | h
    · refine (neg_le_neg (le_max_left ..)).trans ((le_div_iff₀ hA).mpr ?_)
      rw [← K_eq_geodesic_score ω _ _ π.le h,neg_mul]
      exact (abs_le.mp (hl.score a b ha hb ht π.le)).1
    · exact (neg_le_neg (le_max_right ..)).trans h
  have h₃ := (abs_sub_abs_le_abs_sub _ _).trans
    (abs_sub_le_diam (fraction (ρ μ p)) c₀ (width μ p hT) π hv π.visits_start)
  obtain ⟨q,r,_⟩ := hv
  refine ⟨ha.1.trans (layer_mono q.le),(layer_mono r.le).trans hb.2.1,?_⟩
  have h₄ : diam (fraction (ρ μ p)) (width μ p hT) π ≤ (X*(1+R)+max Y D)/d :=
    (le_div_iff₀' hd).mpr (by linarith only [h₁,h₂])
  linarith only [h₃,h₄,ha.2.2]

/-- The confinement assertion of Proposition 7.1. -/
theorem confinement (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hR : 2 ≤ R) (D : ℝ) :
    ∃ C c χ : ℝ, 0 < C ∧ 0 < c ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ (s : ℤ) (c₀ : ℝ), ∃ X : (Site → ℝ) → ℝ,
        Measurable X ∧ (∀ ω, 1 ≤ X ω) ∧
        (∀ᵐ ω ∂iid μ, Confined μ p hT s c₀ R D (X ω) ω) ∧
        ∀ z : ℝ, 0 ≤ z → (iid μ).real {ω | z < X ω} ≤ C*Real.exp (-c*z^χ) := by
  obtain ⟨θ,d,N,M,hθ,hd,hN,hM,h⟩ := upper_tail hμ hp₀ hI hα hB
  obtain ⟨ξ,F,c,χ,_,hF,hc,hχ,h'⟩ := fixed_tail hμ hp₀ hI hα hB
  obtain ⟨L,hL,hf⟩ := h' R hR
  let K := R+(N*(1+R)+max L D)/d
  have he : 0 < min (Real.log 2) c := lt_min (Real.log_pos (by norm_num)) hc
  have hh := lt_min zero_lt_one hχ
  refine ⟨max (M+F) (Real.exp (min (Real.log 2) c)),min (Real.log 2) c /
    (2*max 1 K)^(min 1 χ),min 1 χ,by positivity,by positivity,hh,?_⟩
  intro p hp T hT hr s c₀
  refine multiplier (K:=K) (iid μ) (Confined μ p hT s c₀ R D) (add_pos hM hF) he hh
    (fun _ _ _ hxy hu => hu.mono hxy) ?_
  intro z hz
  have hx : Real.exp (-Real.log 2*z) ≤ Real.exp (-(min (Real.log 2) c)*z^(min 1 χ)) := by
    simpa only [Real.rpow_one] using
      exp_power_mono he.le (min_le_left ..) (min_le_left 1 χ) hz
  have hy := exp_power_mono he.le (min_le_right ..) (min_le_right 1 χ) hz
  rw [add_mul M F]
  refine le_trans (measureReal_mono ?_ (measure_ne_top _ _)) ((measureReal_union_le _ _).trans
    (add_le_add ((h p hp hT hr s c₀ z hz).trans (mul_le_mul_of_nonneg_left hx hM.le))
      ((hf p hp hT hr s c₀ z hz).trans (mul_le_mul_of_nonneg_left hy hF.le))))
  intro ω hbad
  by_contra hout
  simp only [mem_union,mem_ofPred,not_or,not_not] at hout
  have hz' := zero_le_one.trans hz
  refine hbad ((confined_of_pairs (costScale_pos hμ (hp₀.trans_le hp.1) hT) hθ hd
    (by positivity) hout.1 hout.2).mono ?_)
  unfold K
  rw [add_mul R,div_mul_eq_mul_div,add_mul (N*(1+R)),mul_right_comm N z]
  refine add_le_add (le_mul_of_one_le_right (by linarith : 0 ≤ R) hz)
    (div_le_div_of_nonneg_right (add_le_add le_rfl (max_le
      (mul_le_mul_of_nonneg_right (le_max_left ..) hz')
      ((le_max_right L D).trans (le_mul_of_one_le_right (by positivity) hz)))) hd.le)

end LPP.Layer
