module

public import LPP.SlopeAnalytic.Real
public import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Identification of the two-slope transform, (14.3) -/

@[expose] public section
noncomputable section
open Set Filter
open scoped Topology

namespace LPP.SlopeAnalytic

variable {Jr : ℝ → ℂ → ℂ → ℂ} {r₀ ε C c : ℝ}

/-- Equality on a real interval determines a holomorphic function on the disk. -/
theorem eqOn_disk {f g : ℂ → ℂ} (hε : 0 < ε)
    (hf : DifferentiableOn ℂ f (Metric.ball 0 ε))
    (hg : DifferentiableOn ℂ g (Metric.ball 0 ε))
    (he : ∀ x : ℝ, |x| < ε → f x = g x) : EqOn f g (Metric.ball 0 ε) := by
  refine (hf.analyticOnNhd Metric.isOpen_ball).eqOn_of_preconnected_of_mem_closure
    (hg.analyticOnNhd Metric.isOpen_ball) (convex_ball _ _).isPreconnected
    (Metric.mem_ball_self hε) ?_
  refine Metric.mem_closure_iff.mpr fun δ hδ => ?_
  let x := min ε δ / 2
  have hx : 0 < x := half_pos (lt_min hε hδ)
  have ht : x < min ε δ := half_lt_self (lt_min hε hδ)
  refine ⟨(x : ℂ), ⟨he x ((abs_of_pos hx).symm ▸ (lt_min_iff.mp ht).1), ?_⟩, ?_⟩
  · exact fun h => hx.ne' (Complex.ofReal_eq_zero.mp h)
  · simpa only [dist_zero_left, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hx] using
      (lt_min_iff.mp ht).2

theorem Estimates.limit_eq (h : Estimates Jr r₀ ε C c) (hr₀ : 1 ≤ r₀)
    (hε : 0 < ε) (hC : 0 < C) (hc : 0 < c)
    {p q : ℂ} (hp : ‖p‖ < ε) (hq : ‖q‖ < ε) :
    limit Jr p q = Complex.exp ((p^3-q^3)/24) := by
  refine eqOn_disk (g := fun z => Complex.exp ((p^3-z^3)/24)) hε
    (h.limit_right hr₀ hC hc hp) (by fun_prop) ?_ (mem_ball_zero_iff.mpr hq)
  intro y hy
  refine eqOn_disk (g := fun z => Complex.exp ((z^3-(y : ℂ)^3)/24)) hε
    (h.limit_left hr₀ hC hc (q := (y : ℂ)) (by simpa using hy)) (by fun_prop)
    (fun x hx => h.real_eq hr₀ hC hc hx hy) (mem_ball_zero_iff.mpr hp)

/-- The error bound with its explicit constant is independent of the underlying field. -/
theorem Estimates.bound (h : Estimates Jr r₀ ε C c) (hr₀ : 1 ≤ r₀)
    (hε : 0 < ε) (hC : 0 < C) (hc : 0 < c) {r : ℝ} (hr : r₀ ≤ r)
    {p q : ℂ} (hp : ‖p‖ < ε) (hq : ‖q‖ < ε) :
    ‖Jr r p q - Complex.exp ((p^3-q^3)/24)‖ ≤ constant C c * Real.exp (-c*r) := by
  rw [← h.limit_eq hr₀ hε hC hc hp hq]
  exact h.error hr₀ hC hc hr hp hq

theorem identify_uniform (hr₀ : 1 ≤ r₀) (hε : 0 < ε) (hC : 0 < C) (hc : 0 < c) :
    ∃ K : ℝ, 0 < K ∧ ∀ Jr, Estimates Jr r₀ ε C c → ∀ r ≥ r₀,
      ∀ p q : ℂ, ‖p‖ < ε → ‖q‖ < ε →
        ‖Jr r p q - Complex.exp ((p^3-q^3)/24)‖ ≤ K * Real.exp (-c*r) :=
  ⟨constant C c, constant_pos hC hc, fun _ h _ hr _ _ hp hq =>
    h.bound hr₀ hε hC hc hr hp hq⟩

theorem identify (h : Estimates Jr r₀ ε C c) (hr₀ : 1 ≤ r₀)
    (hε : 0 < ε) (hC : 0 < C) (hc : 0 < c) :
    ∃ K : ℝ, 0 < K ∧ ∀ r ≥ r₀, ∀ p q : ℂ, ‖p‖ < ε → ‖q‖ < ε →
      ‖Jr r p q - Complex.exp ((p^3-q^3)/24)‖ ≤ K * Real.exp (-c*r) :=
  ⟨constant C c, constant_pos hC hc, fun _ hr _ _ hp hq => h.bound hr₀ hε hC hc hr hp hq⟩

end LPP.SlopeAnalytic
