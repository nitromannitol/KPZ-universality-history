module

public import LPP.ParabolicBox.Basic
public import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Nested grids with one root and an eightfold refinement, p. 148 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ParabolicBox
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h p b x y z s t u a A C c : ℝ}

/-- Every third dyadic level, giving a factor of two for cube roots. -/
def mesh (j : ℕ) : ℝ := (1/8:ℝ)^j

def node (j i : ℕ) : ℝ := 2*mesh j*i

def index (j : ℕ) (x : ℝ) : ℕ := ⌊(8:ℝ)^j*x/2⌋₊

def approx (j : ℕ) (x : ℝ) : ℝ := node j (index j x)

theorem mesh_pos (j : ℕ) : 0 < mesh j := by unfold mesh; positivity

theorem mesh_le (j : ℕ) : mesh j ≤ 1 :=
  pow_le_one₀ (by norm_num) (by norm_num)

theorem mesh_succ (j : ℕ) : mesh (j+1) = mesh j / 8 := by
  rw [mesh,pow_succ,mesh,mul_one_div]

theorem mesh_decay (j : ℕ) : mesh j ≤ (1/2:ℝ)^j :=
  pow_le_pow_left₀ (by norm_num) (by norm_num) j

theorem mesh_root (j : ℕ) : (mesh j/8)^(1/3:ℝ) ≤ (1/2:ℝ)^j := by
  have hp := mesh_pos j
  have he : ((1/2:ℝ)^j)^3 = mesh j := by
    rw [pow_right_comm,show (1/2:ℝ)^3 = 1/8 by norm_num]; rfl
  refine (Real.rpow_le_rpow (by positivity) (show mesh j/8 ≤ mesh j by linarith)
    (by norm_num : (0:ℝ) ≤ 1/3)).trans_eq ?_
  rw [← he,← Real.rpow_natCast_mul (by positivity)]
  norm_num

theorem mesh_tendsto : Tendsto mesh atTop (𝓝 0) :=
  tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)

theorem index_lt (j : ℕ) (hx : x ∈ Icc (0:ℝ) 1) : index j x < 8^j := by
  rw [index,Nat.floor_lt (by have := hx.1; positivity)]
  push_cast
  have hh := mul_le_of_le_one_right (show 0 ≤ (8:ℝ)^j by positivity) hx.2
  linarith only [hh,show 0 < (8:ℝ)^j by positivity]

theorem approx_zero (hx : x ∈ Icc (0:ℝ) 1) : approx 0 x = 0 := by
  have hi := index_lt 0 hx
  rw [pow_zero,Nat.lt_one_iff] at hi
  simp [approx,hi,node]

theorem parent (j : ℕ) (x : ℝ) : index j x = index (j+1) x / 8 := by
  unfold index
  rw [← Nat.floor_div_ofNat,pow_succ]
  congr 1
  ring

theorem approx_tendsto (hx : x ∈ Icc (0:ℝ) 1) :
    Tendsto (fun j => approx j x) atTop (𝓝 x) := by
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have hlim : Tendsto (fun j => 2*mesh j) atTop (𝓝 0) := by
    simpa only [mul_zero] using mesh_tendsto.const_mul 2
  refine squeeze_zero (fun _ => norm_nonneg _) ?_ hlim
  intro j
  have hp := mesh_pos j
  have h := Nat.floor_le (show 0 ≤ (8:ℝ)^j*x/2 by have := hx.1; positivity)
  have h' := Nat.lt_floor_add_one ((8:ℝ)^j*x/2)
  have he : 2*mesh j*((8:ℝ)^j*x/2) = x := by
    rw [mesh,div_pow,one_pow]
    field_simp
  rw [Real.norm_eq_abs,abs_le,approx,node,index]
  constructor <;> linarith only [hp,he,mul_le_mul_of_nonneg_left h hp.le,
    mul_lt_mul_of_pos_left h' hp]

theorem node_distance (j i : ℕ) :
    |node (j+1) i - node j (i/8)| ≤ 2*mesh j := by
  have h₁ : (8:ℝ)*(i/8:ℕ) ≤ i := by exact_mod_cast Nat.mul_div_le i 8
  have h₂ : (i:ℝ) ≤ 8*((i/8:ℕ)+1:ℝ) := by
    exact_mod_cast (show i ≤ 8*(i/8+1) by omega)
  have hp := mesh_pos j
  rw [node,node,mesh_succ,abs_le]
  constructor <;> linarith only [hp,mul_le_mul_of_nonneg_left h₁ hp.le,
    mul_le_mul_of_nonneg_left h₂ hp.le]

end LPP.ParabolicBox
