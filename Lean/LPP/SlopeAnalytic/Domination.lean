module

public import LPP.SlopeTransform.Basic
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Domination of the local transform on bounded sets of slopes -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.SlopeTransform

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {r B T : ℝ}
  {L R D : Ω → ℝ} {p q : ℂ}


/-- The factor contributed by differentiating the first slope. -/
def factor (r : ℝ) (p : ℂ) (x d : ℝ) : ℂ := (x - r*p + d)/2

/-- An integrable bound common to the transform and its first derivative
when both slope norms are bounded by T. -/
def envelope (r B T x y : ℝ) : ℝ :=
  Real.exp ((T+1) * (|x|+|y|) + ((T+1)*|B| + |r| * (T^2+T)))

private theorem norm_term_aux (hp : ‖p‖ ≤ T) (hq : ‖q‖ ≤ T)
    {x y d : ℝ} (hd : |d| ≤ B) :
    ‖term r p q x y d‖ ≤ Real.exp (T*(|x|+|y|+|B|) + |r| * T^2) := by
  have hT := (norm_nonneg p).trans hp
  have hz : ‖p*(x : ℂ) + q*y‖ ≤ T*|x| + T*|y| := by
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul,norm_mul,Complex.norm_real,Complex.norm_real,Real.norm_eq_abs,Real.norm_eq_abs]
    gcongr
  have hq' : ‖p^2 + q^2‖ ≤ T^2 + T^2 := by
    refine (norm_add_le _ _).trans ?_
    rw [norm_pow,norm_pow]
    gcongr
  have hdiff : ‖p - q‖ ≤ T + T := (norm_sub_le _ _).trans (add_le_add hp hq)
  rw [term,Z,norm_mul,Complex.norm_exp,Complex.norm_exp, ← Real.exp_add,Real.exp_le_exp]
  refine (add_le_add ((Complex.re_le_norm _).trans (norm_sub_le _ _))
    (Complex.re_le_norm _)).trans ?_
  rw [norm_div,norm_div,norm_div,norm_mul,norm_mul,Complex.norm_real,Complex.norm_real,
      Complex.norm_ofNat,Complex.norm_ofNat,Real.norm_eq_abs,Real.norm_eq_abs]
  calc
    _ ≤ (T*|x| + T*|y|)/2 + |r| * (T^2+T^2)/4 + (T+T)*|B|/2 := by
      have : |d| ≤ |B| := hd.trans (le_abs_self _)
      gcongr
    _ ≤ _ := by nlinarith [mul_nonneg hT (abs_nonneg x), mul_nonneg hT (abs_nonneg y),
      mul_nonneg (abs_nonneg r) (sq_nonneg T)]

theorem norm_term_le_envelope (hp : ‖p‖ ≤ T) (hq : ‖q‖ ≤ T)
    {x y d : ℝ} (hd : |d| ≤ B) :
    ‖term r p q x y d‖ ≤ envelope r B T x y := by
  have hT := (norm_nonneg p).trans hp
  refine (norm_term_aux hp hq hd).trans (Real.exp_le_exp.mpr ?_)
  linarith [abs_nonneg x, abs_nonneg y, abs_nonneg B, mul_nonneg (abs_nonneg r) hT]

theorem norm_term_factor_le_envelope (hp : ‖p‖ ≤ T) (hq : ‖q‖ ≤ T)
    {x y d : ℝ} (hd : |d| ≤ B) :
    ‖term r p q x y d * factor r p x d‖ ≤ envelope r B T x y := by
  have hT := (norm_nonneg p).trans hp
  have hF : ‖factor r p x d‖ ≤ Real.exp (|x|+|y|+|B|+|r| * T) := by
    rw [factor,norm_div,Complex.norm_two]
    apply (div_le_iff₀ (by norm_num : (0:ℝ)<2)).mpr
    refine (norm_add_le _ _).trans ?_
    refine (add_le_add_left (norm_sub_le _ _) _).trans ?_
    rw [norm_mul,Complex.norm_real,Complex.norm_real,Complex.norm_real,Real.norm_eq_abs,
      Real.norm_eq_abs,Real.norm_eq_abs]
    linarith [hd.trans (le_abs_self B),abs_nonneg x,abs_nonneg y,abs_nonneg B,
      mul_nonneg (abs_nonneg r) hT, mul_le_mul_of_nonneg_left hp (abs_nonneg r),
      Real.add_one_le_exp (|x|+|y|+|B|+|r| * T)]
  rw [norm_mul]
  refine (mul_le_mul (norm_term_aux hp hq hd) hF (norm_nonneg _) (Real.exp_pos _).le).trans ?_
  rw [← Real.exp_add,envelope,Real.exp_le_exp]
  exact le_of_eq (by ring)

namespace Moments

variable (hm : Moments P r L R)
include hm

theorem integrable_exp (a b : ℝ) : Integrable (fun w => Real.exp (a * L w + b * R w)) P := by
  have hi := ((hm (2*a) (2*b)).1).const_mul (Real.exp (r*((2*a)^2+(2*b)^2)/4))
  refine hi.congr (ae_of_all _ fun w => ?_)
  simp only [weightR, ← Real.exp_add]
  congr 1
  ring

theorem integrable_envelope (hl : Measurable L) (hr : Measurable R) (B T : ℝ) :
    Integrable (fun w => envelope r B T (L w) (R w)) P := by
  let a := T+1
  let u := (T+1)*|B| + |r| * (T^2+T)
  have hi := (((hm.integrable_exp a a).add (hm.integrable_exp a (-a))).add
    ((hm.integrable_exp (-a) a).add (hm.integrable_exp (-a) (-a)))).mul_const (Real.exp u)
  refine hi.mono' (by unfold envelope; fun_prop) (ae_of_all _ fun w => ?_)
  simp only [envelope,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),Pi.add_apply]
  rw [Real.exp_add]
  apply mul_le_mul_of_nonneg_right _ (Real.exp_pos _).le
  change Real.exp (a * (|L w| + |R w|)) ≤ _
  rw [mul_add]
  have e₁ := Real.exp_pos (a * L w + a * R w)
  have e₂ := Real.exp_pos (a * L w + -a * R w)
  have e₃ := Real.exp_pos (-a * L w + a * R w)
  have e₄ := Real.exp_pos (-a * L w + -a * R w)
  rcases le_total 0 (L w) with hx|hx <;> rcases le_total 0 (R w) with hy|hy
  · rw [abs_of_nonneg hx,abs_of_nonneg hy]; linarith
  · rw [abs_of_nonneg hx,abs_of_nonpos hy,← neg_mul_eq_mul_neg,← neg_mul]; linarith
  · rw [abs_of_nonpos hx,abs_of_nonneg hy,← neg_mul_eq_mul_neg,← neg_mul]; linarith
  · rw [abs_of_nonpos hx,abs_of_nonpos hy,← neg_mul_eq_mul_neg,← neg_mul,← neg_mul_eq_mul_neg,← neg_mul]; linarith

end Moments
end LPP.SlopeTransform
