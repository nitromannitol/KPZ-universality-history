module

public import LPP.Layer.Bounded
public import LPP.Layer.Uniform
public import LPP.Layer.Multiplier
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Fixed-radius estimates with a common random multiplier, p. 91 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open Directional Shape Contact LowerTail Slab
open scoped Classical



variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ}

private theorem enlarge {K P F R y χ : ℝ}
    (hK : 1 ≤ K) (hP : 1 ≤ P) (_hF : 0 < F) (hR : 2 ≤ R) (hy : 1 ≤ y) (hχ : 0 < χ) :
    ∃ S : ℝ, R ≤ S ∧ y^((1/(2*P))*χ) ≤ S^χ ∧
      K*S^P ≤ max (K*R^P) (F*(K*R^P)^2)*y ∧
      F*(K*S^P)^2 ≤ max (K*R^P) (F*(K*R^P)^2)*y := by
  have hp := zero_lt_one.trans_le hP
  have hr := one_le_two.trans hR
  have hr' := zero_lt_one.trans_le hr
  have hk := zero_lt_one.trans_le hK
  have hy' := zero_lt_one.trans_le hy
  let u := y^(1/(2*P))
  have hu : 1 ≤ u := Real.one_le_rpow hy (by positivity)
  have hu' := zero_lt_one.trans_le hu
  refine ⟨R*u,le_mul_of_one_le_right hr'.le hu,?_,?_,?_⟩
  · rw [Real.rpow_mul hy'.le]
    exact Real.rpow_le_rpow hu'.le (le_mul_of_one_le_left hu'.le hr) hχ.le
  · rw [Real.mul_rpow hr'.le hu'.le,← mul_assoc]
    refine mul_le_mul (le_max_left ..) ?_ (by positivity) (by positivity)
    unfold u
    rw [← Real.rpow_mul hy'.le]
    simpa only [Real.rpow_one] using Real.rpow_le_rpow_of_exponent_le hy
      (show 1/(2*P)*P ≤ 1 by field_simp; linarith)
  · rw [Real.mul_rpow hr'.le hu'.le,← mul_assoc,mul_pow,← mul_assoc]
    have he : (u^P)^2 = y := by
      unfold u
      rw [← Real.rpow_mul hy'.le,← Real.rpow_mul_natCast hy'.le,
        show 1/(2*P)*P*((2:ℕ):ℝ) = 1 by push_cast; field_simp,Real.rpow_one]
    rw [he]
    exact mul_le_mul_of_nonneg_right (le_max_right ..) hy'.le

/-- The fixed-radius form applies to all communicating pairs, even for
heights too small for automatic communication. -/
theorem fixed_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ D c χ : ℝ, θ ∈ Ioc (0:ℝ) 1 ∧ 0 < D ∧ 0 < c ∧ 0 < χ ∧
      ∀ R : ℝ, 2 ≤ R → ∃ M : ℝ, 0 < M ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ (s : ℤ) (c₀ y : ℝ), 1 ≤ y →
        (iid μ).real {ω | ¬ UniformPairs μ p hT s c₀ R θ (M*y) ω} ≤
          D*Real.exp (-c*y^χ) := by
  obtain ⟨K,P,θ,D,c,χ,hK,hP,hθ,hD,hc,hχ,h⟩ := uniform_pairs hμ hp₀ hI hα hB
  obtain ⟨F,hF,hf⟩ := bounded_uniform hμ hp₀ hI
  have hp := zero_lt_one.trans_le hP
  refine ⟨θ,D,c,1/(2*P)*χ,hθ,hD,hc,by positivity,?_⟩
  intro R hR
  have hr := zero_lt_one.trans_le (one_le_two.trans hR)
  have hk := zero_lt_one.trans_le hK
  refine ⟨max (K*R^P) (F*(K*R^P)^2),by positivity,?_⟩
  intro p hp' T hT hrec s c₀ y hy
  have hA := (costScale_pos hμ (hp₀.trans_le hp'.1) hT).le
  obtain ⟨S,hs,ht,h₁,h₂⟩ := enlarge hK hP hF hR hy hχ
  by_cases hbig : K*S^P ≤ (T:ℝ)
  · obtain ⟨_,hprob⟩ := h p hp' hT hrec S (hR.trans hs) hbig s c₀
    refine (measureReal_mono ?_).trans (hprob.trans (mul_le_mul_of_nonneg_left
      (Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left ht (neg_nonpos.mpr hc.le))) hD.le))
    exact fun ω hbad hu => hbad (UniformPairs.restrict hu hr hs hA h₁)
  have hn : (iid μ) {ω | ¬ UniformPairs μ p hT s c₀ R θ
      (max (K*R^P) (F*(K*R^P)^2)*y) ω} = 0 := by
    apply measure_mono_null (t := {ω | ¬ ∀ u, ω u ∈ Icc (0:ℝ) 1}) _ (ae_iff.mp hμ.ae_weights)
    intro ω hbad hω
    exact hbad ((hf p hp' hT s c₀ R θ hθ ω hω).restrict hr le_rfl hA
      ((mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (Int.cast_pos.mpr hT).le
        (not_le.mp hbig).le 2) hF.le).trans h₂))
  rw [measureReal_def,hn,ENNReal.toReal_zero]
  positivity

theorem fixed_variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ : ℝ, θ ∈ Ioc (0:ℝ) 1 ∧ ∀ R : ℝ, 2 ≤ R →
      ∃ D c χ : ℝ, 0 < D ∧ 0 < c ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ (s : ℤ) (c₀ : ℝ), ∃ X : (Site → ℝ) → ℝ,
        Measurable X ∧ (∀ ω, 1 ≤ X ω) ∧
        (∀ᵐ ω ∂iid μ, UniformPairs μ p hT s c₀ R θ (X ω) ω) ∧
        ∀ z : ℝ, 0 ≤ z → (iid μ).real {ω | z < X ω} ≤ D*Real.exp (-c*z^χ) := by
  obtain ⟨θ,D,c,χ,hθ,hD,hc,hχ,h⟩ := fixed_tail hμ hp₀ hI hα hB
  refine ⟨θ,hθ,?_⟩
  intro R hR
  obtain ⟨M,_,hM⟩ := h R hR
  have hr := zero_lt_one.trans_le (one_le_two.trans hR)
  refine ⟨max D (Real.exp c),c / (2*max 1 M)^χ,χ,by positivity,by positivity,hχ,?_⟩
  intro p hp T hT hr' s c₀
  have hA := (costScale_pos hμ (hp₀.trans_le hp.1) hT).le
  exact multiplier (iid μ) (UniformPairs μ p hT s c₀ R θ) hD hc hχ
    (fun _ _ _ he hh => hh.restrict hr le_rfl hA he) (hM p hp hT hr' s c₀)

end LPP.Layer
