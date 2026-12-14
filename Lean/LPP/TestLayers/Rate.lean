module

public import LPP.TestLayers.Group
public import LPP.Annulus.Absorb
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Arbitrary exponential rates for the conditional group costs -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical

namespace LPP.TestLayers
open BlockDensity RewardTubes RewardTrial Annulus Real

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {θ B c A η δ : ℝ}

/-- The short-piece scale is q = max(j₀, j−2), where j = i−m can be negative.
The second summand covers the remaining errors on the finitely many long pieces. -/
def envelope (B c θ δ : ℝ) (j₀ i m : ℕ) : ℝ :=
  B*exp (-c * (2:ℝ)^(θ*(max j₀ (i-(m+2)):ℕ))) + if i ≤ m+j₀+2 then δ else 0

theorem rate (hθ : 0 < θ) (hc : 0 < c) (hB : 0 < B) (hη : 0 < η) (hA : 0 < A) :
    ∀ᶠ j₀ : ℕ in atTop, ∃ δ : ℝ, 0 < δ ∧ ∀ i m : ℕ,
    (1 + 1/share η (lag i m))*envelope B c θ δ j₀ i m ≤
      2*exp (-(2*(A+1))*lag i m) := by
  let R := 1+2*(A+1)
  have hR : 0 < R := by unfold R; positivity
  have hh := absorb hθ zero_lt_one hc hB (by positivity : (0:ℝ) < 1+2/η) (-θ) (8*R)
  obtain ⟨K,hK⟩ := eventually_atTop.mp hh
  filter_upwards [eventually_ge_atTop K,eventually_ge_atTop 1] with j₀ hj hj₀
  let δ := B*exp (-c * (2:ℝ)^(θ*j₀))
  refine ⟨δ,by unfold δ; positivity,?_⟩
  intro i m
  let l := lag i m
  let q := max j₀ (i-(m+2))
  have hq : j₀ ≤ q := le_max_left ..
  have he : l ≤ 8*q := by
    have hq' : i-(m+2) ≤ q := le_max_right ..
    unfold l lag
    omega
  have he' : (l:ℝ) ≤ 8*q := by exact_mod_cast he
  have hd := hK q (hj.trans hq)
  rw [Real.rpow_one,neg_mul,← Real.rpow_add (by norm_num : (0:ℝ)<2),neg_add_cancel,
    Real.rpow_zero,mul_one] at hd
  have hi : 1+1/share η l ≤ (1+2/η)*exp l := by
    rw [share,exp_neg,show 1/(η/2*(exp l)⁻¹) = (2/η)*exp l by field_simp]
    linarith only [one_le_exp_iff.mpr (Nat.cast_nonneg l : (0:ℝ) ≤ l)]
  have hp : envelope B c θ δ j₀ i m ≤ 2*(B*exp (-c * (2:ℝ)^(θ*q))) := by
    unfold envelope
    rw [two_mul]
    apply add_le_add le_rfl
    split
    · next h =>
        have hq' : q = j₀ := max_eq_left (by omega)
        rw [hq']
    · positivity
  have hp' : 0 ≤ envelope B c θ δ j₀ i m := by
    unfold envelope δ
    split <;> positivity
  refine (mul_le_mul hi hp hp' (by positivity)).trans ?_
  calc
    _ = 2*exp l*((1+2/η)*(B*exp (-c * (2:ℝ)^(θ*q)))) := by ring
    _ ≤ 2*exp l*exp (-(8*R)*q) := by gcongr
    _ ≤ _ := by
      rw [mul_assoc,← exp_add]
      refine mul_le_mul_of_nonneg_left (exp_le_exp.mpr ?_) (by norm_num)
      change (l:ℝ) + -(8*R)*q ≤ -(2*(A+1))*l
      have hx := mul_le_mul_of_nonneg_left he' hR.le
      unfold R at *
      linarith only [hx]

end LPP.TestLayers
