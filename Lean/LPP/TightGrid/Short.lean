module

public import LPP.TightGrid.Scales
public import LPP.Layer.UpperVariable
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # All short paths with one endpoint in the prescribed window, (13.1) -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set

namespace LPP.TightGrid
open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β d b c v R θ ψ B U X : ℝ}
  {ω : Site → ℝ} {s T : ℤ} {N : ℕ} {a z : Site}

variable {S l u : ℝ} {hT : 0 < T}

private theorem convert_short {w A e m L X D t n H : ℝ} (hA : 0 < A) (hm : 0 < m)
    (hn : 0 < n) (ht : n ≤ t) (hh : 0 < H) (hψ : 0 < ψ) (hX : 0 < X)
    (hc : 0 < c) (hl : 0 < l) (hL : 0 ≤ L) (hD : 0 ≤ D)
    (hv : A/m ∈ Icc l u) (hw : l ≤ w) (hS : L ≤ S)
    (he : e/A ≤ X*(H/t)^ψ*L - c*(t/H)^ψ*(w*D)) (hB : u*X*S ≤ B) :
    e/m ≤ B*(H/n)^ψ - (l*c*l)*(n/H)^ψ*D := by
  have ht' := hn.trans_le ht
  have hu := hl.trans_le (hv.1.trans hv.2)
  have h₀ := mul_le_mul_of_nonneg_left he (div_pos hA hm).le
  have h₁ := Real.rpow_le_rpow (show 0 ≤ H/t by positivity)
    (div_le_div_of_nonneg_left hh.le hn ht) hψ.le
  have h₂ := Real.rpow_le_rpow (show 0 ≤ n/H by positivity)
    (div_le_div_of_nonneg_right ht hh.le) hψ.le
  have h₃ : A/m*X*L*(H/t)^ψ ≤ B*(H/n)^ψ :=
    mul_le_mul ((mul_le_mul (mul_le_mul_of_nonneg_right hv.2 hX.le)
      hS hL (by positivity)).trans hB) h₁ (by positivity)
      ((show 0 ≤ u*X*S from mul_nonneg (by positivity) (hL.trans hS)).trans hB)
  have h₄ : (l*c*l)*(n/H)^ψ*D ≤ A/m*c*w*(t/H)^ψ*D :=
    mul_le_mul_of_nonneg_right (mul_le_mul (mul_le_mul
      (mul_le_mul_of_nonneg_right hv.1 hc.le) hw hl.le (by positivity)) h₂
      (by positivity) (mul_nonneg (by positivity) (hl.le.trans hw))) hD
  rw [show A/m*(e/A) = e/m by field_simp] at h₀
  linarith only [h₀,h₃,h₄]

theorem Fits.short (hμ : ConditionB μ) (hN : 0 < N) (hα : 0 < α) (hβ : 0 < β)
    (hl : 0 < l) (hX : 0 < X) (hψ : 0 < ψ) (hc : 0 < c)
    (h : Fits μ d hT s N α β R S l u)
    (hf : Upper μ (label μ d) hT s 0 ψ c X ω)
    (hB : u*X*Real.log (2+S) ≤ B) :
    Short N (velocity μ d) α β d (intercept (simplex μ) d) R ψ (l*c*l) B ω := by
  intro a z π ha hz ht hy
  have hA := A_pos hμ d hT
  have hW := W_pos hμ d hT
  have hw := space_pos hN hβ
  obtain ⟨y,hy',hi⟩ : ∃ y : Site, (y = a ∨ y = z) ∧ Inside N (velocity μ d) β R y := by
    rcases hy with hy | hy
    · exact ⟨a, Or.inl rfl,ha,hy⟩
    · exact ⟨z, Or.inr rfl,hz,hy⟩
  have hscore := hf π (h.time a ha).1 (h.time z hz).2 ht y hy'
  dsimp only at hscore
  rw [slope_label hμ,price_label hμ,Int.cast_sub,diam_change _ hw hW π] at hscore
  exact convert_short hA (scale_pos hN hα) (Nat.cast_pos.mpr hN) h.length
    (sub_pos.mpr (Int.cast_lt.mpr ht)) hψ hX hc hl
    (Real.log_nonneg (one_le_two.trans (le_add_of_nonneg_right (abs_nonneg _))))
    (diam_nonneg _ _ π) h.vert h.horiz.1
    (Real.log_le_log (by positivity) (by gcongr; exact (h.inside hw hl hi).2.2))
    hscore hB

end LPP.TightGrid
