module

public import LPP.SelectedCoordinates.Increment
public import LPP.SelectedCoordinates.Signed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # First order expansion of the translated observable -/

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

def term (ν : ProbabilityMeasure State) (n : ℕ) (d : ℝ) (r : ι → ℤ)
    (G : (ι → ℝ) → ℝ) (j l : ℤ) : ℝ :=
  share j l * ∫ σ, J j σ * J l σ * sample n d r G σ ∂(ν : Measure State)

def linear (n : ℕ) (d : ℝ) (r : ι → ℤ) (F : (ι → ℝ) → ℝ) (j : ℤ) (b : ι)
    (σ : State) : ℝ :=
  share j (r b) * (J j σ * J (r b) σ * sample n d r (testPartial F b) σ) -
    share j 0 * (J j σ * J 0 σ * sample n d r (testPartial F b) σ)

theorem linear_eq (n : ℕ) (d : ℝ) (r : ι → ℤ) (F : (ι → ℝ) → ℝ) (j : ℤ)
    (σ : State) :
    J j σ * (F (Y n d r (H 0 σ)) +
       ∑ b, testPartial F b (Y n d r (H 0 σ)) * changeY n r j (1/2) σ b) =
    J j σ * sample n d r F σ + (∑ b, linear n d r F j b σ) / Real.sqrt n := by
  rw [mul_add,Finset.mul_sum,Finset.sum_div]
  refine congrArg (_ + ·) (Finset.sum_congr rfl fun b _ => ?_)
  simp only [sample,linear,changeY,advance_share]
  ring

namespace Controls
variable (h : Controls R d A)
include h

omit [DecidableEq ι] in
theorem product_int (n : ℕ) (r : ι → ℤ) (hg : Continuous G) (hb : ∀ y, |G y| ≤ S)
    (j l : ℤ) :
    Integrable (fun σ => J j σ * J l σ * sample n d r G σ) (R.ν : Measure State) :=
  (((h.j_two j).mul (h.j_two l) one_pos).bounded
    (measurable_sample n d r hg) (fun _ => hb _)).integrable

theorem linear_int (n : ℕ) (r : ι → ℤ) (hg : ∀ b, ContDiff ℝ 1 (testPartial F b))
    (hs : ∀ b y, |testPartial F b y| ≤ S) (j : ℤ) (b : ι) :
    Integrable (linear n d r F j b) (R.ν : Measure State) :=
  ((h.product_int n r (hg b).continuous (hs b) j (r b)).const_mul _).sub
    ((h.product_int n r (hg b).continuous (hs b) j 0).const_mul _)

theorem linear_expect (n : ℕ) (r : ι → ℤ) (hg : ∀ b, ContDiff ℝ 1 (testPartial F b))
    (hs : ∀ b y, |testPartial F b y| ≤ S) (j : ℤ) (b : ι) :
    (∫ σ, linear n d r F j b σ ∂(R.ν : Measure State)) =
      term R.ν n d r (testPartial F b) j (r b) - term R.ν n d r (testPartial F b) j 0 := by
  unfold linear term
  rw [integral_sub ((h.product_int n r (hg b).continuous (hs b) j (r b)).const_mul _)
    ((h.product_int n r (hg b).continuous (hs b) j 0).const_mul _),
    integral_const_mul,integral_const_mul]

theorem first (n : ℕ) (r : ι → ℤ) (j : ℤ)
    (hf : ContDiff ℝ 1 F) (h₀ : ∀ y, |F y| ≤ 1)
    (hg : ∀ b, ContDiff ℝ 1 (testPartial F b)) (hs : ∀ b y, |testPartial F b y| ≤ S)
    (hb : ∀ b c y, |testPartial (testPartial F b) c y| ≤ B) (hB : 0 ≤ B) :
    |(∫ σ, (J j σ - d) * sample n d r F σ ∂(R.ν : Measure State)) +
       (∑ b, (term R.ν n d r (testPartial F b) j (r b) -
         term R.ν n d r (testPartial F b) j 0)) / Real.sqrt n -
       displaced μ R.ν n d r F j / Real.sqrt n| ≤
       A * (B * ((Real.sqrt n)⁻¹ * (Fintype.card ι * (A+A)))^2) := by
  let P : Measure State := R.ν
  let U := translateIntegral j 0 0 (F ∘ Y n d r)
  let X := fun σ => J j σ * sample n d r F σ
  let L := fun σ => (∑ b, linear n d r F j b σ) / Real.sqrt n
  have hu : Measurable U := measurable_translateIntegral j 0 0
    (hf.continuous.measurable.comp (measurable_Y ..))
  have hx : Integrable X P := h.test_int n r hf.continuous h₀ j
  have hl : Integrable L P :=
    (integrable_finsetSum _ fun b _ => h.linear_int n r hg hs j b).div_const _
  have hm : Measurable (fun σ => X σ + L σ) := by
    have hd (b : ι) := measurable_sample n d r (hg b).continuous
    unfold X L linear
    have he := measurable_sample n d r hf.continuous
    fun_prop
  have he := ((h.j_two j).absolute.mul ((h.radius_moment n r).square.scale hB)
    one_pos).major (hu.sub hm) (fun σ => by
      have hi := avg_expand hf.continuous n d r j σ
        (fun b => testPartial F b (Y n d r (H 0 σ))) (E:=B*radius n r σ^2) (by
          intro e hh
          exact (taylor_bound hf hg hb hB _ e).trans
            (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (size_nonneg _) hh 2) hB))
      rw [linear_eq] at hi
      exact hi)
  have hi : Integrable U P :=
    (he.integrable.add (hx.add hl)).congr (ae_of_all _ fun σ => sub_add_cancel _ _)
  have ht : (∫ σ, U σ ∂P) - d*(∫ σ, sample n d r F σ ∂P) =
      displaced μ R.ν n d r F j / Real.sqrt n := by
    unfold U sample
    simp_rw [translate_Y]
    exact translation R h.cond (R.slope_eq.symm.trans h.slope) n r j hf hs
  have hz := he.integral
  have hxl : Integrable (fun σ => X σ + L σ) P := hx.add hl
  simp only [Pi.sub_apply] at hz
  rw [integral_sub hi hxl,integral_add hx hl,abs_sub_comm] at hz
  have hi' : Integrable (sample n d r F) P :=
    Integrable.of_bound (measurable_sample n d r hf.continuous).aestronglyMeasurable 1
      (ae_of_all _ fun σ => by rw [Real.norm_eq_abs]; exact h₀ _)
  unfold L at hz
  rw [integral_div,integral_finsetSum _ (fun b _ => h.linear_int n r hg hs j b)] at hz
  simp_rw [h.linear_expect n r hg hs j] at hz
  simp_rw [sub_mul]
  rw [integral_sub hx (hi'.const_mul d),integral_const_mul,← ht]
  unfold X at hz
  convert hz using 2
  ring

end Controls
end LPP.SelectedCoordinates
