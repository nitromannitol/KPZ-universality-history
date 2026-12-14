module

public import LPP.SlopeAnalytic.Domination
public import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Entire dependence on the two slope parameters -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.SlopeTransform

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {r B T : ℝ}
  {L R D : Ω → ℝ} {p q : ℂ}


theorem hasDerivAt_term (r : ℝ) (p q : ℂ) (x y d : ℝ) :
    HasDerivAt (fun z : ℂ => term r z q x y d)
      (term r p q x y d * factor r p x d) p := by
  have h := hasDerivAt_id' p
  have h₁ := (((h.mul_const (x : ℂ)).add_const (q*y)).div_const 2).sub
    (((h.pow 2).add_const (q^2)).const_mul (r : ℂ) |>.div_const 4)
  have h₂ := ((h.sub_const q).mul_const (d : ℂ)).div_const 2
  unfold term Z factor
  convert h₁.cexp.mul h₂.cexp using 1
  simp only [Pi.sub_apply,Pi.pow_apply]
  ring

theorem term_interchange (r : ℝ) (p q : ℂ) (x y d : ℝ) :
    term r q p y x (-d) = term r p q x y d := by
  unfold term Z
  rw [add_comm (q*(y:ℂ)) (p*x), add_comm (q^2) (p^2),Complex.ofReal_neg,
    show (q-p)* -(d:ℂ) = (p-q)*d by ring]

namespace Moments

theorem interchange (hm : Moments P r L R) : Moments P r R L := by
  intro a b
  simpa only [weightR, add_comm (a^2) (b^2), add_comm (a*_) (b*_)] using hm b a

variable (hm : Moments P r L R) (hl : Measurable L) (hr : Measurable R)
  (hd : Measurable D) (hb : ∀ᵐ w ∂P, |D w| ≤ B)
include hm hl hr hd hb

theorem integrable_term (p q : ℂ) :
    Integrable (fun w => term r p q (L w) (R w) (D w)) P := by
  refine (hm.integrable_envelope hl hr B (max ‖p‖ ‖q‖)).mono'
    (by unfold term Z; fun_prop) ?_
  filter_upwards [hb] with w hw
  exact norm_term_le_envelope (le_max_left _ _) (le_max_right _ _) hw

theorem parametric (p q : ℂ) :
    Integrable (fun w => term r p q (L w) (R w) (D w) * factor r p (L w) (D w)) P ∧
    HasDerivAt (fun z => ∫ w, term r z q (L w) (R w) (D w) ∂P)
      (∫ w, term r p q (L w) (R w) (D w) * factor r p (L w) (D w) ∂P) p := by
  let T := max (‖p‖+1) ‖q‖
  refine hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (F := fun z w => term r z q (L w) (R w) (D w))
    (F' := fun z w => term r z q (L w) (R w) (D w) * factor r z (L w) (D w))
    (Metric.closedBall_mem_nhds p zero_lt_one)
    (Eventually.of_forall fun z => (hm.integrable_term hl hr hd hb z q).aestronglyMeasurable)
    (hm.integrable_term hl hr hd hb p q) (by unfold term Z factor; fun_prop) ?_
    (hm.integrable_envelope hl hr B T)
    (ae_of_all _ fun w z _ => hasDerivAt_term r z q (L w) (R w) (D w))
  filter_upwards [hb] with w hw
  intro z hz
  refine norm_term_factor_le_envelope (le_trans ?_ (le_max_left _ _)) (le_max_right _ _) hw
  have ht := Metric.mem_closedBall.mp hz
  rw [dist_eq_norm] at ht
  linarith [norm_sub_norm_le z p]

theorem differentiable_left (q : ℂ) :
    Differentiable ℂ (fun p => ∫ w, term r p q (L w) (R w) (D w) ∂P) :=
  fun p => (hm.parametric hl hr hd hb p q).2.differentiableAt

theorem differentiable_right (p : ℂ) :
    Differentiable ℂ (fun q => ∫ w, term r p q (L w) (R w) (D w) ∂P) := by
  have hb' : ∀ᵐ w ∂P, |-D w| ≤ B := by simpa only [abs_neg] using hb
  simpa only [term_interchange] using
    hm.interchange.differentiable_left hr hl (D := fun w => -D w) hd.neg hb' p

end Moments
end LPP.SlopeTransform
