module

public import LPP.TightGrid.Scales
public import LPP.Layer.Fixed
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # The simultaneous two-cut estimate in the coordinates of (1.2), p. 145 -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set

namespace LPP.TightGrid
open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β d b c v R θ ψ B U X : ℝ}
  {ω : Site → ℝ} {s T : ℤ} {N : ℕ} {a z : Site}

variable {S l u : ℝ} {hT : 0 < T}

theorem pos_sub (v : ℝ) (hw : 0 < space N β) (h : layer a = layer z) :
    |pos N v β a - pos N v β z| = |(a.1:ℝ)-z.1| / space N β := by
  unfold pos x
  rw [h,← sub_div,sub_sub_sub_cancel_right,sub_sub_sub_cancel_right,abs_div,abs_of_pos hw]

private theorem time_lt (hN : 0 < N) (hR : 0 < R)
    (hg : (N:ℝ)/R ≤ (layer z:ℝ)-layer a) : layer a < layer z :=
  Int.cast_lt.mp (sub_pos.mp ((div_pos (Nat.cast_pos.mpr hN) hR).trans_le hg))

theorem Fits.fixed (hμ : ConditionB μ) (hN : 0 < N) (hα : 0 < α) (hβ : 0 < β)
    (hR : 0 < R) (hl : 0 < l) (hU : 0 < U) (hθ : 0 < θ)
    (h : Fits μ d hT s N α β R S l u)
    (hc : WindowCommunicates μ (label μ d) hT s 0 S)
    (hf : UniformPairs μ (label μ d) hT s 0 S θ U ω)
    (hs : U*u ≤ B) (hm : U*u*u^θ ≤ B) :
    Fixed N (velocity μ d) α β d (intercept (simplex μ) d) R θ B ω := by
  have hw := space_pos hN hβ
  have ha := scale_pos hN hα
  have hW := W_pos hμ d hT
  have hu := hl.trans_le (h.horiz.1.trans h.horiz.2)
  have he : U * A μ d hT / scale N α ≤ U*u := by
    rw [mul_div_assoc]
    exact mul_le_mul_of_nonneg_left h.vert.2 hU.le
  have comm : ∀ {a z : Site}, Inside N (velocity μ d) β R a →
      Inside N (velocity μ d) β R z → (N:ℝ)/R ≤ (layer z:ℝ)-layer a → a ≤ z :=
    fun hx hy hg => hc _ _ (h.inside hw hl hx) (h.inside hw hl hy) (h.gap.trans hg)
  refine ⟨comm,?_,?_⟩
  · intro a z hx hy hg
    have hz := comm hx hy hg
    have hh := hf.score _ _ (h.inside hw hl hx) (h.inside hw hl hy) (h.gap.trans hg) hz
    rw [slope_label hμ,price_label hμ] at hh
    rw [value_eq _ _ _ _ _ (time_lt hN hR hg) hz,abs_div,abs_of_pos ha]
    exact (div_le_div_of_nonneg_right hh ha.le).trans (he.trans hs)
  intro a z a' z' hx hy hx' hy' h₁ h₂ hg
  have hg' : (N:ℝ)/R ≤ (layer z':ℝ)-layer a' := by rw [← h₁,← h₂]; exact hg
  have hz := comm hx hy hg
  have hz' := comm hx' hy' hg'
  have hh := hf.spatial a z a' z' (h.inside hw hl hx) (h.inside hw hl hy)
    (h.inside hw hl hx') (h.inside hw hl hy') h₁ h₂ (h.gap.trans hg) hz hz'
  rw [slope_label hμ,price_label hμ] at hh
  rw [value_eq _ _ _ _ _ (time_lt hN hR hg) hz,value_eq _ _ _ _ _ (time_lt hN hR hg') hz',
    ← sub_div,abs_div,abs_of_pos ha,pos_sub _ hw h₁,pos_sub _ hw h₂,← add_div]
  refine (div_le_div_of_nonneg_right hh ha.le).trans ?_
  let J := |(a.1:ℝ)-a'.1| + |(z.1:ℝ)-z'.1|
  have hJ : 0 ≤ J := by unfold J; positivity
  change U*A μ d hT*(J/W μ d hT)^θ / scale N α ≤ B*(J/space N β)^θ
  have hJ' : J/W μ d hT = space N β/W μ d hT * (J/space N β) := by field_simp
  rw [hJ',Real.mul_rpow (by positivity) (by positivity),← mul_assoc,mul_div_right_comm,
    mul_div_right_comm]
  exact mul_le_mul_of_nonneg_right ((mul_le_mul he
    (Real.rpow_le_rpow (by positivity) h.horiz.2 hθ.le) (by positivity)
    (by positivity)).trans hm) (by positivity)

end LPP.TightGrid
