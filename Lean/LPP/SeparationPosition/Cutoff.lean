module

public import LPP.SeparationPosition.Envelope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Choosing the comparison record under an envelope, pp. 112–113 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.SeparationPosition

/-- Scale cut off before retreating to the most recent record. The
integer b is the current dyadic envelope exponent. -/
def cutoff (M ξ : ℝ) (r m b : ℕ) : ℕ :=
  min m r - ⌈M+b+2*ξ*max ((r:ℝ)-m) 0⌉₊

variable {M ξ κ J : ℝ} {m p r b j : ℕ}

theorem cutoff_le (M ξ : ℝ) (r m b : ℕ) :
    cutoff M ξ r m b ≤ m ∧ cutoff M ξ r m b ≤ r :=
  ⟨(Nat.sub_le ..).trans (min_le_left ..),(Nat.sub_le ..).trans (min_le_right ..)⟩

theorem cutoff_margin (hj : j ≤ cutoff M ξ r m b) (hj' : 0 < j) :
    (j:ℝ) + (M+b+2*ξ*max ((r:ℝ)-m) 0) ≤ min (m:ℝ) r := by
  let z := M+b+2*ξ*max ((r:ℝ)-m) 0
  have hl : j + ⌈z⌉₊ ≤ min m r := by
    change j ≤ min m r - ⌈z⌉₊ at hj
    omega
  have hr : (j:ℝ) + ↑⌈z⌉₊ ≤ min (m:ℝ) r := by exact_mod_cast hl
  exact le_trans (add_le_add_right (Nat.le_ceil z) _) hr

theorem cutoff_distance (hξ : ξ ∈ Ioc (0:ℝ) 1)
    (hj : j ≤ cutoff M ξ r m b) (hj' : 0 < j) (hmp : m ≤ p) :
    M+b+ξ*|(p:ℝ)-r| ≤ (p:ℝ)-j := by
  have hm := cutoff_margin hj hj'
  have hm₁ := hm.trans (min_le_left ..)
  have hm₂ := hm.trans (min_le_right ..)
  have hmp' : (m:ℝ) ≤ p := by exact_mod_cast hmp
  have hx := mul_nonneg hξ.1.le (le_max_right ((r:ℝ)-m) 0)
  rcases le_total (r:ℝ) p with h|h
  · rw [abs_of_nonneg (sub_nonneg.mpr h)]
    linarith only [hm₂,hx,mul_le_mul_of_nonneg_right hξ.2 (sub_nonneg.mpr h)]
  rw [abs_of_nonpos (sub_nonpos.mpr h)]
  have h' := mul_le_mul_of_nonneg_left (show (r:ℝ)-p ≤ max ((r:ℝ)-m) 0 from
    (sub_le_sub_left hmp' _).trans (le_max_left ..)) hξ.1.le
  linarith only [hm₁,hx,h',hmp']

theorem cutoff_radius (hM : 1 ≤ M) (hξ : ξ ∈ Ioc (0:ℝ) 1)
    (hJ : 4 ≤ J) (hJξ : 2 ≤ J*ξ)
    (hj : j ≤ cutoff M ξ r m b) (hj' : 0 < j) (hmp : m ≤ p) :
    2*((b:ℝ)+1) + M + 2*|(p:ℝ)-r| ≤ J*((p:ℝ)-j) := by
  have hb : 0 ≤ (b:ℝ) := by positivity
  have h₁ := mul_le_mul_of_nonneg_left (cutoff_distance hξ hj hj' hmp) (by linarith : 0 ≤ J)
  have h₂ := mul_le_mul_of_nonneg_right hJξ (abs_nonneg ((p:ℝ)-r))
  have h₃ := mul_le_mul_of_nonneg_right hJ (show 0 ≤ M+b by linarith)
  linarith only [hM,hb,h₁,h₂,h₃]

theorem cutoff_exponent (hM : 1 ≤ M) (hξ : 0 < ξ)
    (hξκ : 6*ξ ≤ κ) (r m b : ℕ) :
    let u := cutoff M ξ r m b
    (m:ℝ)-u - (κ-ξ)*((r:ℝ)-u) ≤ M+1+b+shape (κ/2) r m := by
  intro u
  let z := M+b+2*ξ*max ((r:ℝ)-m) 0
  have hz : 0 ≤ z := by
    have hb : 0 ≤ (b:ℝ) := by positivity
    unfold z
    linarith only [hM,hb,mul_nonneg hξ.le (le_max_right ((r:ℝ)-m) 0)]
  have hceil := Nat.ceil_lt_add_one hz
  have hu : min (m:ℝ) r ≤ (u:ℝ) + ↑⌈z⌉₊ := by
    have hu' : min m r ≤ u + ⌈z⌉₊ := by
      change min m r ≤ min m r - ⌈z⌉₊ + ⌈z⌉₊
      omega
    exact_mod_cast hu'
  have hum : (u:ℝ) ≤ m := by exact_mod_cast (cutoff_le M ξ r m b).1
  have hur : (u:ℝ) ≤ r := by exact_mod_cast (cutoff_le M ξ r m b).2
  have hpos : 0 ≤ κ-ξ := by linarith only [hξκ,hξ]
  unfold shape
  unfold z at hceil hu
  rcases le_total (m:ℝ) r with h|h
  · rw [min_eq_left h] at hu
    rw [max_eq_left (sub_nonneg.mpr h)] at hceil hu
    have h₁ := mul_le_mul_of_nonneg_left (sub_le_sub_left hum (r:ℝ)) hpos
    have h₂ := mul_le_mul_of_nonneg_right hξκ (sub_nonneg.mpr h)
    linarith only [hu,hceil,h₁,h₂,le_max_left (κ/2*((m:ℝ)-r)) ((m:ℝ)-r)]
  rw [min_eq_right h] at hu
  rw [max_eq_right (sub_nonpos.mpr h)] at hceil hu
  linarith only [hu,hceil,mul_nonneg hpos (sub_nonneg.mpr hur),
    le_max_right (κ/2*((m:ℝ)-r)) ((m:ℝ)-r)]

end LPP.SeparationPosition
