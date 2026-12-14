module

public import LPP.Record.EnvelopeBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A uniform exponential moment for all translated slab scores, p. 80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Record
open Stationary LowerTail Shape Tube

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p ρ c θ B K : ℝ} {H : ℤ}
  {hH : 0 < H} {ν : ProbabilityMeasure State}

/-- The quantitative form of (3.17) for a full-height connection. -/
theorem uniform_envelopePeak (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ c θ B : ℝ, 0 < c ∧ 0 < θ ∧ 0 < B ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
      (∫⁻ ω, envelopePeak μ p hH c θ ω ∂iid μ) ≤ ENNReal.ofReal B := by
  obtain ⟨R, _, hν⟩ := exists_outerSlope_bound hμ hp₀
  obtain ⟨θ, c, hθ, hc, ht⟩ := uniform_deviation hμ hp₀ hI
  let δ := θ*c/2
  have hδ : 0 < δ := by unfold δ; positivity
  have he : 2*δ = θ*c := by unfold δ; ring
  refine ⟨c, θ, Real.exp (2*δ*R)*(restBound*12),hc,hθ,
    mul_pos (Real.exp_pos _) (mul_pos restBound_pos (by norm_num)),?_⟩
  intro p hp H hH
  have hw : 0 < width μ p hH := widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl
  have hb := (ht p hp hH (A := costScale μ p hH) le_rfl).2
  unfold envelopePeak
  rw [← he] at hb ⊢
  exact strip_first_mean hH hw hδ.le (hν p hp.1 hH) hb 0

private theorem lintegral_envelope (hθ : 0 < θ) (hB : 0 < B)
    (hshift : envelopeShift μ p hH ρ c ≤ K)
    (hm : (∫⁻ ω, envelopePeak μ p hH c θ ω ∂iid μ) ≤ ENNReal.ofReal B) :
    (∫⁻ ω, ENNReal.ofReal (Real.exp (θ * envelope μ p hH ρ c θ ω)) ∂iid μ) ≤
      ENNReal.ofReal (Real.exp (θ*K) * (1+B)) := by
  let f := envelopePeak μ p hH c θ
  have hf : Measurable f := measurable_envelopePeak ..
  have hu (ω : Site → ℝ) : ENNReal.ofReal (Real.exp (θ * envelope μ p hH ρ c θ ω)) ≤
      ENNReal.ofReal (Real.exp (θ*K)) * (1 + f ω) := by
    unfold envelope
    rw [mul_add, mul_div_cancel₀ _ hθ.ne',Real.exp_add,Real.exp_log (by positivity),
      ENNReal.ofReal_mul (Real.exp_pos _).le,
      ENNReal.ofReal_add zero_le_one ENNReal.toReal_nonneg,ENNReal.ofReal_one]
    exact mul_le_mul' (ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr
      (mul_le_mul_of_nonneg_left hshift hθ.le))) (add_le_add le_rfl ENNReal.ofReal_toReal_le)
  refine (lintegral_mono hu).trans ?_
  rw [lintegral_const_mul _ (show Measurable fun ω => 1 + f ω from measurable_const.add hf),lintegral_add_left measurable_const,
    lintegral_const,measure_univ,mul_one,ENNReal.ofReal_mul (Real.exp_pos _).le,
    ENNReal.ofReal_add zero_le_one hB.le,ENNReal.ofReal_one]
  exact mul_le_mul' le_rfl (add_le_add le_rfl hm)

/-- The exponential bound and simultaneous finiteness for all the
possible integer indices, including random choices among them. -/
theorem uniform_Y (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ c θ M : ℝ, 0 < c ∧ 0 < θ ∧ 1 ≤ M ∧ ∀ p ∈ Icc p₀ p₁, ∀ ρ ∈ contacts μ p,
      ∀ {H : ℤ} (hH : 0 < H) {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
        (∀ (l : ℕ) (k : ℤ),
          (∫⁻ s, ENNReal.ofReal (Real.exp (θ * Y μ p hH ρ c θ l k s)) ∂(ν : Measure State))
            ≤ ENNReal.ofReal M) ∧
        (∀ᵐ s ∂(ν : Measure State), ∀ (l : ℕ) (k : ℤ),
          envelopePeak μ p hH c θ (slabField H ρ (width μ p hH) l k s) < ∞) := by
  obtain ⟨c,θ,B,hc,hθ,hB,hpeak⟩ := uniform_envelopePeak hμ hp₀ hI
  obtain ⟨D,_,_,hD,_,_,hd⟩ := contact_estimates hμ hp₀ hI
  let K := c * (1+D)
  refine ⟨c,θ,max 1 (Real.exp (θ*K) * (1+B)),hc,hθ,le_max_left ..,?_⟩
  intro p hp ρ hρ H hH ν hν
  have hm := hpeak p hp hH
  have hw : 0 < (width μ p hH:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hs : envelopeShift μ p hH ρ c ≤ K := mul_le_mul_of_nonneg_left
    (add_le_add le_rfl ((div_le_iff₀ hw).mpr ((hd p hp hH le_rfl).2.2 ρ hρ).1)) hc.le
  constructor
  · intro l k
    have hmap := slabField_preserving hν H ρ (width μ p hH) l k
    have he : Measurable (fun ω => ENNReal.ofReal (Real.exp
        (θ * envelope μ p hH ρ c θ ω))) :=
      (measurable_const.mul (measurable_envelope ..)).exp.ennreal_ofReal
    exact (hmap.lintegral_comp he).trans_le ((lintegral_envelope hθ hB hs hm).trans
      (ENNReal.ofReal_le_ofReal (le_max_right ..)))
  · have hf := ae_lt_top (measurable_envelopePeak μ p hH c θ)
      (ne_top_of_le_ne_top ENNReal.ofReal_ne_top hm)
    exact ae_all_iff.mpr fun l => ae_all_iff.mpr fun k =>
      (slabField_preserving hν H ρ (width μ p hH) l k).quasiMeasurePreserving.ae hf

end LPP.Record

