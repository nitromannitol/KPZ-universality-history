module

public import LPP.Priced.CentralPower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Central range of the priced density bound, p. 93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Priced
open LowerTail Shape Directional Contact Layer Slab
open scoped Classical


open Real ProbabilityTheory

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B R c₀ d q A V N c : ℝ}
    {s₀ s t T : ℤ} {hT : 0 < T} {X : Prices}

theorem Prices.prescribed_cdf (hA : 0 < A)
    {i j : ℤ} (hi : i ∈ X.input) (hj : j ∈ X.output)
    (hm : X.m = X.P i + X.Q j) (h : site i s ≤ site j t)
    (hprob : ∀ y : ℝ, 1 ≤ y →
      (iid μ).real {ω | V*y*A < |K ω d q h|} ≤ N * exp (-c*y))
    (b y : ℝ) (hy : 1 ≤ y) (hb : b < -(V*y)) :
    probLE (iid μ) (X.Yreal s t d q A) b ≤ N*exp (-c*y) := by
  refine le_trans (measureReal_mono ?_ (measure_ne_top _ _)) (hprob y hy)
  intro ω he
  have hh : X.Yreal s t d q A ω < -(V*y) := lt_of_le_of_lt he hb
  rw [Yreal,hm,div_lt_iff₀ hA,neg_mul] at hh
  have hl := entry_le_Vreal d q ω hi hj h
  have hk : V*y*A < -K ω d q h := by linarith only [hh,hl]
  exact hk.trans_le (neg_le_abs _)

theorem central_increments (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ K M γ : ℝ, 1 ≤ K ∧ 1 ≤ M ∧ 0 < γ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ R : ℝ, 2 ≤ R → K*R^M ≤ (T:ℝ) →
      ∀ {s₀ s t : ℤ} {c₀ : ℝ} {X : Prices},
      X.InWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s₀ T s t →
      (T:ℝ)/R ≤ (t:ℝ)-s →
      let ν := X.law μ s t (Shape.slope μ p) (price μ p) (costScale μ p hT)
      X.Feasible s t ∧ ∀ a b : ℝ, -((T:ℝ)^γ) ≤ a → a < b →
        cdf ν b - cdf ν a ≤ K*R^M*(b-a) := by
  obtain ⟨C,P,hC,hP,hl⟩ := LowScore.low_score hμ hp₀ hI hα hB
  obtain ⟨Q,N,c,hQ,hN,hc,hp⟩ := prescribed hμ hp₀ hI hα hB
  obtain ⟨F,hF,hf⟩ := absorb_secant hP hc hN
  let K := max (max C N) (max ((C*2^P)^2) (C*F*N^P))
  let M := max (max P Q) (Q*P)
  have hK : 1 ≤ K := (hC.trans (le_max_left ..)).trans (le_max_left ..)
  have hM : 1 ≤ M := (hP.trans (le_max_left ..)).trans (le_max_left ..)
  have hp' := zero_lt_one.trans_le hP
  refine ⟨K,M,1/(2*P),hK,hM,by positivity,?_⟩
  intro p hh T hT hr R hR ht s₀ s t c₀ X hw hg ν
  have hA := costScale_pos hμ (hp₀.trans_le hh.1) hT
  have h₀ := one_le_two.trans hR
  have hr' := zero_lt_one.trans_le h₀
  have hp₁ := zero_lt_one.trans_le hN
  have hk := zero_lt_one.trans_le hK
  have hkr := one_le_rpow h₀ (zero_le_one.trans hM)
  have hK' := le_mul_of_one_le_right hk.le hkr
  have hu : (C*2^P)^2 ≤ (T:ℝ) :=
    ((le_max_left _ _).trans (le_max_right _ _)).trans (hK'.trans ht)
  have lift {u v : ℝ} (hu : u ≤ K) (hv : v ≤ M) : u*R^v ≤ K*R^M :=
    mul_le_mul hu (rpow_le_rpow_of_exponent_le h₀ hv) (by positivity) hk.le
  have hcn : C*R^P ≤ (T:ℝ) :=
    (lift ((le_max_left ..).trans (le_max_left ..))
      ((le_max_left ..).trans (le_max_left ..))).trans ht
  have hnp : N*R^Q ≤ (T:ℝ) :=
    (lift ((le_max_right ..).trans (le_max_left ..))
      ((le_max_right ..).trans (le_max_left ..))).trans ht
  obtain ⟨i,hi,j,hj,hm⟩ := X.m_attained
  have hi' := hw.1 i hi
  have hj' := hw.2 j hj
  obtain ⟨h,hprob⟩ := hp p hh hT hr hR hnp c₀
    ((le_abs_self _).trans (hi'.layer_sub hj')) (by simpa only [layer_site] using hg)
    hi'.2.2 hj'.2.2
  have hfe := Prices.feasible_iff.mpr ⟨i,hi,j,hj,h⟩
  refine ⟨hfe,?_⟩
  intro a b ha hab
  unfold ν
  rw [Prices.cdf_law hfe,Prices.cdf_law hfe]
  let Y := X.Yreal s t (Shape.slope μ p) (price μ p) (costScale μ p hT)
  by_cases hb : b ≤ a+1
  · let S := max R (1-a)
    have hs : R ≤ S := le_max_left ..
    have hsize := central_size hP hC hR hcn hu ha
    have hlow : exp (-(C*S^P)) ≤ probLE (iid μ) Y (a-1) := by
      rw [← neg_mul]
      have hg' := (div_le_div_of_nonneg_left (Int.cast_pos.mpr hT).le hr' hs).trans hg
      refine ((hl p hh hT hr S (hR.trans hs) hsize s₀ c₀ s t hg' hw.ends.1 hw.ends.2).trans
        (hw.low hfe hA hs)).trans (probLE_mono _ _ ?_)
      linarith only [show 1-a ≤ S from le_max_right ..]
    have hx := increment_upper (Prices.cdf_Yreal hμ hfe _ _ hA) hab hlow
    have hpow : R ≤ R^Q := by simpa only [rpow_one] using rpow_le_rpow_of_exponent_le h₀ hQ
    have hv : R ≤ N*R^Q := hpow.trans
      (le_mul_of_one_le_left (by positivity) hN)
    have hz := hf R _ a b (probLE (iid μ) Y b) hR hv hb measureReal_nonneg measureReal_le_one
      (Prices.prescribed_cdf hA hi hj hm h hprob b)
    refine hx.trans (mul_le_mul_of_nonneg_right ?_ (sub_nonneg.mpr hab.le))
    rw [mul_left_comm]
    refine (mul_le_mul_of_nonneg_left hz (zero_le_one.trans hC)).trans ?_
    rw [mul_rpow hp₁.le (by positivity),← rpow_mul hr'.le,← mul_assoc,← mul_assoc]
    exact lift ((le_max_right ..).trans (le_max_right ..)) (le_max_right ..)
  · have h₁ : 1 ≤ K*R^M*(b-a) :=
      one_le_mul_of_one_le_of_one_le (hK.trans hK') (by linarith)
    exact (sub_le_self _ measureReal_nonneg).trans (measureReal_le_one.trans h₁)

end LPP.Priced
