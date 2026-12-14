module

public import LPP.ParabolicBox.Mesh
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The tests between consecutive grids -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ParabolicBox
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h p b x y z s t u a A C c : ℝ}

def left (s : ℝ) (j : ℕ) := s+mesh j/7

def right (s : ℝ) (j : ℕ) := s+1-mesh j/7

theorem left_sub (s : ℝ) (j : ℕ) : left s j - left s (j+1) = mesh j / 8 := by
  rw [left,left,mesh_succ]; ring

theorem right_sub (s : ℝ) (j : ℕ) : right s (j+1) - right s j = mesh j / 8 := by
  rw [right,right,mesh_succ]; ring

theorem left_lt (s : ℝ) (j : ℕ) : left s (j+1) < left s j :=
  sub_pos.mp ((left_sub s j).symm ▸ (div_pos (mesh_pos j) (by norm_num : (0:ℝ) < 8)))

theorem right_lt (s : ℝ) (j : ℕ) : right s j < right s (j+1) :=
  sub_pos.mp ((right_sub s j).symm ▸ (div_pos (mesh_pos j) (by norm_num : (0:ℝ) < 8)))

theorem middle_lt (s : ℝ) (j : ℕ) : left s j < right s j := by
  unfold left right
  linarith only [mesh_le j]

theorem left_tendsto (s : ℝ) : Tendsto (left s) atTop (𝓝 s) := by
  simpa only [zero_div,add_zero] using! (mesh_tendsto.div_const 7).const_add s

theorem right_tendsto (s : ℝ) : Tendsto (right s) atTop (𝓝 (s+1)) := by
  simpa only [zero_div,sub_zero] using! (mesh_tendsto.div_const 7).const_sub (s+1)

def test (M : Landscape.Field) (hst : s < t) (x y a : ℝ) : Prop :=
  |M (atTimes hst (x,y)) + (y-x)^2/(t-s)| ≤ a*(t-s)^(1/3:ℝ)

def edges (M : Landscape.Field) (s a A : ℝ) (j i : ℕ) : Prop :=
  test M (left_lt s j) (node (j+1) i) (node j (i/8)) (a+A*j) ∧
  test M (right_lt s j) (node j (i/8)) (node (j+1) i) (a+A*j)

def checks (M : Landscape.Field) (s a A : ℝ) : Prop :=
  test M (middle_lt s 0) 0 0 a ∧ ∀ j i : ℕ, i < 8^(j+1) → edges M s a A j i

def cost (a A : ℝ) (j : ℕ) := (32+a+A*j)*(1/2:ℝ)^j

theorem test.lower {j : ℕ} (ha : 0 ≤ a) (hA : 0 ≤ A) (h : s < t)
    (ht : t-s = mesh j/8) (hd : |y-x| ≤ 2*mesh j)
    (he : test M h x y (a+A*j)) :
    -cost a A j ≤ M (atTimes h (x,y)) := by
  have hm := mesh_pos j
  have hq : (y-x)^2/(t-s) ≤ 32*mesh j := by
    rw [ht,div_le_iff₀ (by positivity)]
    have hn := pow_le_pow_left₀ (abs_nonneg _) hd 2
    rw [sq_abs] at hn
    linarith only [hn]
  have hr := mul_le_mul_of_nonneg_left (ht.symm ▸ mesh_root j :
    (t-s)^(1/3:ℝ) ≤ (1/2:ℝ)^j) (by positivity : 0 ≤ a+A*j)
  unfold cost
  linarith only [hq,hr,mesh_decay j,(abs_le.mp he).1]

theorem checks.links (h : checks M s a A) (ha : 0 ≤ a) (hA : 0 ≤ A)
    (j : ℕ) (hx : x ∈ Icc (0:ℝ) 1) :
    -cost a A j ≤ M (atTimes (left_lt s j) (approx (j+1) x,approx j x)) ∧
    -cost a A j ≤ M (atTimes (right_lt s j) (approx j x,approx (j+1) x)) := by
  have hh := h.2 j _ (index_lt (j+1) hx)
  rw [approx,approx,parent j x]
  exact ⟨test.lower ha hA _ (left_sub s j)
    ((abs_sub_comm ..).trans_le (node_distance j _)) hh.1,
    test.lower ha hA _ (right_sub s j) (node_distance j _) hh.2⟩

end LPP.ParabolicBox
