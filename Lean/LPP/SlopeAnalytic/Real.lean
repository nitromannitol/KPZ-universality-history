module

public import LPP.SlopeAnalytic.Limit
public import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Real cycle identities determine the limiting transform -/

@[expose] public section
noncomputable section
open Set Filter
open scoped Topology

namespace LPP.SlopeAnalytic

variable {Jr : ℝ → ℂ → ℂ → ℂ} {r₀ ε C c : ℝ}

namespace Estimates

variable (h : Estimates Jr r₀ ε C c) (hr₀ : 1 ≤ r₀) (hC : 0 < C) (hc : 0 < c)
include h hr₀ hC hc

theorem limit_left {q : ℂ} (hq : ‖q‖ < ε) :
    DifferentiableOn ℂ (limit Jr · q) (Metric.ball 0 ε) :=
  (h.uniform_left hr₀ hC hc hq).tendstoLocallyUniformlyOn.differentiableOn
    ((eventually_ge_atTop r₀).mono fun r hr => h.left r hr q hq) Metric.isOpen_ball

theorem limit_right {p : ℂ} (hp : ‖p‖ < ε) :
    DifferentiableOn ℂ (limit Jr p) (Metric.ball 0 ε) :=
  (h.uniform_right hr₀ hC hc hp).tendstoLocallyUniformlyOn.differentiableOn
    ((eventually_ge_atTop r₀).mono fun r hr => h.right r hr p hp) Metric.isOpen_ball

theorem diagonal {p : ℝ} (hp : |p| < ε) :
    HasDerivAt (fun t : ℝ => limit Jr t p) ((p : ℂ)^2 / 8) p := by
  have hp' : ‖(p : ℂ)‖ < ε := by simpa using hp
  have ha : (p : ℂ) ∈ Metric.ball 0 ε := mem_ball_zero_iff.mpr hp'
  have hd := (h.uniform_left hr₀ hC hc hp').tendstoLocallyUniformlyOn.deriv
    ((eventually_ge_atTop r₀).mono fun r hr => h.left r hr p hp') Metric.isOpen_ball
  have he : deriv (limit Jr · (p : ℂ)) (p : ℂ) = (p : ℂ)^2 / 8 :=
    tendsto_nhds_unique (hd.tendsto_at ha) (h.derivative p hp)
  rw [← he]
  exact ((h.limit_left hr₀ hC hc hp').differentiableAt
    (Metric.isOpen_ball.mem_nhds ha)).hasDerivAt.comp_ofReal

theorem reciprocal {p q : ℝ} (hp : |p| < ε) (hq : |q| < ε) :
    limit Jr p q * limit Jr q p = 1 := by
  have hp' : ‖(p : ℂ)‖ < ε := by simpa using hp
  have hq' : ‖(q : ℂ)‖ < ε := by simpa using hq
  exact tendsto_nhds_unique ((h.tendsto hr₀ hC hc hp' hq').mul
    (h.tendsto hr₀ hC hc hq' hp')) (h.two p q hp hq)

theorem cycle {p q : ℝ} (hp : |p| < ε) (hq : |q| < ε) :
    limit Jr p q * limit Jr q 0 = limit Jr p 0 := by
  have hp' : ‖(p : ℂ)‖ < ε := by simpa using hp
  have hq' : ‖(q : ℂ)‖ < ε := by simpa using hq
  have h₀ : |(0 : ℝ)| < ε := by rw [abs_zero]; exact (abs_nonneg _).trans_lt hp
  have hz : ‖(0 : ℂ)‖ < ε := by simpa using h₀
  have he : limit Jr p 0 * limit Jr 0 p = 1 := by
    simpa using h.reciprocal hr₀ hC hc hp h₀
  apply mul_right_cancel₀ (right_ne_zero_of_mul_eq_one he)
  rw [he]
  exact tendsto_nhds_unique (((h.tendsto hr₀ hC hc hp' hq').mul
    (h.tendsto hr₀ hC hc hq' hz)).mul (h.tendsto hr₀ hC hc hz hp')) (h.three p q hp hq)

/-- The cycle identity transports the diagonal derivative to an ordinary differential
equation on the real interval. This avoids choosing a logarithm. -/
theorem hasDerivAt_zero_slice {p : ℝ} (hp : |p| < ε) :
    HasDerivAt (fun t : ℝ => limit Jr t 0) ((p : ℂ)^2 / 8 * limit Jr p 0) p := by
  refine ((h.diagonal hr₀ hC hc hp).mul_const (limit Jr p 0)).congr_of_eventuallyEq ?_
  filter_upwards [continuous_abs.continuousAt.eventually (gt_mem_nhds hp)] with t ht
  exact (h.cycle hr₀ hC hc ht hp).symm

theorem real_eq {p q : ℝ} (hp : |p| < ε) (hq : |q| < ε) :
    limit Jr p q = Complex.exp (((p : ℂ)^3 - (q : ℂ)^3) / 24) := by
  let g (t : ℝ) := limit Jr t 0 * Complex.exp (-(t : ℂ)^3 / 24)
  have hg : ∀ t ∈ Ioo (-ε) ε, HasDerivAt g 0 t := by
    intro t ht
    have he := ((((hasDerivAt_id' (t : ℂ)).pow 3).neg.div_const 24).cexp).comp_ofReal
    have ha := h.hasDerivAt_zero_slice hr₀ hC hc (abs_lt.mpr ht)
    convert ha.mul he using 1
    dsimp
    ring
  have he : g p = g q := isOpen_Ioo.is_const_of_deriv_eq_zero (convex_Ioo _ _).isPreconnected
    (fun t ht => (hg t ht).differentiableAt.differentiableWithinAt)
    (fun t ht => (hg t ht).deriv) (abs_lt.mp hp) (abs_lt.mp hq)
  have h₀ : |(0 : ℝ)| < ε := by rw [abs_zero]; exact (abs_nonneg _).trans_lt hp
  have hu : limit Jr q 0 * limit Jr 0 q = 1 := by
    simpa using h.reciprocal hr₀ hC hc hq h₀
  apply mul_right_cancel₀ (left_ne_zero_of_mul_eq_one hu)
  rw [h.cycle hr₀ hC hc hp hq]
  apply mul_right_cancel₀ (Complex.exp_ne_zero (-(p : ℂ)^3 / 24))
  calc
    _ = g q := he
    _ = _ := by
      unfold g
      rw [mul_comm (Complex.exp _) (limit Jr q 0),mul_assoc, ← Complex.exp_add]
      congr 2
      ring

end Estimates
end LPP.SlopeAnalytic
