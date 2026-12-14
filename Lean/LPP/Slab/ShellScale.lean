module

public import LPP.Slab.Scale
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Comparing the cost scale with the outer radius of a shell, p. 74 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ ε : ℝ}

private theorem shell_cost (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) :
    ∃ B β : ℝ, 0 < B ∧ β ∈ Ioo (1/2:ℝ) 1 ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {m : ℤ} (hm : 0 < m) (i : ℕ),
        Λ μ p ((2:ℝ)^(i+1)*width μ p hm) ≤ B * ((2:ℝ)^i)^β * costScale μ p hm := by
  obtain ⟨_,D,β,_,hD,hβ,hpow⟩ := Λ_power hμ hp₀ hI
  obtain ⟨C,hC,hscale⟩ := Λ_width hμ hp₀ hI
  have hD' := zero_lt_one.trans_le hD
  have hC' := zero_lt_one.trans_le hC
  refine ⟨D * (2:ℝ)^β * C,β,by positivity,hβ,?_⟩
  intro p hp m hm i
  have hw : 1 ≤ (width μ p hm : ℝ) := by
    exact_mod_cast Nat.succ_le_of_lt (widthAt_pos hμ (hp₀.trans_le hp.1) (le_refl (costScale μ p hm)))
  have h := (hpow p hp hw (le_mul_of_one_le_left (zero_le_one.trans hw)
    (one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2) (n := i+1)))).2
  rw [mul_div_cancel_right₀ _ (zero_lt_one.trans_le hw).ne', pow_succ,
    Real.mul_rpow (by positivity) (by norm_num)] at h
  refine h.trans ?_
  exact (mul_le_mul_of_nonneg_left (hscale p hp hm).2 (by positivity)).trans_eq (by ring)

private theorem shell_cover {w : ℕ} (hw : 0 < w) (k : ℕ) :
    ∃ i : ℕ, k ≤ 2^(i+1)*w ∧ (2:ℝ)^i ≤ max 1 ((k:ℝ)/w) := by
  have hw' : (0:ℝ) < w := Nat.cast_pos.mpr hw
  obtain ⟨i,h₁,h₂⟩ := exists_nat_pow_near (le_max_left (1:ℝ) ((k:ℝ)/w))
    (by norm_num : (1:ℝ) < 2)
  refine ⟨i,?_,h₁⟩
  exact_mod_cast (div_le_iff₀ hw').mp ((le_max_right ..).trans h₂.le)

private theorem shell_interpolate {x z r d β γ : ℝ}
    (hx : 0 < x) (hz : 1 ≤ z) (hr : x ≤ max 1 r)
    (hd : 0 ≤ d) (hd₁ : d ≤ 1) (hdε : d ≤ ε) (hε : 0 < ε)
    (hβ : 0 < β) (hγ : 0 < γ) (he : γ+γ+β = 1) (hr' : 0 ≤ r) :
    d * z^γ * x^γ * x^β ≤ z + ε*r := by
  let M := max z x
  have hz' := zero_lt_one.trans_le hz
  have hm : 0 < M := hz'.trans_le (le_max_left ..)
  have h₁ := Real.rpow_le_rpow hz'.le (le_max_left z x) hγ.le
  have h₂ := Real.rpow_le_rpow hx.le (le_max_right z x) hγ.le
  have h₃ := Real.rpow_le_rpow hx.le (le_max_right z x) hβ.le
  have hmx : d * M ≤ z + ε*r := by
    have hu : M ≤ max z r := max_le (le_max_left ..)
      (hr.trans (max_le_max_right _ hz))
    refine (mul_le_mul_of_nonneg_left hu hd).trans ?_
    rcases le_total z r with ht | ht
    · rw [max_eq_right ht]
      exact (mul_le_mul_of_nonneg_right hdε hr').trans (le_add_of_nonneg_left hz'.le)
    · rw [max_eq_left ht]
      exact (mul_le_of_le_one_left hz'.le hd₁).trans
        (le_add_of_nonneg_right (mul_nonneg hε.le hr'))
  calc
    _ ≤ d * M^γ * M^γ * M^β :=
      mul_le_mul (mul_le_mul (mul_le_mul_of_nonneg_left h₁ hd) h₂
        (by positivity) (by positivity)) h₃ (by positivity) (by positivity)
    _ = d * M := by
      rw [mul_assoc d, mul_assoc d, ← Real.rpow_add hm, ← Real.rpow_add hm, he, Real.rpow_one]
    _ ≤ _ := hmx

/-- A shell can always be selected so that a penalized excess implies
an excess at the dyadic radius. Both the level and the shell index
increase the threshold in units of the scale at that radius. -/
theorem shell_scale (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hε : 0 < ε) :
    ∃ d γ : ℝ, 0 < d ∧ 0 < γ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {m : ℤ} (hm : 0 < m) (z : ℝ), 1 ≤ z → ∀ k : ℕ, ∃ i : ℕ,
        k ≤ 2^(i+1)*width μ p hm ∧
        d * z^γ * ((2:ℝ)^i)^γ * Λ μ p ((2:ℝ)^(i+1)*width μ p hm) ≤
          (z + ε*k/width μ p hm) * costScale μ p hm := by
  obtain ⟨B,β,hB,hβ,h⟩ := shell_cost hμ hp₀ hI
  let γ := (1-β)/2
  have hγ : 0 < γ := by unfold γ; linarith only [hβ.2]
  let d := min 1 ε
  have hd : 0 < d := lt_min zero_lt_one hε
  refine ⟨d/B,γ,by positivity,hγ,?_⟩
  intro p hp m hm z hz k
  have hp' := hp₀.trans_le hp.1
  have hz' := zero_lt_one.trans_le hz
  have hw : 0 < width μ p hm := widthAt_pos hμ hp' le_rfl
  obtain ⟨i,hi,hr⟩ := shell_cover hw k
  refine ⟨i,hi,?_⟩
  have hu := shell_interpolate (by positivity : 0 < (2:ℝ)^i) hz hr hd.le
    (min_le_left ..) (min_le_right ..) hε (lt_trans (by norm_num) hβ.1)
    hγ (by unfold γ; ring) (by positivity)
  rw [← mul_div_assoc] at hu
  refine (mul_le_mul_of_nonneg_left (h p hp hm i) (by positivity)).trans ?_
  exact le_trans (le_of_eq (by field_simp))
    (mul_le_mul_of_nonneg_right hu (costScale_pos hμ hp' hm).le)

end LPP.Slab
