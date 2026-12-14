module

public import LPP.LandscapeBounds.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A uniform bound on the deterministic factor in DOV22, Corollary 10.7 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.LandscapeBounds
open Landscape ParabolicBox

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h s t u v x y z r a c C : ℝ} {hh : 0 < h}

open Real

private theorem size_upper (hr : 1 ≤ r) (hst : s < t) (hs : 0 ≤ s) (ht : t ≤ 1)
    (hx : |x| ≤ r) (hy : |y| ≤ r) : 2 * size s x t y ≤ (2+r)^2 := by
  have h₁ : 0 ≤ r := zero_le_one.trans hr
  have he : sqrt (x^2+s^2+y^2+t^2) ≤ 2*r := by
    rw [sqrt_le_iff]
    refine ⟨by positivity,?_⟩
    have hp (z : ℝ) (hz : |z| ≤ r) : z^2 ≤ r^2 :=
      (sq_abs z).symm.le.trans (pow_le_pow_left₀ (abs_nonneg z) hz 2)
    linarith only [hp x hx,hp y hy,pow_le_pow_left₀ hs
      (hst.le.trans (ht.trans hr)) 2,pow_le_pow_left₀ (hs.trans hst.le) (ht.trans hr) 2]
  unfold size
  linarith only [he,sq_nonneg r]

private theorem short_time {d : ℝ} (hd : 0 < d) :
    -(d^(1/4:ℝ))*log d ≤ 4 := by
  have hw : 0 < d^(1/4:ℝ) := by positivity
  have he := mul_le_mul_of_nonneg_left
    (log_le_sub_one_of_pos (inv_pos.mpr hw)) hw.le
  rw [log_inv,log_rpow hd,mul_sub,mul_inv_cancel₀ hw.ne'] at he
  linarith only [he,hw]

private theorem log_lower (hr : 1 ≤ r) : 1 / 2 ≤ log (2+r) := by
  have he := log_le_sub_one_of_pos (show (0:ℝ) < 2⁻¹ by positivity)
  rw [log_inv] at he
  exact le_trans (by linarith only [he] : 1 / 2 ≤ log 2)
    (log_le_log (by norm_num) (by linarith only [hr]))

theorem penalty_upper (hr : 1 ≤ r) (hst : s < t) (hs : 0 ≤ s) (ht : t ≤ 1)
    (hx : |x| ≤ r) (hy : |y| ≤ r) :
    penalty s x t y ≤ 100 * (log (2+r))^2 := by
  let d := t-s
  let L := log (2+r)
  let R := size s x t y
  have he : 2*R ≤ (2+r)^2 := size_upper hr hst hs ht hx hy
  have hd : 0 < d := sub_pos.mpr hst
  have hd' : d ≤ 1 := (sub_le_self _ hs).trans ht
  have hR : 1 ≤ R := by
    unfold R size
    linarith only [sqrt_nonneg (x^2+s^2+y^2+t^2)]
  have hR' := zero_lt_one.trans_le hR
  have hL : 1/2 ≤ L := log_lower hr
  have hL' : 0 < L := by linarith only [hL]
  have h₁ : log (2*R) ≤ 2*L := by
    have h := log_le_log (by positivity) he
    rw [log_pow,Nat.cast_ofNat] at h
    exact h
  have h₂ : log R ≤ 10*L :=
    (log_le_log hR' (by linarith only [hR] : R ≤ 2*R)).trans (by linarith only [h₁,hL])
  have h₃ : d^(1/4:ℝ)*log (2*R/d) ≤ 10*L := by
    rw [log_div (by positivity) hd.ne']
    have hp : d^(1/4:ℝ)*log (2*R) ≤ log (2*R) :=
      mul_le_of_le_one_left (log_nonneg (by linarith only [hR]))
        (rpow_le_one hd.le hd' (by norm_num))
    linarith only [hp,hL,h₁,short_time hd]
  have hp : 0 ≤ log (2*R/d) :=
    log_nonneg ((one_le_div hd).mpr (by linarith only [hR,hd']))
  change d^(1/3:ℝ) * log (2*R/d)^(4/3:ℝ) * log R^(2/3:ℝ) ≤ 100 * L^2
  have hm : d^(1/3:ℝ)*log (2*R/d)^(4/3:ℝ) =
      (d^(1/4:ℝ)*log (2*R/d))^(4/3:ℝ) := by
    rw [mul_rpow (by positivity) hp,← rpow_mul hd.le]
    norm_num
  rw [hm]
  refine (mul_le_mul (rpow_le_rpow (by positivity) h₃ (by norm_num))
    (rpow_le_rpow (log_nonneg hR) h₂ (by norm_num)) (rpow_nonneg (log_nonneg hR) _)
    (by positivity)).trans_eq ?_
  rw [← rpow_add (by positivity),show (4/3:ℝ)+2/3 = ((2:ℕ):ℝ) by norm_num,rpow_natCast]
  ring

theorem bounded.corrected (hb : bounded M a) (ha : 0 ≤ a) (hr : 1 ≤ r) :
    corrected r (100*a) M := by
  intro s t hst hs ht x y hx hy
  refine (hb s t hst x y).trans ((mul_le_mul_of_nonneg_left
    (penalty_upper hr hst hs ht hx hy) ha).trans_eq ?_)
  ring

end LPP.LandscapeBounds
