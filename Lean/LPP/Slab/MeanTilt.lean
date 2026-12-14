module

public import LPP.Slab.MeanTiltSecant
public import LPP.LowerTail.ScalesRegular
public import LPP.Tube.Length
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Tilting a large mean cost on a shape sublevel, p. 77

The shifted point on the enlarged sublevel bounds the constant term of
the affine change. The discrete secant estimate absorbs its linear term.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Slab
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p ε L C D : ℝ} {H : ℤ}

/-- Evaluate the affine change of endpoint cost relative to any
real displacement per row. -/
theorem endpointCost_affine_change (hμ : ConditionB μ) (p b : ℝ) (hH : 0 < H)
    (z : ℕ) (x : ℝ) :
    endpointCost μ b hH z - endpointCost μ p hH z =
      (b-p) * ((z:ℝ)-x*H) + H*(deficit μ b x - deficit μ p x) := by
  rw [endpointCost_sub hμ]
  unfold deficit
  ring

/-- A high mean cost at y forces a tilted label whose costs dominate
a positive constant plus a linear penalty on both sides of y. -/
theorem mean_tilt (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p) (hH : 0 < H) (y : ℕ)
    (hε : 0 < ε) (hL : 1 ≤ L) (hC : 1 ≤ C) (hgap : 2*(D+1) ≤ L*ε)
    (hy : |(y:ℝ)-firstMin μ p hH| ≤ C * width μ p hH)
    (hloc : ∀ z : ℝ, |z-(y:ℝ)/H| ≤ ε * width μ p hH / H →
      0 ≤ z ∧ (H:ℝ) * deficit μ p z ≤ (D+1) * costScale μ p hH)
    (hnear : ∀ b : ℝ, |p-b| = L * costScale μ p hH / width μ p hH → (∫ t, t ∂μ) < b)
    (hcost : (1+2*C*L) * costScale μ p hH < endpointCost μ p hH y) :
    ∃ b : ℝ, |p-b| = L * costScale μ p hH / width μ p hH ∧
      ∀ z : ℕ, ε / 2 * L * costScale μ p hH + |p-b| * |(z:ℝ)-y| ≤ endpointCost μ b hH z := by
  let A := costScale μ p hH
  let W : ℝ := width μ p hH
  let d := L*A/W
  let j := firstMin μ p hH
  have hA : 0 < A := costScale_pos hμ hp hH
  have hw : 0 < W := Nat.cast_pos.mpr (widthAt_pos hμ hp le_rfl)
  have hH' : (0:ℝ) < H := Int.cast_pos.mpr hH
  have hL' := zero_lt_one.trans_le hL
  have hd : 0 < d := by unfold d; positivity
  have hj : endpointCost μ p hH j ≤ A :=
    (firstMin_spec hμ hp hH).le.trans (minCost_le_scale hμ hp hH)
  have hsec : 2*d*|(y:ℝ)-j| < endpointCost μ p hH y - endpointCost μ p hH j := by
    have hu : 2*d*|(y:ℝ)-j| ≤ 2*d*(C*W) :=
      mul_le_mul le_rfl hy (abs_nonneg _) (by positivity)
    change (1+2*C*L) * A < endpointCost μ p hH y at hcost
    rw [show 2*d*(C*W) = 2*C*L*A by unfold d; field_simp] at hu
    linarith only [hu,hcost,hj,hC]
  obtain ⟨σ,hσ,hs⟩ := mean_cost_sign hμ hp hH hsec
  let b := p-σ*d
  have hb : |p-b| = d := by
    unfold b
    rw [sub_sub_cancel,abs_mul,hσ,one_mul,abs_of_pos hd]
  let x := (y:ℝ)/H + σ*(ε*W/H)
  have hx : |x-(y:ℝ)/H| ≤ ε*W/H := by
    unfold x
    rw [add_sub_cancel_left,abs_mul,hσ,one_mul,abs_of_pos (by positivity)]
  obtain ⟨hx₀,hx₁⟩ := hloc x hx
  have hn := mul_nonneg hH'.le (deficit_nonneg hμ (hnear b hb) hx₀)
  have he : x*H = y+σ*(ε*W) := by unfold x; field_simp
  refine ⟨b,hb,?_⟩
  intro z
  have hshift : (b-p)*((z:ℝ)-x*H) = ε*L*A - σ*d*((z:ℝ)-y) := by
    have hid : d*(ε*W) = ε*L*A := by unfold d; field_simp
    rw [he,← hid]
    unfold b
    rcases (abs_eq (by norm_num : (0:ℝ) ≤ 1)).mp hσ with h | h <;> rw [h] <;> ring
  have hf := endpointCost_affine_change hμ p b hH z x
  rw [hshift] at hf
  change (H:ℝ) * deficit μ p x ≤ (D+1) * A at hx₁
  change ε / 2 * L * A + |p-b| * |(z:ℝ)-y| ≤ endpointCost μ b hH z
  rw [hb]
  linarith only [hf,hn,hx₁,hs z,mul_le_mul_of_nonneg_right hgap hA.le]

end LPP.Slab
