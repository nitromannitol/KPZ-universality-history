module

public import LPP.BarrierLength.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Logarithmic windows, mesoscopic scales and grids on p. 166 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

open Real

def r0 (δ : ℝ) := log δ ^ 2
def rho (δ : ℝ) := δ^(1/3:ℝ)
def eta (δ : ℝ) := rho δ * r0 δ
def J (δ : ℝ) := Icc (-r0 δ) (r0 δ)
def wide (δ : ℝ) := Icc (-r0 δ - 2) (r0 δ + 2)

theorem radius_small {e C : ℝ} (he : 0 < e) (hC : 0 < C) (n : ℕ) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, r0 δ^n ≤ C*δ^(-e) := by
  have h := (isLittleO_abs_log_rpow_rpow_nhdsGT_zero (((2*n:ℕ)):ℝ) (neg_lt_zero.mpr he)).bound hC
  filter_upwards [self_mem_nhdsWithin,h] with δ hd hh
  change 0 < δ at hd
  simpa only [Real.norm_eq_abs,rpow_natCast,pow_mul,sq_abs,abs_of_nonneg (show 0 ≤
    (log δ^2)^n by positivity),abs_of_nonneg (show 0 ≤ δ^(-e) by positivity),r0] using hh

theorem radius_top : Tendsto r0 (𝓝[>] 0) atTop := by
  have h : Tendsto (fun δ : ℝ => -log δ) (𝓝[>] 0) atTop :=
    tendsto_neg_atTop_iff.mpr tendsto_log_nhdsGT_zero
  simpa only [Function.comp_def,neg_sq] using! (tendsto_pow_atTop (α:=ℝ) (by decide :
    (2:ℕ) ≠ 0)).comp h

theorem radius_eventually :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, 0 < δ ∧ δ ≤ 1 ∧ 1 ≤ r0 δ ∧ 0 < rho δ ∧
      rho δ ≤ 1 ∧ 0 < eta δ := by
  filter_upwards [self_mem_nhdsWithin,eventually_nhdsWithin_of_eventually_nhds
    (gt_mem_nhds (by norm_num : (0:ℝ) < 1)),radius_top.eventually (eventually_ge_atTop 1)]
    with δ hd h₁ hr
  change 0 < δ at hd
  have hp : 0 < rho δ := Real.rpow_pos_of_pos hd _
  exact ⟨hd,le_of_lt h₁,hr,hp,Real.rpow_le_one hd.le (le_of_lt h₁) (by norm_num),
    mul_pos hp (zero_lt_one.trans_le hr)⟩

open scoped Classical in
def grid (r h : ℝ) : Finset ℝ :=
  insert (-r) (insert r (insert 0 ((Finset.range (⌊2*r/h⌋₊+1)).image (fun i : ℕ => -r+i*h))))

theorem grid_contains (r h : ℝ) : -r ∈ grid r h ∧ r ∈ grid r h ∧ 0 ∈ grid r h := by
  simp [grid]

theorem grid_subset {h : ℝ} (hr : 0 ≤ r) (hh : 0 < h) :
    (grid r h : Set ℝ) ⊆ Icc (-r) r := by
  intro x hx
  simp only [grid,Finset.mem_coe,Finset.mem_insert,Finset.mem_image,Finset.mem_range] at hx
  rcases hx with rfl|rfl|rfl|⟨i,hi,rfl⟩
  · exact ⟨le_rfl,by linarith⟩
  · exact ⟨by linarith,le_rfl⟩
  · exact ⟨by linarith,hr⟩
  have hu := (Nat.cast_le (α:=ℝ) |>.mpr (Nat.le_of_lt_succ hi)).trans
    (Nat.floor_le (show 0 ≤ 2*r/h by positivity))
  exact ⟨le_add_of_nonneg_right (by positivity),by linarith only [(le_div_iff₀ hh).mp hu]⟩

theorem grid_card {h : ℝ} (hr : 1 ≤ r) (hh : 0 < h) (hh' : h ≤ 1) :
    ((grid r h).card:ℝ) ≤ 6*r/h := by
  classical
  let S := (Finset.range (⌊2*r/h⌋₊+1)).image (fun i : ℕ => -r+i*h)
  have hc : (grid r h).card ≤ ⌊2*r/h⌋₊+1+1+1+1 := by
    have ht : S.card ≤ ⌊2*r/h⌋₊+1 := Finset.card_image_le.trans_eq (Finset.card_range _)
    exact (Finset.card_insert_le _ _).trans (Nat.succ_le_succ
      ((Finset.card_insert_le _ _).trans (Nat.succ_le_succ
        ((Finset.card_insert_le _ _).trans (Nat.succ_le_succ ht)))))
  have ht := Nat.cast_le (α:=ℝ) |>.mpr hc
  push_cast at ht
  have hb := Nat.floor_le (show 0 ≤ 2*r/h by positivity)
  have h₁ : 1 ≤ r/h := (one_le_div hh).mpr (hh'.trans hr)
  rw [mul_div_assoc] at hb ht ⊢
  linarith only [ht,hb,h₁]

theorem grid_near {h x : ℝ} (hh : 0 < h) (hx : x ∈ Icc (-r) r) :
    ∃ y ∈ grid r h, |x-y| ≤ h := by
  have h₀ : 0 ≤ (x+r)/h := div_nonneg (by linarith [hx.1]) hh.le
  let n := ⌊(x+r)/h⌋₊
  refine ⟨-r+n*h,?_,?_⟩
  · simp only [grid,Finset.mem_insert,Finset.mem_image,Finset.mem_range]
    exact Or.inr (Or.inr (Or.inr ⟨n,Nat.lt_succ_of_le (Nat.floor_mono
      (div_le_div_of_nonneg_right (by linarith [hx.2]) hh.le)),rfl⟩))
  have h₁ : (n:ℝ)*h ≤ x+r := (le_div_iff₀ hh).mp (Nat.floor_le h₀)
  have h₂ : x+r < ((n:ℝ)+1)*h := (div_lt_iff₀ hh).mp (Nat.lt_floor_add_one _)
  rw [abs_le]
  constructor <;> linarith

end LPP.BarrierLength

