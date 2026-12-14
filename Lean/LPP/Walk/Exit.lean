module

public import LPP.Walk.Retreat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Uniform confinement and score for one specified terminal -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory Layer LowerTail Directional Contact Slab
open Real (log)
open Stationary Ancestors
open scoped Classical

/-- The constants in the short-interval argument before choosing exponential
thresholds. The factor G controls the excursion from the pinned endpoint. -/
structure ShortSetup (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    {U : ℤ} (hU : 0 < U) (l : ℤ) (c X Y d θ η R r G : ℝ) (σ : State) : Prop where
  update : ∀ w, Update w σ
  speed : |velocity μ p| ≤ 1
  width : 1 ≤ (width μ p hU:ℝ)
  upper : Upper μ p hU l c θ d X (environment σ)
  osc : Modulus μ p hU l c (R+3) η Y σ
  θpos : 0 < θ
  ηpos : 0 < η
  xpos : 0 ≤ X
  ypos : 0 ≤ Y
  dpos : 0 < d
  time : r ∈ Ioc (0:ℝ) 1
  drift : G ∈ Icc (0:ℝ) 1
  gain : (X*log (2+R) + Y*4^η)*r^θ ≤ d*G

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p c X Y d θ η R r G : ℝ}
    {l U s t : ℤ} {hU : 0 < U} {σ : State} {a : Site}

namespace ShortSetup
variable (h : ShortSetup μ p hU l c X Y d θ η R r G σ)
include h

theorem modulus (hl : l ≤ t) (ht : t ≤ layer a) (ha : layer a ≤ l+U)
    (hτ : ((layer a:ℝ)-t)/U ≤ r) (hx : |coord μ p hU c a| ≤ R)
    {H : ℝ} (hH : H ≤ 3) (he : |coord μ p hU c (back σ a t)-coord μ p hU c a| ≤ H) :
    -(Y*(r+H)^η) ≤ Z μ p (costScale μ p hU) a σ -
      Z μ p (costScale μ p hU) (back σ a t) σ := by
  have hb := layer_back σ ht
  have hp := (abs_sub_abs_le_abs_sub _ _).trans he
  have hi : |coord μ p hU c (back σ a t)| ≤ R+3 := by linarith only [hp,hx,hH]
  have hh := h.osc (back σ a t) ⟨by rwa [hb],by rw [hb]; exact ht.trans ha,hi⟩
    a ⟨hl.trans ht,ha,hx.trans (by linarith)⟩
  rw [back_delta σ ht] at hh
  apply (neg_le_neg (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow _ (add_le_add hτ he)
    h.ηpos.le) h.ypos)).trans (abs_le.mp hh).1
  have hu : 0 < (U:ℝ) := Int.cast_pos.mpr hU
  have hh' : 0 ≤ (layer a:ℝ)-t := sub_nonneg.mpr (Int.cast_le.mpr ht)
  positivity

theorem improve (hl : l ≤ t) (ht : t < layer a) (ha : layer a ≤ l+U)
    (hτ : ((layer a:ℝ)-t)/U ≤ r) (hx : |coord μ p hU c a| ≤ R)
    (he : |coord μ p hU c (back σ a t)-coord μ p hU c a| ≤ 3) :
    |coord μ p hU c (back σ a t)-coord μ p hU c a| ≤ G := by
  have hu := retreat_upper h.update h.θpos h.dpos h.xpos h.upper hl ht ha hτ
  have hl' := h.modulus hl ht.le ha hτ hx le_rfl he
  have hr := h.time.1
  have hh := mul_le_mul_of_nonneg_left (Real.rpow_le_rpow
    (show 0 ≤ r+3 by positivity) (show r+3 ≤ 4 by linarith only [h.time.2]) h.ηpos.le) h.ypos
  have hh' := mul_le_mul_of_nonneg_left
    (Real.log_le_log (by positivity) (add_le_add (le_refl 2) hx)) h.xpos
  have he' : d*(r^θ)⁻¹ * |coord μ p hU c (back σ a t)-coord μ p hU c a| ≤
      X*log (2+R) + Y*4^η := by linarith only [hu,hl',hh,hh']
  have hd := h.dpos
  apply le_of_mul_le_mul_left _ hd
  refine le_trans ?_ h.gain
  refine le_trans ?_ (mul_le_mul_of_nonneg_right he' (by positivity : 0 ≤ r^θ))
  exact le_of_eq (by field_simp)

theorem no_exit (hl : l ≤ t) (ht : t ≤ layer a) (ha : layer a ≤ l+U)
    (hτ : ((layer a:ℝ)-t)/U ≤ r) (hx : |coord μ p hU c a| ≤ R) :
    |coord μ p hU c (back σ a t)-coord μ p hU c a| ≤ G := by
  induction n : (layer a-t).toNat generalizing t with
  | zero =>
    rw [show t = layer a by omega,back_self,sub_self,abs_zero]
    exact h.drift.1
  | succ n ih =>
    have ht' : t+1 ≤ layer a := by omega
    have hu : 0 < (U:ℝ) := Int.cast_pos.mpr hU
    have hh : ((layer a:ℝ)-↑(t+1:ℤ))/U ≤ r :=
      (div_le_div_of_nonneg_right (sub_le_sub le_rfl (Int.cast_le.mpr (by omega))) hu.le).trans hτ
    have hi := ih (t:=t+1) (by omega) ht' hh (by omega)
    refine h.improve hl (by omega) ha hτ hx ?_
    have hs := retreat_step h.update ht' h.speed h.width c
    exact (abs_sub_le _ (coord μ p hU c (back σ a (t+1))) _).trans
      ((add_le_add hs (hi.trans h.drift.2)).trans_eq (by norm_num))

end ShortSetup
end LPP.Walk
