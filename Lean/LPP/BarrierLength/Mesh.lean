module

public import LPP.BarrierLength.Scale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Shared polynomial bounds for both spatial meshes -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

open Real

theorem exp_small {c C : ℝ} (hc : 0 < c) (hC : 0 < C) (N : ℝ) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, C * exp (-c*r0 δ) ≤ δ^N := by
  have ht : Tendsto (fun δ : ℝ => -log δ) (𝓝[>] 0) atTop :=
    tendsto_neg_atTop_iff.mpr tendsto_log_nhdsGT_zero
  filter_upwards [self_mem_nhdsWithin,ht.eventually (eventually_ge_atTop 1),
    ht.eventually (eventually_ge_atTop ((|log C|+N)/c))] with δ hd h₁ h₂
  change 0 < δ at hd
  have h₃ := mul_le_mul_of_nonneg_right ((div_le_iff₀ hc).mp h₂) (zero_le_one.trans h₁)
  have h₄ := (le_abs_self _).trans (le_mul_of_one_le_right (abs_nonneg (log C)) h₁)
  rw [← exp_log hC,← exp_add,rpow_def_of_pos hd,exp_le_exp,r0]
  linarith only [h₃,h₄]

structure Scale (δ h z : ℝ) : Prop where
  lower : δ^10 ≤ h
  upper : h ≤ 1
  pos : 0 < z
  size : r0 δ * h ≤ 4*z^2

theorem scale_eventually :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, Scale δ (4*r0 δ*rho δ^2) (eta δ) ∧ Scale δ (δ^10) (δ^3) := by
  filter_upwards [radius_eventually,
    radius_small (by norm_num : (0:ℝ) < 2/3) (by norm_num : (0:ℝ)<1/4) 1,
    radius_small (by norm_num : (0:ℝ) < 4) (by norm_num : (0:ℝ)<4) 1] with δ hd h₁ h₂
  obtain ⟨hd,hd',hr,hp,hp',he⟩ := hd
  rw [pow_one] at h₁ h₂
  have heq : rho δ^2 = δ^(2/3:ℝ) := by
    rw [rho,← rpow_mul_natCast hd.le]
    norm_num
  refine ⟨⟨?_,?_,he,?_⟩,⟨le_rfl,pow_le_one₀ hd.le hd',by positivity,?_⟩⟩
  · rw [heq]
    refine le_trans ?_ (le_mul_of_one_le_left (by positivity) (by linarith : 1 ≤ 4*r0 δ))
    rw [← rpow_natCast]
    exact rpow_le_rpow_of_exponent_ge hd hd' (by norm_num)
  · rw [heq]
    refine (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left h₁ (by norm_num : (0:ℝ) ≤ 4))
      (by positivity : 0 ≤ δ^(2/3:ℝ))).trans ?_
    rw [← mul_assoc,mul_assoc (4*(1/4:ℝ)),← rpow_add hd]
    norm_num
  · unfold eta
    exact le_of_eq (by ring)
  · refine (mul_le_mul_of_nonneg_right h₂ (by positivity : 0 ≤ δ^10)).trans ?_
    rw [mul_assoc,← rpow_natCast,← rpow_add hd]
    norm_num
    exact le_of_eq (by ring)

theorem big_grid :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ h : ℝ, δ^10 ≤ h → h ≤ 1 →
      ((grid (r0 δ+2) h).card:ℝ) ≤ δ^(-12:ℝ) := by
  filter_upwards [radius_eventually,radius_small (by norm_num : (0:ℝ) < 2)
    (by norm_num : (0:ℝ) < 1/18) 1] with δ hd hr
  obtain ⟨hd,_,h,_,_,_⟩ := hd
  rw [pow_one] at hr
  intro y hy hy'
  refine (grid_card (by linarith : 1 ≤ r0 δ+2)
    ((by positivity : 0 < δ^10).trans_le hy) hy').trans ?_
  refine (div_le_div_of_nonneg_left (by positivity) (by positivity) hy).trans ?_
  rw [div_le_iff₀ (by positivity),← rpow_natCast,← rpow_add hd]
  norm_num at hr ⊢
  linarith only [hr,h]

theorem cover_grid {h : ℝ} (hh : 0 < h) {x : ℝ} (hx : x ∈ wide δ) :
    ∃ y ∈ grid (r0 δ+2) h, y ≤ x ∧ x ≤ y+h := by
  have h₀ : 0 ≤ (x+(r0 δ+2))/h := div_nonneg (by linarith [hx.1]) hh.le
  let n := ⌊(x+(r0 δ+2))/h⌋₊
  refine ⟨-(r0 δ+2)+n*h,?_,?_,?_⟩
  · simp only [grid,Finset.mem_insert,Finset.mem_image,Finset.mem_range]
    exact Or.inr (Or.inr (Or.inr ⟨n,Nat.lt_succ_of_le (Nat.floor_mono
      (div_le_div_of_nonneg_right (by linarith [hx.2]) hh.le)),rfl⟩))
  · have h₁ : (n:ℝ)*h ≤ x+(r0 δ+2) := (le_div_iff₀ hh).mp (Nat.floor_le h₀)
    linarith
  · have h₂ : x+(r0 δ+2) < ((n:ℝ)+1)*h := (div_lt_iff₀ hh).mp (Nat.lt_floor_add_one _)
    linarith

end LPP.BarrierLength

