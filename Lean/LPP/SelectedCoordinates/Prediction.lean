module

public import LPP.SelectedCoordinates.Signed
public import LPP.SelectedCoordinates.Covariance
public import LPP.ProfileRate.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # The endpoint terms and the covariance of selected heights -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal NNReal

namespace LPP.SelectedCoordinates
open Stationary Profile

variable {ι : Type*} {n : ℕ} {d : ℝ} {r : ι → ℤ} {j l : ℤ}

open ReportRatio (D δ)

def prediction (d δ u : ℝ) (j l : ℤ) :=
  (1-2*share j l) * (δ*u) - d^2 * share j l * u

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {S u : ℝ}

theorem prediction_eq (μ : Measure ℝ) [IsProbabilityMeasure μ] (d u : ℝ) (j l : ℤ) :
    prediction d (δ μ d) u j l - prediction d (δ μ d) u j 0 - D μ d * u * ψ l j =
      D μ d * u / 2 * ((if j=l then 1 else 0) - (if j=0 then 1 else 0)) := by
  rw [← ψ_diff]
  unfold prediction D
  rw [show share j l = share j 0 + - (ψ l j + ψ l (j-1))/2 from
    by linarith only [share_sub l j]]
  ring

theorem avg_point (n : ℕ) (t l : ℤ) (c : ℝ) :
    |avg n t (fun j => c * (if j=l then 1 else 0))| ≤ |c|/n := by
  rw [avg,abs_div,abs_of_nonneg (Nat.cast_nonneg n : (0:ℝ) ≤ n)]
  refine div_le_div_of_nonneg_right ?_ (Nat.cast_nonneg _)
  simp only [mul_ite,mul_one,mul_zero,Finset.sum_ite_eq']
  split
  · rw [abs_mul]
    exact mul_le_of_le_one_left (abs_nonneg _) (abs_ψ t l)
  simp

theorem prediction_covariance (hD : 0 ≤ D μ d) (hu : |u| ≤ S)
    (n : ℕ) (r : ι → ℤ) (a b : ι) :
    |avg n (r a) (fun j => prediction d (δ μ d) u j (r b)) -
      avg n (r a) (fun j => prediction d (δ μ d) u j 0) -
      (∑ j, coeff n (D μ d) r a j * coeff n (D μ d) r b j) * u| ≤ D μ d * S / n := by
  have hc : (∑ j, coeff n (D μ d) r a j * coeff n (D μ d) r b j) * u =
      avg n (r a) (fun j => D μ d * u * ψ (r b) j) := by
    rw [covariance n hD,avg_scale,avg,stations]
    ring
  rw [hc,← avg_sub,← avg_sub]
  simp_rw [prediction_eq,mul_sub]
  rw [avg_sub]
  refine (abs_sub ..).trans ((add_le_add (avg_point n (r a) (r b) (D μ d*u/2))
    (avg_point n (r a) 0 (D μ d*u/2))).trans ?_)
  rw [← add_div,abs_div,abs_mul,abs_of_nonneg hD,abs_of_pos (by norm_num : (0:ℝ)<2)]
  exact div_le_div_of_nonneg_right ((show D μ d * |u| / 2 + D μ d * |u| / 2 =
    D μ d * |u| by ring).trans_le (mul_le_mul_of_nonneg_left hu hD)) (Nat.cast_nonneg _)

end LPP.SelectedCoordinates
