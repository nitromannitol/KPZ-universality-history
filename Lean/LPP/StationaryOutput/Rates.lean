module

public import LPP.StationaryOutput.Exact
public import LPP.StartLaw.Tail
public import LPP.DualRatio.Proposition
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Drift-dependent station and characteristic scales -/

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

theorem tilt_eq (N : ℕ) (α β d m : ℝ) :
    tilt N α β d m = d + (α*m/β)/(N:ℝ)^(1/3:ℝ) := by
  unfold tilt scale space
  rw [show (2/3:ℝ) = 1/3+1/3 by norm_num]
  rcases eq_or_ne N 0 with hN|hN
  · simp [hN,Real.zero_rpow]
  rw [Real.rpow_add (by positivity : 0 < (N:ℝ))]
  rcases eq_or_ne β 0 with hβ|hβ
  · simp [hβ]
  field_simp

theorem tilt_tendsto (α β d m : ℝ) :
    Tendsto (fun N : ℕ => tilt N α β d m) atTop (𝓝 d) := by
  simp_rw [tilt_eq]
  have hn : Tendsto (fun N : ℕ => (N:ℝ)^(1/3:ℝ)) atTop atTop :=
    (tendsto_rpow_atTop (by norm_num : (0:ℝ) < 1/3)).comp tendsto_natCast_atTop_atTop
  simpa using (tendsto_const_nhds (x:=d)).add
    ((tendsto_const_nhds (x:=α*m/β)).div_atTop hn)

theorem terminal_tendsto (hβ : 0 < β) (v h y : ℝ) :
    Tendsto (fun N : ℕ => ((terminal N v β h y:ℝ)-v*⌊(N:ℝ)*h⌋)/space N β)
      atTop (𝓝 y) := by
  simpa only [pos,Layer.x,LimitCut.layer_snap,sub_zero,terminal,id_eq] using
    LimitCut.tendsto_pos (k:=id) tendsto_id hβ v h y

theorem terminal_gap_tendsto (hβ : 0 < β) (v h y : ℝ) :
    Tendsto (fun N : ℕ =>
      (((terminal N v β h y - terminal N v β h 0:ℤ):ℝ)/space N β)) atTop (𝓝 y) := by
  simpa only [sub_zero,← sub_div,sub_sub_sub_cancel_right,Int.cast_sub] using
    (terminal_tendsto hβ v h y).sub (terminal_tendsto hβ v h 0)

private theorem velocity_le (hμ : ConditionB μ) (hd : |d| ≤ R) (he : |e| ≤ R)
    (hC : ∀ x : ℝ, |x| ≤ R → deriv (deriv (intercept (simplex μ))) x ≤ C) :
    |velocity μ d - velocity μ e| ≤ C*|e-d| := by
  wlog hde : d ≤ e
  · rw [abs_sub_comm,abs_sub_comm e]
    exact this hμ he hd hC (le_of_not_ge hde)
  rcases hde.eq_or_lt with heq|hlt
  · rw [heq,sub_self,sub_self,abs_zero,mul_zero]
  obtain ⟨x,hx,hx'⟩ := Curvature.secant hμ (DualRatio.local_ratio hμ) hlt
  have hx₁ := hC x (abs_le.mpr ⟨(abs_le.mp hd).1.trans hx.1.le,
    hx.2.le.trans (abs_le.mp he).2⟩)
  rw [abs_of_pos (sub_pos.mpr (strictAnti_velocity hμ hlt)),abs_of_pos (sub_pos.mpr hlt),hx']
  exact mul_le_mul_of_nonneg_right hx₁ (sub_nonneg.mpr hde)

theorem center_terminal (hμ : ConditionB μ) (hβ : 0 < β) (hh : 0 < h)
    (α d m y : ℝ) : ∃ D : ℝ, 0 < D ∧ ∀ᶠ N : ℕ in atTop,
      |center (velocity μ (tilt N α β d m)) ⌊(N:ℝ)*h⌋ (terminal N (velocity μ d) β h y)| ≤
        D*(N:ℝ)^(2/3:ℝ) := by
  let R := |d| + 1
  obtain ⟨_,C,_,_,hC,_,hu,_⟩ :=
    Curvature.intercept_regular hμ (DualRatio.local_ratio hμ) (show 0 ≤ R by unfold R; positivity)
  refine ⟨(|y|+1)*β + C*|α*m/β| *h,by positivity,?_⟩
  filter_upwards [eventually_gt_atTop 0,
    (tilt_tendsto α β d m).abs.eventually (ge_mem_nhds (show |d| < R by
      unfold R; linarith)),
    (terminal_tendsto hβ (velocity μ d) h y).abs.eventually
      (ge_mem_nhds (show |y| < |y|+1 by linarith))] with N hN he hy
  let e := tilt N α β d m
  let T := ⌊(N:ℝ)*h⌋
  let j := terminal N (velocity μ d) β h y
  have hn : 0 < (N:ℝ) := Nat.cast_pos.mpr hN
  have ht : 0 ≤ (T:ℝ) := Int.cast_nonneg (Int.floor_nonneg.mpr (by positivity))
  have hu' : |velocity μ d - velocity μ e| ≤ C*|e-d| :=
    velocity_le hμ (by unfold R; linarith) he (fun t ht => (hu t ht).2.2)
  have hv : |(velocity μ d - velocity μ e)*T| ≤ C*|α*m/β| *h * (N:ℝ)^(2/3:ℝ) := by
    rw [abs_mul,abs_of_nonneg ht]
    refine (mul_le_mul hu' (Int.floor_le _) ht (by positivity)).trans_eq ?_
    rw [show e = d + (α*m/β)/(N:ℝ)^(1/3:ℝ) from tilt_eq ..,add_sub_cancel_left,
      abs_div,abs_of_pos (by positivity : 0 < (N:ℝ)^(1/3:ℝ))]
    have hp : (N:ℝ)^(2/3:ℝ) * (N:ℝ)^(1/3:ℝ) = N := by
      rw [← Real.rpow_add hn,show (2/3:ℝ)+1/3=1 by norm_num,Real.rpow_one]
    rw [← mul_div_assoc,div_mul_eq_mul_div,div_eq_iff (by positivity),mul_assoc _ _ ((N:ℝ)^(1/3:ℝ)),hp]
    ring
  change |((j:ℝ)-velocity μ d*T)/space N β| ≤ |y|+1 at hy
  rw [abs_div,abs_of_pos (space_pos hN hβ),div_le_iff₀ (space_pos hN hβ),space] at hy
  change |(j:ℝ)-velocity μ e*T| ≤ _
  rw [show (j:ℝ)-velocity μ e*T = (j-velocity μ d*T)+(velocity μ d-velocity μ e)*T by ring]
  exact (abs_add_le ..).trans ((add_le_add hy hv).trans_eq (by ring))

end LPP.StationaryOutput
