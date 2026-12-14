module

public import LPP.SelectedCoordinates.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Brownian coefficients on the union of selected intervals -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal NNReal

namespace LPP.SelectedCoordinates
open Stationary Profile

variable {ι : Type*} {n : ℕ} {d : ℝ} {r : ι → ℤ} {j l : ℤ}

def coeff (n : ℕ) (D : ℝ) (r : ι → ℤ) (a : ι) (j : ↥(Finset.Ico (-(n:ℤ)) n)) : ℝ :=
  Real.sqrt (D / (n:ℝ)) * ψ (r a) j.1

theorem covariance (n : ℕ) {D : ℝ} (hD : 0 ≤ D) (r : ι → ℤ) (a b : ι) :
    (∑ j, coeff n D r a j * coeff n D r b j) =
      D / n * ∑ j ∈ Finset.Ico (-(n:ℤ)) n, ψ (r a) j * ψ (r b) j := by
  rw [Finset.mul_sum,← Finset.sum_coe_sort (Finset.Ico (-(n:ℤ)) n)]
  refine Finset.sum_congr rfl fun j _ => ?_
  unfold coeff
  rw [mul_mul_mul_comm,← sq, Real.sq_sqrt (by positivity)]

end LPP.SelectedCoordinates
