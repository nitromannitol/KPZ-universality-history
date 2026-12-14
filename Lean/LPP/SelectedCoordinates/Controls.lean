module

public import LPP.SelectedCoordinates.Average
public import LPP.SelectedCoordinates.Moment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Uniform estimates used on a fixed band of slopes -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal NNReal

namespace LPP.SelectedCoordinates
open Stationary Profile

variable {ι : Type*} {n : ℕ} {d : ℝ} {r : ι → ℤ} {j l : ℤ}

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v A S : ℝ} {R : Realization μ v}

structure Controls (R : Realization μ v) (d A : ℝ) : Prop where
  cond : ConditionB μ
  slope : Shape.slope μ R.p = d
  maxBound : R.C * 4 + |d| ≤ A
  one : 1 ≤ A
  mass : ∀ j l, (Dij μ R.ν j l (fun _ => 1)).toReal ≤ A

namespace Controls

variable (h : Controls R d A)
include h

theorem pos : 0 < A := zero_lt_one.trans_le h.one

theorem abs_d : |d| ≤ A := (le_add_of_nonneg_left
  (mul_nonneg R.constant_pos.le (by norm_num : (0:ℝ) ≤ 4))).trans h.maxBound

theorem j_moment (j : ℤ) :
    Moment (R.ν : Measure State) 4 (J j) A := by
  refine ⟨h.pos.le,measurable_J j,le_trans ?_ (ENNReal.ofReal_le_ofReal h.maxBound)⟩
  exact eLpNorm_J_le R.maximal R.constant_pos.le (le_of_eq (congrArg abs h.slope)) j

theorem j_two (j : ℤ) :
    Moment (R.ν : Measure State) 2 (J j) A :=
  (h.j_moment j).lower (by norm_num)

theorem z_moment (hi : |j| ≤ (n:ℤ)) :
    Moment (R.ν : Measure State) 2 (Z d j) (A * Real.sqrt n) := by
  have ht : |(j:ℝ)| ≤ n := by exact_mod_cast hi
  have hb : R.C * 2 ≤ A := by linarith only [R.constant_pos,h.maxBound,abs_nonneg d]
  have h₀ := h.pos
  refine ⟨by positivity,measurable_Z ..,?_⟩
  have hk := eLpNorm_Z R.maximal j (show (1:ℝ) ≤ 2 by norm_num)
  rw [h.slope] at hk
  exact (show _ ≤ ENNReal.ofReal (R.C * 2 * Real.sqrt |(j:ℝ)|) by simpa using hk).trans
    (ENNReal.ofReal_le_ofReal (mul_le_mul hb (Real.sqrt_le_sqrt ht)
      (Real.sqrt_nonneg _) h.pos.le))

theorem radius_moment [Fintype ι] (n : ℕ) (r : ι → ℤ) :
    Moment (R.ν : Measure State) 4 (radius n r)
      ((Real.sqrt n)⁻¹ * (Fintype.card ι * (A+A))) := by
  have ha := Moment.sum (S:=Finset.univ) (X:=fun i σ => |J (r i) σ| + |J 0 σ|)
    (by norm_num : (1:ℝ≥0∞) ≤ 4)
    (fun i _ => (h.j_moment (r i)).absolute.add (h.j_moment 0).absolute (by norm_num))
  unfold radius
  simpa only [Finset.card_univ,div_eq_inv_mul] using
    ha.scale (inv_nonneg.mpr (Real.sqrt_nonneg n))

theorem action_bound {T : Row → ℝ} (hb : ∀ h, |T h| ≤ S) (j l : ℤ) :
    |action μ R.ν j l T| ≤ A*S + A*S := by
  have he (j l : ℤ) : |signedD μ R.ν j l T| ≤ A*S := by
    have hf := R.mass_finite h.cond j l
    have hu := h.mass j l
    rw [Dij_one] at hf hu
    let P := twoSiteLaw μ R.ν j l
    let : IsFiniteMeasure P := ⟨lt_top_iff_ne_top.mpr hf⟩
    rw [signedD,← Real.norm_eq_abs]
    refine (norm_integral_le_of_norm_le_const (μ:=P)
      (ae_of_all _ fun t => by rw [Real.norm_eq_abs]; exact hb (result t))).trans ?_
    rw [mul_comm]
    exact mul_le_mul_of_nonneg_right hu ((abs_nonneg _).trans (hb 0))
  exact (abs_sub ..).trans (add_le_add (he j l) (he l j))

end Controls
end LPP.SelectedCoordinates
