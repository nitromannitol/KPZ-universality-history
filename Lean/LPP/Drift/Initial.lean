module

public import LPP.ProfileCompare.Proposition
public import LPP.StationaryOutput.Basic
public import LPP.Evolution.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Profile scaling and deterministic drift on the interpolation grid, p. 151 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.Drift
open Landscape Profile Stationary TightGrid StationaryOutput Contact Shape
open ProfileIdentify (Curve Law)
open ReportRatio (D)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b m h y : ℝ}
    {N : ℕ} {k : ℕ → ℕ} {W : Law}

def root (N : ℕ) := (N:ℝ)^(1/3:ℝ)

theorem root_pos (hN : 0 < N) : 0 < root N := by unfold root; positivity

theorem root_cube (N : ℕ) : root N ^ 3 = (N:ℝ) := by
  rw [root,← Real.rpow_mul_natCast (by positivity : 0 ≤ (N:ℝ))]
  norm_num

theorem root_space (N : ℕ) (β : ℝ) : space N β = β * root N ^ 2 := by
  rw [space,root,← Real.rpow_mul_natCast (by positivity : 0 ≤ (N:ℝ))]
  norm_num

theorem tilt_eq (hN : 0 < N) (hβ : 0 < β) (α d m : ℝ) :
    tilt N α β d m = d + (α*m/β) / root N := by
  have hr := root_pos hN
  rw [tilt,root_space,show scale N α = α * root N from rfl]
  congr 1
  field_simp

theorem root_tendsto (hk : Tendsto k atTop atTop) :
    Tendsto (fun n => root (k n)) atTop atTop :=
  (tendsto_rpow_atTop (by norm_num : (0:ℝ) < 1/3)).comp (tendsto_natCast_atTop_atTop.comp hk)

theorem space_tendsto (hk : Tendsto k atTop atTop) (hβ : 0 < β) :
    Tendsto (fun n => space (k n) β) atTop atTop :=
  ((tendsto_rpow_atTop (by norm_num : (0:ℝ) < 2/3)).comp
    (tendsto_natCast_atTop_atTop.comp hk)).const_mul_atTop hβ

theorem tilt_tendsto (hk : Tendsto k atTop atTop) (hβ : 0 < β) (α d m : ℝ) :
    Tendsto (fun n => tilt (k n) α β d m) atTop (𝓝 d) := by
  have ht := ((tendsto_const_nhds (x:=α*m/β)).div_atTop (root_tendsto hk)).const_add d
  rw [add_zero] at ht
  refine ht.congr' ?_
  filter_upwards [hk.eventually (eventually_gt_atTop 0)] with n hn
  exact (tilt_eq hn hβ α d m).symm

def drift (α β m : ℝ) (w : Curve) : Curve :=
  ⟨fun x => Real.sqrt β / α * w x + m*x,by fun_prop⟩

theorem continuous_drift (α β m : ℝ) : Continuous (drift α β m) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun p : Curve × ℝ => Real.sqrt β / α * p.1 p.2 + m*p.2)
  fun_prop

def initial (N : ℕ) (α β d m : ℝ) (s : State) : Curve :=
  drift α β m (ProfileTight.profile (space N β) (tilt N α β d m) s)

theorem measurable_initial (N : ℕ) (α β d m : ℝ) : Measurable (initial N α β d m) :=
  (continuous_drift ..).measurable.comp (ProfileTight.measurable_profile ..)

theorem initial_congr (N : ℕ) (α β d m : ℝ) (s t : State) (he : H 0 s = H 0 t) :
    initial N α β d m s = initial N α β d m t := by
  simp only [initial,ProfileTight.profile,Z,pinned,he]

theorem initial_grid (hN : 0 < N) (hα : 0 < α) (hβ : 0 < β) (d m : ℝ)
    (s : State) (i : ℤ) :
    initial N α β d m s (i/space N β) = Z d i s / scale N α := by
  change Real.sqrt β / α * ProfileTight.profile _ _ _ _ + m * _ = _
  rw [ProfileTight.profile_grid (space_pos hN hβ)]
  have hr := root_pos hN
  have hs := Real.sqrt_pos.mpr hβ
  rw [Z,Z,tilt,root_space,show scale N α = α * root N from rfl,Real.sqrt_mul hβ.le,
    Real.sqrt_sq hr.le]
  field_simp
  ring

end LPP.Drift
