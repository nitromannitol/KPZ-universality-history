module

public import LPP.SlopeTransform.Bend
public import LPP.SlopeAnalytic.Integral
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Exponential comparison of two truncation radii at a common outer radius -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.SlopeTransform

open Landscape ParabolicBox Evolution HeightChange LocalChange TwoSided BrownianSupport

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r s ε C c : ℝ} {p q : ℂ} {hh : 0 < h}

/-- The absolute value differs from the density for the real parts by a
bounded factor on the event where the input change is clipped to [-s,s]. -/
private theorem norm_term_real (hε : ε ≤ 1) (hp : ‖p‖ ≤ ε) (hq : ‖q‖ ≤ ε)
    {x y d : ℝ} (hd : |d| ≤ s) :
    ‖term s p q x y d‖ ≤ Real.exp (2*ε*s) * weightR s p.re q.re x y := by
  have hs := (abs_nonneg _).trans hd
  have hε' := (norm_nonneg _).trans hp
  have hi {z : ℂ} (hz : ‖z‖ ≤ ε) : z.im^2 ≤ ε :=
    (sq_le_sq.mpr ((Complex.abs_im_le_norm z).trans
      (hz.trans (le_abs_self ε)))).trans (by nlinarith)
  have ht : (p.re-q.re)*d ≤ 2*ε*s := by
    have hm := (abs_sub _ _).trans
      (add_le_add ((Complex.abs_re_le_norm p).trans hp) ((Complex.abs_re_le_norm q).trans hq))
    refine (le_abs_self _).trans ?_
    rw [abs_mul]
    exact mul_le_mul (by linarith) hd (abs_nonneg d) (by positivity)
  rw [term,Z,weightR,norm_mul,Complex.norm_exp,Complex.norm_exp,
    ← Real.exp_add,← Real.exp_add,Real.exp_le_exp]
  simp only [Complex.div_ofNat_re,Complex.sub_re,Complex.add_re,Complex.mul_re,
    Complex.ofReal_re,Complex.ofReal_im,sq,zero_mul,mul_zero,sub_zero]
  nlinarith only [ht, mul_le_mul_of_nonneg_left (hi hp) hs, mul_le_mul_of_nonneg_left (hi hq) hs,
    mul_nonneg hs hε']

private theorem shifted_error (ht : Tails W ν 2 C c) (hh : 0 < h)
    (hr : 1 ≤ r) (hs : r ≤ s) {a b : ℝ} (ha : |a| ≤ 1) (hb : |b| ≤ 1) :
    (WK W ν).real {w | change hh r (shift s a b (Real.sqrt 2 / 2) w) ≠
      change hh s (shift s a b (Real.sqrt 2 / 2) w)} ≤ 2*C*Real.exp (-c*r) := by
  have hl := bend_lip (r:=s) ha hb
  have h₁ := ht.error hh hl 0 hr
  have h₂ := ht.error hh hl 0 (hr.trans hs)
  have hle : Real.exp (-c*s) ≤ Real.exp (-c*r) :=
    Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left hs (neg_nonpos.mpr ht.rate.le))
  refine (measureReal_mono ?_).trans
    ((measureReal_union_le _ _).trans ((add_le_add h₁ h₂).trans ?_))
  · intro w hw
    rw [mem_ofPred_eq,change_shift,change_shift] at hw
    rw [mem_union, mem_ofPred_eq, mem_ofPred_eq]
    by_contra! hn
    exact hw (hn.1.trans hn.2.symm)
  · linarith only [mul_le_mul_of_nonneg_left hle ht.pos.le]

private theorem steps_aux (hW : IsBrownian W) (ht : Tails W ν 2 C c) (hh : 0 < h)
    (hr : 1 ≤ r) (hs : r ≤ s) (hε : ε ≤ 1) (hp : ‖p‖ ≤ ε) (hq : ‖q‖ ≤ ε) :
    ‖J W ν hh s r p q - J W ν hh s s p q‖ ≤
      (2 * Real.exp (2*ε*s)) * (2*C*Real.exp (-c*r)) := by
  have hr' := zero_le_one.trans hr
  have hs' := hr'.trans hs
  let E := {w | change hh r w ≠ change hh s w}
  have hE : MeasurableSet E :=
    (measurableSet_eq_fun (measurable_change hh hr') (measurable_change hh hs')).compl
  let F : Sample → ℝ := E.indicator (fun _ => 1)
  have hF : Measurable F := measurable_const.indicator hE
  have he : (∫ w, density s p.re q.re w * F w ∂WK W ν) ≤
      2*C*Real.exp (-c*r) := by
    rw [integral_shift hW hs' p.re q.re hF]
    let g := shift s p.re q.re (Real.sqrt 2 / 2)
    have hg : Measurable g := (tilt_bend (ν:=ν) hW hs' p.re q.re).act _
    rw [show (fun w => F (g w)) = (g ⁻¹' E).indicator (fun _ => (1:ℝ)) by rfl,
      integral_indicator (hE.preimage hg),setIntegral_const,smul_eq_mul,mul_one]
    exact shifted_error ht hh hr hs ((Complex.abs_re_le_norm _).trans (hp.trans hε))
      ((Complex.abs_re_le_norm _).trans (hq.trans hε))
  have hm := moments (ν:=ν) hW hs'
  have hi : Integrable (fun w => density s p.re q.re w * F w) (WK W ν) := by
    have hv : Integrable (density s p.re q.re) (WK W ν) := (hm p.re q.re).1
    refine (hv.indicator hE).congr (ae_of_all _ fun w => ?_)
    by_cases hw : w ∈ E <;> simp [F,hw]
  have hI {u : ℝ} (hu : 0 ≤ u) :=
    hm.integrable_term (measurable_left s) (measurable_right s) (measurable_change hh hu)
      (ae_of_all _ fun w => abs_truncated hu (kh hh w.2) (input 0 w.1) 0) p q
  unfold J
  rw [← integral_sub (hI hr') (hI hs')]
  refine (norm_integral_le_integral_norm _).trans (le_trans ?_
    (mul_le_mul_of_nonneg_left he (by positivity : 0 ≤ 2*Real.exp (2*ε*s))))
  rw [← integral_const_mul]
  refine integral_mono ((hI hr').sub (hI hs')).norm (hi.const_mul _) fun w => ?_
  change ‖term s p q _ _ _ - term s p q _ _ _‖ ≤ 2 * _ * (density s p.re q.re w * F w)
  by_cases hw : w ∈ E
  · rw [show F w = 1 from indicator_of_mem hw _,mul_one]
    have hv {u : ℝ} (hu : 0 ≤ u) (hus : u ≤ s) :
        ‖term s p q (left s w) (right s w) (change hh u w)‖ ≤
          Real.exp (2*ε*s) * density s p.re q.re w :=
      norm_term_real hε hp hq ((abs_truncated hu _ _ _).trans hus)
    exact (norm_sub_le _ _).trans ((add_le_add (hv hr' hs) (hv hs' le_rfl)).trans
      (le_of_eq (by ring)))
  · have he : change hh r w = change hh s w := not_ne_iff.mp hw
    rw [he,sub_self,norm_zero,show F w = 0 from indicator_of_notMem hw _,mul_zero,mul_zero]

theorem steps (hW : IsBrownian W) (hT : T2 ν) :
    ∃ ε C c : ℝ, 0 < ε ∧ 0 < C ∧ 0 < c ∧ ∀ {h : ℝ} (hh : 0 < h),
      ∀ r ≥ (1:ℝ), ∀ s ∈ Icc r (2*r), ∀ p q : ℂ, ‖p‖ < ε → ‖q‖ < ε →
        ‖J W ν hh s r p q - J W ν hh s s p q‖ ≤ C * Real.exp (-c*r) := by
  obtain ⟨C,c,ht⟩ := tails hW hT 2
  have hc := ht.rate
  have hC := ht.pos
  let ε := min 1 (c/8)
  have hε : 0 < ε := by unfold ε; positivity
  refine ⟨ε,4*C,c/2,hε,by positivity,by positivity,?_⟩
  intro h hh r hr s hs p q hp hq
  refine (steps_aux hW ht hh hr hs.1 (min_le_left _ _) hp.le hq.le).trans ?_
  have he : 2*ε*s + -c*r ≤ -(c/2)*r := by
    have hv : ε ≤ c/8 := min_le_right _ _
    nlinarith only [mul_le_mul_of_nonneg_left hs.2 hε.le,
      mul_le_mul_of_nonneg_right hv (zero_le_one.trans hr)]
  calc
    _ = 4*C * Real.exp (2*ε*s + -c*r) := by rw [Real.exp_add]; ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr he) (by positivity)

end LPP.SlopeTransform
