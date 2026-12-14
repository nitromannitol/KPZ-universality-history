module

public import LPP.StationaryOutput.Rates
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Comparison of window parameters at the rounded cut -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.StationaryOutput

open TightGrid Shape Contact Landscape StartLaw NeighborWidth LowerTail
open Profile (Z H Realization)
open Layer (K layerAlarm measurableSet_layerAlarm layer_tail)
open Stationary (State Update)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β v d b e m h y : ℝ} {N : ℕ} {T i j : ℤ}

variable {z D R a c C u : ℝ} {w : ℕ} {s : State}

structure Aligned (μ : Measure ℝ) [IsProbabilityMeasure μ] (e α β : ℝ)
    (N : ℕ) (T j : ℤ) (B : ℝ) : Prop where
  positive : 0 < T
  cost : A μ e positive ≤ B * scale N α
  width : W μ e positive ≤ B * space N β
  center : |StartLaw.center (velocity μ e) T j| ≤ B * W μ e positive

private theorem cut_power {p : ℝ} (hp : 0 ≤ p) (hh : 0 < h)
    (hl : (N:ℝ)*(h/2) ≤ T) (hu : (T:ℝ) ≤ N*h) :
    (h/2)^p*(N:ℝ)^p ≤ (T:ℝ)^p ∧ (T:ℝ)^p ≤ h^p*(N:ℝ)^p := by
  rw [mul_comm ((h/2)^p),mul_comm (h^p),← Real.mul_rpow (by positivity) (by positivity),
    ← Real.mul_rpow (by positivity) hh.le]
  exact ⟨Real.rpow_le_rpow (by positivity) hl hp,
    Real.rpow_le_rpow (le_trans (by positivity) hl) hu hp⟩

theorem aligned (hμ : ConditionB μ) (hα : 0 < α) (hβ : 0 < β) (hh : 0 < h)
    (d m y : ℝ) : ∃ B : ℝ, 0 < B ∧ ∀ᶠ N : ℕ in atTop,
      Aligned μ (tilt N α β d m) α β N ⌊(N:ℝ)*h⌋ (terminal N (velocity μ d) β h y) B := by
  obtain ⟨D,hD,hc⟩ := center_terminal hμ hβ hh α d m y
  obtain ⟨c,U,hc',hU,hu⟩ := DualRatio.scales hμ (show 0 ≤ |d|+1 by positivity)
  let B := max (U*h^(1/3:ℝ)/α) (max (U*h^(2/3:ℝ)/β) (D/(c*(h/2)^(2/3:ℝ))))
  have hB : 0 < B := by unfold B; positivity
  refine ⟨B,hB,?_⟩
  have ht : Tendsto (fun N : ℕ => (N:ℝ)*h) atTop atTop :=
    tendsto_natCast_atTop_atTop.atTop_mul_const hh
  filter_upwards [ht.eventually (eventually_gt_atTop 2),hc,
    (tilt_tendsto α β d m).abs.eventually (ge_mem_nhds (show |d| < |d|+1 by linarith))]
    with N hn hne he
  let T := ⌊(N:ℝ)*h⌋
  have hl : (N:ℝ)*(h/2) ≤ (T:ℝ) := by
    dsimp only [T]
    linarith only [Int.lt_floor_add_one ((N:ℝ)*h),hn]
  have ht' : (T:ℝ) ≤ (N:ℝ)*h := Int.floor_le _
  have hT : 0 < T := Int.cast_pos.mp (by linarith only [hn,hl] : 0 < (T:ℝ))
  have hs := hu _ he hT
  have hw := cut_power (by norm_num : 0 ≤ (2/3:ℝ)) hh hl ht'
  have ha := cut_power (by norm_num : 0 ≤ (1/3:ℝ)) hh hl ht'
  refine ⟨hT,?_,?_,?_⟩
  · have h₁ : U*h^(1/3:ℝ)/α ≤ B := le_max_left ..
    refine hs.2.2.2.trans ((mul_le_mul_of_nonneg_left ha.2 hU.le).trans ?_)
    rw [scale,← mul_assoc,← mul_assoc]
    exact mul_le_mul_of_nonneg_right ((div_le_iff₀ hα).mp h₁) (by positivity)
  · have h₁ : U*h^(2/3:ℝ)/β ≤ B := (le_max_left ..).trans (le_max_right ..)
    refine hs.2.1.trans ((mul_le_mul_of_nonneg_left hw.2 hU.le).trans ?_)
    rw [space,← mul_assoc,← mul_assoc]
    exact mul_le_mul_of_nonneg_right ((div_le_iff₀ hβ).mp h₁) (by positivity)
  have h₁ : D/(c*(h/2)^(2/3:ℝ)) ≤ B := (le_max_right ..).trans (le_max_right ..)
  refine hne.trans (le_trans ?_ (mul_le_mul_of_nonneg_left
    ((mul_le_mul_of_nonneg_left hw.1 hc'.le).trans hs.1) hB.le))
  rw [← mul_assoc c,← mul_assoc B]
  exact mul_le_mul_of_nonneg_right ((div_le_iff₀ (by positivity)).mp h₁) (by positivity)

end LPP.StationaryOutput
