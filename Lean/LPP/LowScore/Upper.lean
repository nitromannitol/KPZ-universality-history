module

public import LPP.Layer.UniformAnchor
public import LPP.Paths.Influence
import Mathlib.Tactic.Linarith

/-! # A decreasing upper-envelope event of probability at least one half -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.LowScore
open Layer Shape LowerTail Directional Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ}
  {s T : ℤ} {hT : 0 < T} {θ d X R c : ℝ} {ω : Site → ℝ}

theorem measurableSet_upper (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (hT : 0 < T) (s : ℤ) (c θ d X : ℝ) :
    MeasurableSet {ω | Upper μ p hT s c θ d X ω} := by
  simp only [Upper,ofPred_forall]
  repeat' (apply MeasurableSet.iInter; intro)
  exact measurableSet_le (((Path.measurable_arrival _).sub measurable_const).sub
    measurable_const |>.div_const _) measurable_const

theorem isLowerSet_upper (hA : 0 < costScale μ p hT) (s : ℤ) (c θ d X : ℝ) :
    IsLowerSet {ω | Upper μ p hT s c θ d X ω} := by
  intro ω η h he a b π hs ht hab y hy
  exact (div_le_div_of_nonneg_right (sub_le_sub (sub_le_sub (π.monotone_arrival h)
    le_rfl) le_rfl) hA.le).trans (he π hs ht hab y hy)

theorem upper_half (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ d X : ℝ, 0 < θ ∧ 0 < d ∧ 0 < X ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ (s : ℤ) (c : ℝ), 1/2 ≤ (iid μ).real {ω | Upper μ p hT s c θ d X ω} := by
  obtain ⟨θ,d,K,M,hθ,hd,hK,hM,h⟩ := upper_tail hμ hp₀ hI hα hB
  have hl : 0 < Real.log 2 := Real.log_pos (by norm_num)
  let z := max 1 (Real.log (2*M) / Real.log 2)
  have hz : 1 ≤ z := le_max_left ..
  have hz' := zero_lt_one.trans_le hz
  have he : M*Real.exp (-Real.log 2*z) ≤ 1/2 := by
    rw [neg_mul,Real.exp_neg,← div_eq_mul_inv,div_le_div_iff₀ (by positivity) (by norm_num),one_mul]
    rw [mul_comm,← Real.log_le_iff_le_exp (by positivity)]
    exact (div_le_iff₀' hl).mp (le_max_right ..)
  refine ⟨θ,d,K*z,hθ,hd,by positivity,?_⟩
  intro p hp T hT hrec s c
  have hf : (iid μ).real {ω | Upper μ p hT s c θ d (K*z) ω}ᶜ ≤ 1/2 :=
    (h p hp hT hrec s c z hz).trans he
  rw [measureReal_compl (measurableSet_upper ..),probReal_univ] at hf
  linarith only [hf]

/-- On the upper event every segment with either end in the window
has a uniform linear-in-radius upper bound. -/
theorem segment_bound (hu : Upper μ p hT s c θ d X ω)
    (hA : 0 < costScale μ p hT) (hθ : 0 < θ) (hd : 0 < d) (hX : 0 < X)
    (hR : 1 ≤ R) {a b : Site} (π : Path a b) (hs : s ≤ layer a) (ht : layer b ≤ s+T)
    (y : Site) (hy : y = a ∨ y = b)
    (hx : |x (fraction (Contact.ρ μ p)) c (width μ p hT) y| ≤ R) :
    π.centeredArrival ω (Shape.slope μ p) (price μ p) ≤ 2*X*R*costScale μ p hT := by
  apply (div_le_iff₀ hA).mp
  refine (hu.coarse hθ hd hX.le π hs ht y hy).trans ?_
  refine (sub_le_self _ (mul_nonneg hd.le (diam_nonneg ..))).trans ?_
  linarith only [mul_le_mul_of_nonneg_left (add_le_add hR hx) hX.le]

/-- A path whose score exceeds the target cannot leave this larger strip. -/
theorem confined (hu : Upper μ p hT s c θ d X ω)
    (hA : 0 < costScale μ p hT) (hθ : 0 < θ) (hd : 0 < d) (hX : 0 < X)
    (hR : 1 ≤ R) {a b : Site} (π : Path a b) (hs : s ≤ layer a) (ht : layer b ≤ s+T)
    (hx : |x (fraction (Contact.ρ μ p)) c (width μ p hT) a| ≤ R)
    (hπ : -R*costScale μ p hT < π.centeredArrival ω (Shape.slope μ p) (price μ p)) :
    ∀ z, π.Visits z →
      |x (fraction (Contact.ρ μ p)) c (width μ p hT) z| ≤ (1+(2*X+1)/d)*R := by
  intro z hz
  have he := ((lt_div_iff₀ hA).mpr hπ).trans_le (hu.coarse hθ hd hX.le π hs ht a (.inl rfl))
  have hlen : diam (fraction (Contact.ρ μ p)) (width μ p hT) π ≤ (2*X+1)/d*R := by
    rw [div_mul_eq_mul_div,le_div_iff₀ hd]
    linarith only [he,mul_le_mul_of_nonneg_left (add_le_add hR hx) hX.le]
  have hm := (abs_sub_le_diam (fraction (Contact.ρ μ p)) c (width μ p hT)
    π hz π.visits_start).trans hlen
  rw [add_mul,one_mul,add_comm]
  let f := x (fraction (Contact.ρ μ p)) c (width μ p hT)
  have h := abs_sub_le (f z) (f a) 0
  rw [sub_zero,sub_zero] at h
  exact h.trans (add_le_add hm hx)

end LPP.LowScore
