module

public import LPP.SelectedCoordinates.Drift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Combining the errors in the Gaussian integration by parts estimate -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal NNReal

namespace LPP.SelectedCoordinates
open Stationary Profile

variable {ι : Type*} {n : ℕ} {d : ℝ} {r : ι → ℤ} {j l : ℤ}
variable [Fintype ι] [DecidableEq ι] {F G : (ι → ℝ) → ℝ}
    {μ : Measure ℝ} [IsProbabilityMeasure μ] {v C K B : ℝ}
variable {R : Realization μ v} {A S : ℝ}

open ReportRatio (D)
variable {ρ : ℝ}

namespace Controls
variable (h : Controls R d A)
include h

theorem raw_error (he : RecoveryBox.Compares μ R.ν d ρ C n)
    (hC : 0 < C) (hρ : ρ ∈ Ioo (0:ℝ) (1/4)) (hn : 0 < n)
    (hr : ∀ b, |r b| ≤ (n:ℤ)) (a : ι)
    (hf : ContDiff ℝ 1 F) (h₀ : ∀ y, |F y| ≤ 1)
    (hg : ∀ b, ContDiff ℝ 1 (testPartial F b)) (hs : ∀ b y, |testPartial F b y| ≤ S)
    (hb : ∀ b c y, |testPartial (testPartial F b) c y| ≤ B) (hB : 0 ≤ B) (hD : 0 ≤ D μ d) :
    |(∫ σ, Y n d r (H 0 σ) a * F (Y n d r (H 0 σ)) ∂(R.ν:Measure State)) -
      ∑ b, (∑ j, coeff n (D μ d) r a j * coeff n (D μ d) r b j) *
        (∫ σ, testPartial F b (Y n d r (H 0 σ)) ∂(R.ν:Measure State))| ≤
     8*A^3*(Fintype.card ι:ℝ)^2*B / Real.sqrt n +
     (Fintype.card ι:ℝ) * (2 * error n (Fintype.card ι) A C S B ρ + D μ d * S / n) := by
  refine (abs_sub_le _ _ _).trans
    (add_le_add (h.sum_first hn r a (hr a) hf h₀ hg hs hb hB) ?_)
  rw [← Finset.sum_sub_distrib]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  simpa only [sample,Finset.sum_const,Finset.card_univ,nsmul_eq_mul] using
    Finset.sum_le_sum (s:=Finset.univ) fun b _ =>
      h.pair_bound he hC hρ hn hr a b (hg b) (hs b) (hb b) hB hD

end Controls

def estimate (A C Q : ℝ) :=
  (16*C + 4*A^2 + Q) + (16*C + (16*A^3 + 8*A*(4*A+2*A^2)))

theorem estimate_pos {Q : ℝ} (hA : 0 < A) (hC : 0 < C) (hQ : 0 < Q) :
    0 < estimate A C Q := by unfold estimate; positivity

theorem rate {Q m u : ℝ} (hn : 1 ≤ n) (hm : 0 ≤ m) (hS : 0 ≤ S) (hρ : ρ ∈ Ioo (0:ℝ) (1/4))
    (hA : 0 < A) (hC : 0 < C) (hu : 0 ≤ u) (hQ : u ≤ Q) :
    8*A^3*m^2*(2*S^2) / Real.sqrt n +
      m * (2 * error n m A C S (2*S^2) ρ + u*S/n) ≤
    estimate A C Q * (m*S*(n:ℝ)^(-ρ)+m^2*S^2*(n:ℝ)^(-(7/16:ℝ))) := by
  have hn' : (1:ℝ) ≤ n := by exact_mod_cast hn
  have h₁ : (Real.sqrt n)⁻¹ ≤ (n:ℝ)^(-ρ) := by
    rw [Real.sqrt_eq_rpow,← Real.rpow_neg (by positivity)]
    exact Real.rpow_le_rpow_of_exponent_le hn' (by linarith only [hρ.2])
  have h₂ : (n:ℝ)⁻¹ ≤ (n:ℝ)^(-ρ) := by
    rw [← Real.rpow_neg_one]
    exact Real.rpow_le_rpow_of_exponent_le hn' (by linarith only [hρ.2])
  have h₃ : (Real.sqrt n)⁻¹ ≤ (n:ℝ)^(-(7/16:ℝ)) := by
    rw [Real.sqrt_eq_rpow,← Real.rpow_neg (by positivity)]
    exact Real.rpow_le_rpow_of_exponent_le hn' (by norm_num)
  let X := m*S*(n:ℝ)^(-ρ)
  let Y := m^2*S^2*(n:ℝ)^(-(7/16:ℝ))
  have hx : 0 ≤ X := by unfold X; positivity
  have hy : 0 ≤ Y := by unfold Y; positivity
  have hQ' := hu.trans hQ
  let V := 16*A^3 + 8*A*(4*A+2*A^2)
  have hv : 0 ≤ V := by unfold V; positivity
  calc
    _ = (16*C*X + 4*A^2*(m*S*(Real.sqrt n)⁻¹) + u*(m*S*(n:ℝ)⁻¹)) +
        (16*C*Y + V*(m^2*S^2*(Real.sqrt n)⁻¹)) := by
          unfold X Y V error
          ring
    _ ≤ (16*C*X + 4*A^2*X + Q*X) + (16*C*Y + V*Y) := by
      exact add_le_add (add_le_add (add_le_add le_rfl
        (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h₁ (by positivity)) (by positivity)))
        (mul_le_mul hQ (mul_le_mul_of_nonneg_left h₂ (by positivity)) (by positivity) hQ'))
        (add_le_add le_rfl (mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_left h₃ (by positivity)) hv))
    _ = (16*C+4*A^2+Q)*X + (16*C+V)*Y := by ring
    _ ≤ _ := by
      unfold estimate
      rw [add_mul (_+Q)]
      exact add_le_add (mul_le_mul_of_nonneg_left (le_add_of_nonneg_right hy) (by positivity))
        (mul_le_mul_of_nonneg_left (le_add_of_nonneg_left hx) (by positivity))

end LPP.SelectedCoordinates
