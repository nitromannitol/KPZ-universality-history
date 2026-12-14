module

public import LPP.DV.Geometry
public import LPP.Burke.Variational
public import LPP.Burke.Increments
public import LPP.TightGrid.Closed
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Fixed stations and the value from the origin in the exponential coupling -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ExpTight
open Landscape Layer TightGrid FieldLimit Burke

variable {ν : ProbabilityMeasure Landscape.Field} {h m y ε : ℝ} {n : ℕ} {j : ℕ → ℤ}

def level (n : ℕ) (h : ℝ) : ℕ := ⌊(n:ℝ)*h/2⌋₊

def coord (n : ℕ) (h : ℝ) (i : ℤ) : ℝ := ((i:ℝ)-level n h) / space n 1

def target (n : ℕ) (h : ℝ) (i : ℤ) : Site := site i (2*(level n h:ℤ))

def score (n : ℕ) (h : ℝ) (i : ℤ) (ω : Site → ℝ) : ℝ :=
  value n 2 0 2 ω (site 0 0) (target n h i)

@[fun_prop] theorem continuous_score (n : ℕ) (h : ℝ) (i : ℤ) :
    Continuous (score n h i) := continuous_value ..

@[simp] theorem target_layer (n : ℕ) (h : ℝ) (i : ℤ) :
    layer (target n h i) = 2*(level n h:ℤ) := layer_site ..

@[simp] theorem pos_target (n : ℕ) (h : ℝ) (i : ℤ) :
    pos n (1/2) 1 (target n h i) = coord n h i := by
  unfold pos x coord
  simp only [target_layer,Int.cast_mul,Int.cast_ofNat,Int.cast_natCast]
  change ((i:ℝ) - 1/2 * (2*(level n h:ℝ)) - 0) / _ = _
  ring

theorem level_time (hh : 0 < h) :
    Tendsto (fun n : ℕ => 2*(level n h:ℝ)/n) atTop (𝓝 h) := by
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (.of_forall fun _ => norm_nonneg _) ?_
    ((tendsto_const_nhds (x := (2:ℝ))).div_atTop tendsto_natCast_atTop_atTop)
  filter_upwards [eventually_gt_atTop 0] with n hn
  have hn' : 0 < (n:ℝ) := by exact_mod_cast hn
  rw [Real.norm_eq_abs,div_sub' hn'.ne',abs_div,abs_of_pos hn']
  apply div_le_div_of_nonneg_right _ hn'.le
  unfold level
  rw [abs_le]
  constructor <;> linarith only [Nat.floor_le (show 0 ≤ (n:ℝ)*h/2 by positivity),
    Nat.lt_floor_add_one ((n:ℝ)*h/2)]

theorem approaches_target (hh : 0 < h)
    (hj : Tendsto (fun n => coord n h (j n)) atTop (𝓝 y)) :
    Approaches id (1/2) 1 (fun n => target n h (j n)) (h,y) := by
  constructor
  · simpa only [id_eq,target_layer,Int.cast_mul,Int.cast_ofNat,Int.cast_natCast] using level_time hh
  · simpa only [id_eq,pos_target] using hj

theorem approaches_origin :
    Approaches id (1/2) 1 (fun _ => site 0 0) (0,0) := by
  constructor <;> simp [pos,x,show (site 0 0).1 = 0 from rfl]

theorem feasible (hh : 0 < h)
    (hj : Tendsto (fun n => coord n h (j n)) atTop (𝓝 y)) :
    ∀ᶠ n in atTop, site 0 0 ≤ target n h (j n) ∧
      layer (site 0 0) < layer (target n h (j n)) :=
  DV.feasible tendsto_id hh approaches_origin (approaches_target hh hj)

theorem tendsto_score (hh : 0 < h)
    (hj : Tendsto (fun n => coord n h (j n)) atTop (𝓝 y))
    {p : DV.Sample} (hp : DV.Converges p.1 p.2) :
    Tendsto (fun n => score n h (j n) (p.1 n)) atTop (𝓝 (p.2 (atTimes hh (0,y)))) :=
  hp.ordered tendsto_id hh approaches_origin (approaches_target hh hj) (feasible hh hj)

theorem score_le_V (hn : 0 < n) {i : ℤ} (ha : site 0 0 ≤ target n h i)
    (ht : layer (site 0 0) < layer (target n h i)) (p : ℝ) (z : Space) :
    score n h i z.2 ≤ V n h p z.1 z.2 (coord n h i) := by
  simp only [target_layer,layer_site] at ht
  have hm : 0 < level n h := by omega
  have hmem : (0:ℤ) ∈ Icc (i - 2*level n h) i := by
    have hc := site_le_site_iff.mp ha
    unfold Communicate at hc
    constructor <;> omega
  have hu := (variational (h := h) (m := level n h) hn rfl hm p z.1 z.2 i).2
    (mem_image_of_mem _ hmem)
  rw [H_grid hn,input,walk_zero,zero_div,zero_add] at hu
  exact hu

end LPP.ExpTight
