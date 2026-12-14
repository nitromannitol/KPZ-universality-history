module

public import LPP.SelectedCoordinates.Controls
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # One increment against a function of the selected heights -/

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

variable {P : Measure State} {f g : State → ℝ}

theorem Moment.bounded (h : Moment P 1 f K) (hm : Measurable g)
    (hb : ∀ z, |g z| ≤ S) : Moment P 1 (fun z => f z * g z) (K*S) := by
  have hS := (abs_nonneg _).trans (hb 0)
  rw [mul_comm]
  refine (h.absolute.scale hS).major (h.meas.mul hm) ?_
  intro z
  rw [abs_mul,mul_comm]
  exact mul_le_mul_of_nonneg_right (hb z) (abs_nonneg _)

def sample (n : ℕ) (d : ℝ) (r : ι → ℤ) (G : (ι → ℝ) → ℝ) (σ : State) :=
  G (Y n d r (H 0 σ))

omit [DecidableEq ι] in
theorem measurable_sample (n : ℕ) (d : ℝ) (r : ι → ℤ) (hg : Continuous G) :
    Measurable (sample n d r G) := hg.measurable.comp
      ((measurable_Y ..).comp (measurable_H 0))

namespace Controls
variable (h : Controls R d A)
include h

theorem displaced_bound (n : ℕ) (r : ι → ℤ) (j : ℤ)
    (hb : ∀ b y, |testPartial G b y| ≤ B) :
    |displaced μ R.ν n d r G j| ≤ (Fintype.card ι:ℝ)*(4*A*B) := by
  rw [displaced]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  simpa only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul] using
    (Finset.sum_le_sum (s:=Finset.univ) (g:=fun _ : ι => 4*A*B)
      (f:=fun b => |action μ R.ν j (r b) (gradientRow n d r G b) -
        action μ R.ν j 0 (gradientRow n d r G b)|) fun b _ => by
        have hh : ∀ z, |gradientRow n d r G b z| ≤ B := fun _ => hb b _
        exact (abs_sub ..).trans ((add_le_add (h.action_bound hh j (r b))
          (h.action_bound hh j 0)).trans_eq (by ring)))

omit [DecidableEq ι] in
theorem test_int (n : ℕ) (r : ι → ℤ) (hg : Continuous G) (hb : ∀ y, |G y| ≤ S) (j : ℤ) :
    Integrable (fun σ => J j σ * sample n d r G σ) (R.ν : Measure State) :=
  (((h.j_two j).lower (by norm_num : (1:ℝ≥0∞) ≤ 2)).bounded
    (measurable_sample n d r hg) (fun _ => hb _)).integrable

theorem increment (n : ℕ) (r : ι → ℤ) (j : ℤ)
    (hg : ContDiff ℝ 1 G) (hs : ∀ y, |G y| ≤ S)
    (hb : ∀ b y, |testPartial G b y| ≤ B) (hB : 0 ≤ B) :
    |(∫ σ, J j σ * sample n d r G σ ∂(R.ν:Measure State)) -
       d*(∫ σ, sample n d r G σ ∂(R.ν:Measure State))| ≤
       (4*A+2*A^2) * Fintype.card ι * B / Real.sqrt n := by
  let Y₁ := translateIntegral j 0 0 (G ∘ Y n d r)
  let X := fun σ => J j σ * sample n d r G σ
  let P : Measure State := R.ν
  have hm : Measurable Y₁ := measurable_translateIntegral j 0 0
    (hg.continuous.measurable.comp (measurable_Y ..))
  have hx : Integrable X P := h.test_int n r hg.continuous hs j
  have ha := (h.j_two j).absolute.mul
    (((h.radius_moment n r).lower (by norm_num : (2:ℝ≥0∞) ≤ 4)).scale hB) one_pos
  have hX : Measurable X := (measurable_J j).mul (measurable_sample n d r hg.continuous)
  have he : ∀ σ, |Y₁ σ - X σ| ≤ |J j σ| * (B * radius n r σ) := by
    intro σ
    have h' := avg_expand hg.continuous n d r j σ 0 (E:=B*radius n r σ) (by
      intro e hh
      simpa using (gradient_bound hg hb (Y n d r (H 0 σ)) e).trans
        (mul_le_mul_of_nonneg_left hh hB))
    simpa [Y₁,X,sample] using h'
  have he' := ha.major (g:=fun σ => Y₁ σ - X σ) (hm.sub hX) he
  have hi : Integrable Y₁ P := by
    have hv := he'.integrable.add hx
    exact hv.congr (ae_of_all _ fun σ => sub_add_cancel _ _)
  have ht : (∫ σ, Y₁ σ ∂P) - d*(∫ σ, sample n d r G σ ∂P) =
      displaced μ R.ν n d r G j / Real.sqrt n := by
    unfold Y₁ sample
    simp_rw [translate_Y]
    exact translation R h.cond (R.slope_eq.symm.trans h.slope) n r j hg hb
  have hz := he'.integral
  rw [integral_sub hi hx,abs_sub_comm] at hz
  have hfin : |(∫ σ, Y₁ σ ∂P) - d*(∫ σ, sample n d r G σ ∂P)| ≤
      Fintype.card ι*(4*A*B) / Real.sqrt n := by
    rw [ht,abs_div,abs_of_nonneg (Real.sqrt_nonneg _)]
    exact div_le_div_of_nonneg_right (h.displaced_bound n r j hb) (Real.sqrt_nonneg _)
  exact (abs_sub_le _ _ _).trans ((add_le_add hz hfin).trans_eq (by ring))

end Controls
end LPP.SelectedCoordinates
