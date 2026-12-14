module

public import LPP.ConnectionScale.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Scale bounds when the connection duration is comparable to T/N -/

@[expose] public section
noncomputable section
open Set Filter Real

namespace LPP.ConnectionScale
open RewardScale

variable {A W F u N n η c C K : ℝ}

/-- Replace T/h in the scale estimates by the number of connections N. -/
theorem comparable (h : Bounds A W F u n η c C) (hN : 0 < N) (hn : 0 < n)
    (hη : η ∈ Ioo (0:ℝ) 1) (hc : 0 < c) (hC : 1 ≤ C) (hK : 1 ≤ K)
    (hup : n ≤ K*N) (hlo : N/K ≤ n) :
    Bounds A W F u N η (min (c*K^(-1+η)) (c/K^η)) (max (C*K^η) (C*K)) := by
  have hk := zero_lt_one.trans_le hK
  have hC' := zero_lt_one.trans_le hC
  constructor
  · refine (mul_le_mul_of_nonneg_right (min_le_left ..)
      (rpow_nonneg hN.le _)).trans (le_trans ?_ h.low)
    rw [mul_assoc,← mul_rpow hk.le hN.le]
    exact mul_le_mul_of_nonneg_left (rpow_le_rpow_of_nonpos hn hup
      (by linarith only [hη.2])) hc.le
  · refine h.high.trans (le_trans ?_ (mul_le_mul_of_nonneg_right
      (le_max_left ..) (rpow_nonneg hN.le _)))
    have hp := rpow_le_rpow_of_nonpos (div_pos hN hk) hlo (neg_nonpos.mpr hη.1.le)
    rw [div_eq_mul_inv,mul_rpow hN.le (by positivity),inv_rpow hk.le,
        rpow_neg hk.le,inv_inv] at hp
    exact (mul_le_mul_of_nonneg_left hp hC'.le).trans_eq (by ring)
  · refine (mul_le_mul_of_nonneg_right (min_le_right ..)
      (rpow_nonneg hN.le _)).trans (le_trans ?_ h.gain)
    rw [div_mul_eq_mul_div, mul_div_assoc,← div_rpow hN.le hk.le]
    exact mul_le_mul_of_nonneg_left (rpow_le_rpow (by positivity) hlo hη.1.le) hc.le
  · refine h.width.trans (le_trans ?_ (mul_le_mul_of_nonneg_right (le_max_right ..) hN.le))
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left hup hC'.le

/-- All consequences at one height. The last two bounds control the
constant term and the diameter penalty after joining the two halves. -/
structure Ready (A W F u N C c B L g : ℝ) : Prop where
  step : L/N ≤ u/W
  target : 10*B/N ≤ F/A
  cost : F/A ≤ 1
  positive : 2*(C*(F/A)*(2+log N)^2) ≤ 1
  gain : 1 ≤ c*(F*W/(A*u))
  loss : 1+200*B+(L+g/2) < c*(F*W/(A*u))*(g/2)

theorem eventually_ready {D d B L g : ℝ} (hη : 0 < η) (hc : 0 < c)
    (hC : 0 < C) (hD : 0 < D) (hd : 0 < d) (hg : 0 < g) :
    ∀ᶠ N : ℝ in atTop, ∀ {A W F u : ℝ}, Bounds A W F u N η c C →
      Ready A W F u N D d B L g := by
  have hp := tendsto_rpow_atTop hη
  have hp₁ := hp.const_mul_atTop hc
  have hp₂ := hp₁.const_mul_atTop hd
  filter_upwards [hp₁.eventually (eventually_ge_atTop (max L (10*B))),
    hp.eventually (eventually_ge_atTop C),
    hp₂.eventually (eventually_ge_atTop 1),
    (hp₂.atTop_mul_const (half_pos hg)).eventually
      (eventually_gt_atTop (1+200*B+(L+g/2))),
    eventually_gt_atTop (0:ℝ),eventually_window
      (by positivity : 0 ≤ 2*D*C) zero_lt_one hη] with N h₁ h₂ h₃ h₄ hN h₅
  intro A W F u h
  have hlo := h.low
  rw [show -1+η = η-1 by ring, rpow_sub_one hN.ne',← mul_div_assoc] at hlo
  have hhi := (le_max_left ..).trans h.high
  rw [rpow_neg hN.le,← div_eq_mul_inv] at hhi
  have hga := mul_le_mul_of_nonneg_left h.gain hd.le
  refine ⟨?_,?_,hhi.trans ((div_le_one (by positivity)).mpr h₂),?_,h₃.trans hga,?_⟩
  · exact (div_le_div_of_nonneg_right ((le_max_left ..).trans h₁) hN.le).trans
      (hlo.trans (min_le_right ..))
  · exact (div_le_div_of_nonneg_right ((le_max_right ..).trans h₁) hN.le).trans
      (hlo.trans (min_le_left ..))
  · have hh : 2*(D*(F/A)*(2+log N)^2) ≤ 2*(D*(C/N^η)*(2+log N)^2) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left hhi hD.le) (sq_nonneg _)) (by norm_num)
    refine hh.trans ?_
    rw [← mul_div_assoc,div_mul_eq_mul_div,← mul_div_assoc,div_le_iff₀ (by positivity)]
    unfold window at h₅
    linarith only [h₅]
  · exact h₄.trans_le (mul_le_mul_of_nonneg_right hga (half_pos hg).le)

end LPP.ConnectionScale
