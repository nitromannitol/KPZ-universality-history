module

public import LPP.SelectedCoordinates.Action
public import LPP.SelectedCoordinates.Term
public import LPP.SelectedCoordinates.Prediction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Error for each coefficient in the integration by parts formula -/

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

open ReportRatio (D δ)
variable {ρ : ℝ} {t : ℤ}

def error (n : ℕ) (m A C S B ρ : ℝ) :=
  C * (8*(n:ℝ)^(-ρ)*S + 4*((n:ℝ)^(-(7/16:ℝ))*(m*B))) +
    (2*A^2*S / Real.sqrt n + (2*A)*((4*A+2*A^2)*m*B / Real.sqrt n))

theorem avg_pred (n : ℕ) (t l : ℤ) (d z u : ℝ) :
    avg n t (fun j => prediction d z u j l) =
      avg n t (fun j => (1-2*share j l)*(z*u)) -
        d^2 * avg n t (fun j => share j l) * u := by
  unfold prediction
  rw [avg_sub]
  congr 1
  simp_rw [show ∀ j, d^2 * share j l * u = d^2 * u * share j l by intro j; ring]
  rw [avg_scale]
  ring

theorem abs_diff_pair {x y z w K L : ℝ} (h : |x-z| ≤ K) (h' : |y-w| ≤ L) :
    |x-y-(z-w)| ≤ K+L := by
  rw [sub_sub_sub_comm]
  exact (abs_sub ..).trans (add_le_add h h')

namespace Controls
variable (h : Controls R d A)
include h

theorem drift_bound (he : RecoveryBox.Compares μ R.ν d ρ C n)
    (hC : 0 < C) (hρ : ρ ∈ Ioo (0:ℝ) (1/4)) (hn : 0 < n)
    (hr : ∀ b, |r b| ≤ (n:ℤ)) (ht : |t| ≤ (n:ℤ)) (hl : |l| ≤ (n:ℤ))
    (hg : ContDiff ℝ 1 G) (hs : ∀ y, |G y| ≤ S)
    (hb : ∀ b y, |testPartial G b y| ≤ B) (hB : 0 ≤ B) :
    |drift μ R.ν n d r G t l -
      avg n t (fun j => prediction d (δ μ d)
        (∫ σ, sample n d r G σ ∂(R.ν:Measure State)) j l)| ≤
    error n (Fintype.card ι) A C S B ρ := by
  unfold drift correction
  rw [avg_sub,avg_pred]
  exact abs_diff_pair (avg_action he hC (window_normalized d hr hg hs hb hB) hρ hn t hl)
    (h.term_bound ht hn r l hg hs hb hB)

theorem pair_bound (he : RecoveryBox.Compares μ R.ν d ρ C n)
    (hC : 0 < C) (hρ : ρ ∈ Ioo (0:ℝ) (1/4)) (hn : 0 < n)
    (hr : ∀ b, |r b| ≤ (n:ℤ)) (a b : ι)
    (hg : ContDiff ℝ 1 G) (hs : ∀ y, |G y| ≤ S)
    (hb : ∀ b y, |testPartial G b y| ≤ B) (hB : 0 ≤ B) (hD : 0 ≤ D μ d) :
    |drift μ R.ν n d r G (r a) (r b) - drift μ R.ν n d r G (r a) 0 -
      (∑ j, coeff n (D μ d) r a j * coeff n (D μ d) r b j) *
        (∫ σ, sample n d r G σ ∂(R.ν:Measure State))| ≤
    2 * error n (Fintype.card ι) A C S B ρ + D μ d * S / n := by
  have hu : |∫ σ, sample n d r G σ ∂(R.ν:Measure State)| ≤ S := by
    rw [← Real.norm_eq_abs]
    refine (norm_integral_le_of_norm_le_const (μ:=(R.ν:Measure State))
      (C:=S) (ae_of_all _ fun σ => by rw [Real.norm_eq_abs]; exact hs _)).trans ?_
    simp
  rw [two_mul (error ..)]
  exact (abs_sub_le _ _ _).trans (add_le_add
    (abs_diff_pair (h.drift_bound he hC hρ hn hr (hr a) (hr b) hg hs hb hB)
      (h.drift_bound he hC hρ hn hr (hr a) (by simp) hg hs hb hB))
    (prediction_covariance hD hu n r a b))

end Controls
end LPP.SelectedCoordinates
