module

public import LPP.Truncated.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The logarithmic window on p. 141 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology

namespace LPP.Truncated
open Stationary Layer Shape Landscape LowerTail Contact NeighborWidth StartLaw
open Profile (H pinned Row Realization)
open GaussianMax (peak)
open RecoveryBox (Index)
open BlockDensity (ArrayEnv)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T j : ℤ} {a : ℕ} {s : State}
  {d e p r v R B C c z n : ℝ}

open Real

def radius (n : ℝ) : ℕ := ⌈n*log (2+n)^4⌉₊

theorem radius_ge (n : ℝ) : n*log (2+n)^4 ≤ (radius n:ℝ) := Nat.le_ceil _

theorem radius_bounds {ε : ℝ} (hε : 0 < ε) (hB : 0 < B) :
    ∀ᶠ n : ℝ in atTop, n ≤ (radius n:ℝ) ∧ (radius n:ℝ)+1 ≤ B*n^(1+ε) := by
  have h := (isLittleO_log_rpow_rpow_atTop ((4:ℕ):ℝ) hε).bound
    (show 0 < B/48 by positivity)
  filter_upwards [h,eventually_ge_atTop (2:ℝ),
    tendsto_log_atTop.eventually (eventually_ge_atTop 1)] with n hn h₂ h₁
  have hn' := zero_lt_two.trans_le h₂
  have hb := (log_le_log hn' (by linarith : n ≤ 2+n))
  have hx := h₁.trans hb
  have he : 1 ≤ log (2+n)^4 := one_le_pow₀ hx
  have hy := le_mul_of_one_le_right hn'.le he
  refine ⟨hy.trans (radius_ge _),?_⟩
  have ht : 2+n ≤ n^2 := by nlinarith only [h₂]
  have hl := log_le_log (by positivity : 0 < 2+n) ht
  rw [log_pow,Nat.cast_ofNat] at hl
  have hk := pow_le_pow_left₀ (zero_le_one.trans hx) hl 4
  simp only [Real.rpow_natCast, Real.norm_eq_abs,
    abs_of_nonneg (by positivity : 0 ≤ log n ^ 4), abs_of_nonneg (by positivity : 0 ≤ n^ε)] at hn
  have hc := Nat.ceil_lt_add_one (show 0 ≤ n * log (2+n)^4 by positivity)
  unfold radius
  rw [add_comm (1:ℝ) ε,rpow_add_one hn'.ne']
  linarith only [hc,h₂,hy,mul_le_mul_of_nonneg_left hk hn'.le,mul_le_mul_of_nonneg_left hn hn'.le]

theorem all_feasible (hμ : ConditionB μ) {R ε : ℝ} (hε : 0 < ε) (hc : 0 < c) :
    ∀ᶠ n : ℝ in atTop, ∀ d : ℝ, |d| ≤ R → ∀ {T : ℤ}, c*n^(1+ε) ≤ (T:ℝ) →
      ∀ j : ℤ, |(j:ℝ)-velocity μ d*T| ≤ 1 → Fits T j (radius n) := by
  let b := min (velocity μ R) (1-velocity μ (-R))
  have hb : 0 < b := lt_min (velocity_range hμ R).1 (sub_pos.mpr (velocity_range hμ (-R)).2)
  filter_upwards [radius_bounds hε (mul_pos hb hc),eventually_ge_atTop (1:ℝ)]
    with n hn hn' d hd T ht j hj i
  have hp := zero_lt_one.trans_le hn'
  have ht' : 0 ≤ (T:ℝ) := le_trans (by positivity) ht
  have hl : b ≤ velocity μ d :=
    (min_le_left ..).trans ((strictAnti_velocity hμ).antitone (abs_le.mp hd).2)
  have hu : b ≤ 1-velocity μ d :=
    (min_le_right ..).trans (sub_le_sub_left ((strictAnti_velocity hμ).antitone (abs_le.mp hd).1) _)
  have h₁ : (radius n:ℝ)+1 ≤ b*T :=
    hn.2.trans (by rw [mul_assoc]; exact mul_le_mul_of_nonneg_left ht hb.le)
  have h₂ : |(i.val:ℝ)| ≤ radius n := by exact_mod_cast RecoveryBox.index_le i
  have ha := h₁.trans (mul_le_mul_of_nonneg_right hl ht')
  have hc' := h₁.trans (mul_le_mul_of_nonneg_right hu ht')
  rw [feasible_iff]
  obtain ⟨hx,hy⟩ := abs_le.mp h₂
  obtain ⟨hx',hy'⟩ := abs_le.mp hj
  constructor
  · exact Int.cast_le (R:=ℝ) |>.mp (by rw [Int.cast_sub];linarith only [hx,hy',hc'])
  · exact Int.cast_le (R:=ℝ) |>.mp (by linarith only [hy,hx',ha])

end LPP.Truncated
