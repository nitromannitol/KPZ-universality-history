module

public import LPP.Rectangles.Basic
public import LPP.Layer.Confinement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Reduction of the two disjoint path counts to the common event -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Rectangles
open Layer HighPaths Shape LowerTail Directional Contact Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B R : ℝ}
    {s T : ℤ} {hT : 0 < T} {c₀ θ d X Y ξ Z R' : ℝ} {ω : Site → ℝ}

/-- The upper bound for each suffix uses only its terminal station. -/
theorem eligible_good (hA : 0 < costScale μ p hT) (hθ : 0 < θ) (hd : 0 < d)
    (hX : 0 ≤ X) (hr : R ≤ R') (hr' : 1 ≤ R') (hu : Upper μ p hT s c₀ θ d X ω)
    (hl : UniformPairs μ p hT s c₀ R' ξ Y ω)
    (h₁ : max Y R ≤ Z) (h₂ : X*(1+R') ≤ Z) (h₃ : R'+(X*(1+R')+max Y R)/d ≤ Z)
    {a b : Site} {π : Path a b}
    (h : Eligible ω (Shape.slope μ p) (price μ p) (fraction (ρ μ p)) c₀
      (width μ p hT) (costScale μ p hT) R s T π) :
    Good ω (Shape.slope μ p) (price μ p) (fraction (ρ μ p)) c₀
      (width μ p hT) (costScale μ p hT) Z s T π := by
  obtain ⟨ha,hb,hx,hy,hs⟩ := h
  have hi : inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R' s T a :=
    ⟨ha.ge,by omega,hx.trans hr⟩
  have hj : inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R' s T b :=
    ⟨by omega,hb.le,hy.trans hr⟩
  have ht : (T:ℝ)/R' ≤ (layer b:ℝ)-layer a := by
    rw [hb,ha,Int.cast_add,add_sub_cancel_left]
    exact div_le_self (by positivity) hr'
  refine ⟨ha,hb,?_,?_,?_⟩
  · intro z hz
    exact ((confined_of_pairs (D:=R) hA hθ hd hX hu hl) π hi hj ht
      (hs.imp_right (le_div_iff₀ hA).mpr) hz).2.2.trans h₃
  · rcases hs with hs | hs
    · rw [← K_eq_geodesic_score ω _ _ π.le hs,neg_mul]
      exact (neg_le_neg (mul_le_mul_of_nonneg_right ((le_max_left ..).trans h₁) hA.le)).trans
        (abs_le.mp (hl.score a b hi hj ht π.le)).1
    · exact (mul_le_mul_of_nonneg_right (neg_le_neg ((le_max_right ..).trans h₁)) hA.le).trans hs
  · intro z τ σ _
    refine (div_le_iff₀ hA).mp ((hu.coarse hθ hd hX σ
      (hi.1.trans (layer_mono τ.le)) hj.2.1 b (.inr rfl)).trans ?_)
    exact (sub_le_self _ (mul_nonneg hd.le (diam_nonneg ..))).trans
      ((mul_le_mul_of_nonneg_left (add_le_add le_rfl hj.2.2) hX).trans h₂)

theorem configurations_except_many (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 1 ≤ R) :
    ∃ C c χ : ℝ, 0 < C ∧ 0 < c ∧ 0 < χ ∧
    ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
    ∀ (s : ℤ) (c₀ : ℝ) (k : ℕ) (z : ℝ), 0 ≤ z →
      let v := fraction (ρ μ p)
      let W := (width μ p hT:ℝ)
      let A := costScale μ p hT
      (iid μ).real (Configurations (Shape.slope μ p) (price μ p) v c₀ W A R s T k \
        Many (Shape.slope μ p) (price μ p) v c₀ W A z s T k) ≤ C*Real.exp (-c*z^χ) := by
  obtain ⟨θ,d,N,M,hθ,hd,hN,hM,h⟩ := upper_tail hμ hp₀ hI hα hB
  obtain ⟨ξ,F,c,χ,_,hF,hc,hχ,h'⟩ := fixed_tail hμ hp₀ hI hα hB
  let r := max 2 R
  have hr : R ≤ r := le_max_right ..
  have hr' := zero_lt_one.trans_le hR
  have hr'' := hr'.trans_le hr
  obtain ⟨L,hL,hf⟩ := h' r (le_max_left ..)
  let J := max L R
  let U := N*(1+r)
  let K := max (max J U) (r+(U+J)/d)
  have hK : 0 < K := by unfold K U J; positivity
  have he : 0 < min (Real.log 2) c := lt_min (Real.log_pos (by norm_num)) hc
  have hh := lt_min zero_lt_one hχ
  refine ⟨max (M+F) (Real.exp (min (Real.log 2) c)),min (Real.log 2) c /
    K^(min 1 χ),min 1 χ,by positivity,by positivity,hh,?_⟩
  intro p hp T hT hrec s c₀ k z hz v W A
  refine rescale_stretched_tail hK he hh (fun y =>
    (iid μ).real (Configurations (Shape.slope μ p) (price μ p) v c₀ W A R s T k \
      Many (Shape.slope μ p) (price μ p) v c₀ W A y s T k))
    (fun _ => measureReal_le_one) ?_ z hz
  intro y hy
  have hx : Real.exp (-Real.log 2*y) ≤ Real.exp (-(min (Real.log 2) c)*y^(min 1 χ)) := by
    simpa only [Real.rpow_one] using exp_power_mono he.le (min_le_left ..) (min_le_left 1 χ) hy
  have hy' := exp_power_mono he.le (min_le_right ..) (min_le_right 1 χ) hy
  rw [add_mul M F]
  refine le_trans (measureReal_mono ?_ (measure_ne_top _ _)) ((measureReal_union_le _ _).trans
    (add_le_add ((h p hp hT hrec s c₀ y hy).trans (mul_le_mul_of_nonneg_left hx hM.le))
      ((hf p hp hT hrec s c₀ y hy).trans (mul_le_mul_of_nonneg_left hy' hF.le))))
  rintro ω ⟨⟨a,b,π,hπ,hdj⟩,hbad⟩
  by_contra hout
  simp only [mem_union,mem_ofPred,not_or,not_not] at hout
  have hy₀ := zero_le_one.trans hy
  have hJ : max (L*y) R ≤ J*y :=
    max_le (mul_le_mul_of_nonneg_right (le_max_left ..) hy₀)
      ((le_max_right L R).trans (le_mul_of_one_le_right (by positivity) hy))
  have hU : N*y*(1+r) = U*y := mul_right_comm ..
  apply hbad
  refine ⟨a,b,π,fun i => eligible_good (costScale_pos hμ (hp₀.trans_le hp.1) hT) hθ hd
    (by positivity) hr (hR.trans hr) hout.1 hout.2 ?_ ?_ ?_ (hπ i),hdj⟩
  · exact hJ.trans (mul_le_mul_of_nonneg_right
      ((le_max_left J U).trans (le_max_left ..)) hy₀)
  · exact hU.le.trans (mul_le_mul_of_nonneg_right
      ((le_max_right J U).trans (le_max_left ..)) hy₀)
  · refine le_trans ?_ (mul_le_mul_of_nonneg_right (le_max_right ..) hy₀)
    rw [add_mul r,div_mul_eq_mul_div,add_mul U,hU]
    exact add_le_add (le_mul_of_one_le_right hr''.le hy)
      (div_le_div_of_nonneg_right (add_le_add le_rfl hJ) hd.le)

end LPP.Rectangles
