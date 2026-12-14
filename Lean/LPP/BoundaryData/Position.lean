module

public import LPP.Deviation.Three
public import LPP.ReportGrid.Boundary
public import LPP.StrictCut.Ordinary
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! # Locating the old paths on the auxiliary cuts, p. 119 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid Deviation

variable {g : Grid} {c : Cell} {σ : State} {o : Source} {r : ℕ}
    {R : ℝ} {a b p u : Site}

def radius (g : Grid) (R : ℝ) := (g.Λ:ℝ)/2 + 4 + R

def lower (g : Grid) (c : Cell) := g.tc c - 4*g.T
def upper (g : Grid) (c : Cell) := g.tc c + 4*g.T

/-- The parent and both children are within two units in station and
one unit in time of a site of the cell. -/
def Nearby (g : Grid) (c : Cell) (u : Site) : Prop :=
  |g.s c u| ≤ g.T + 1 ∧ |g.X c u| ≤ (g.Λ:ℝ)/2 + 4

theorem nearby_of_cell (hg : g.Valid) (hv : |g.v| ≤ 1)
    (ha : a ∈ g.cell c) (ht : |layer u - layer a| ≤ 1) (hx : |u.1-a.1| ≤ 1) :
    Nearby g c u := by
  have hw : (1:ℝ) ≤ g.W := by exact_mod_cast hg.width
  have h₁ := abs_le.mp (hg.s_le_T ha)
  have h₂ := abs_le.mp ht
  have hc : |g.X c a| ≤ (g.Λ:ℝ)/2+2 := by
    refine (hg.cell_bounds ha).2.trans (add_le_add le_rfl ?_)
    rw [div_le_iff₀ hg.W_pos]
    linarith only [hw,hg.drift]
  have ht' : |(layer u:ℝ) - layer a| ≤ 1 := by exact_mod_cast ht
  have hx' : |(u.1:ℝ) - a.1| ≤ 1 := by exact_mod_cast hx
  have h₃ : |g.X c u - g.X c a| ≤ 2 := by
    have he : g.X c u - g.X c a =
        ((u.1:ℝ) - a.1 - g.v*((layer u:ℝ)-layer a))/g.W := by
      unfold Grid.X Grid.s
      push_cast
      ring
    rw [he,abs_div,abs_of_pos hg.W_pos,div_le_iff₀ hg.W_pos]
    have hm : |g.v*((layer u:ℝ)-layer a)| ≤ 1 := by
      rw [abs_mul]
      exact (mul_le_mul hv ht' (abs_nonneg _) zero_le_one).trans_eq (one_mul _)
    exact (abs_sub ..).trans (by linarith only [hx',hm,hw])
  constructor
  · unfold Grid.s at *
    rw [abs_le]
    omega
  linarith only [hc,h₃,abs_sub_abs_le_abs_sub (g.X c u) (g.X c a)]

theorem nearby_three (hg : g.Valid) (hv : |g.v| ≤ 1) (hc : point o ∈ g.cell c)
    (σ : State) : Nearby g c (point o) ∧ Nearby g c (child o) ∧ Nearby g c (parent o σ) := by
  refine ⟨nearby_of_cell hg hv hc (by simp) (by simp),
    nearby_of_cell hg hv hc (by simp) ?_,nearby_of_cell hg hv hc ?_ ?_⟩
  · change |o.2+1-o.2| ≤ 1
    rw [abs_le]
    omega
  · rw [layer_parent,layer_point,abs_le]
    omega
  change |parentStation o σ - o.2| ≤ 1
  have := parent_cases o σ
  rw [abs_le]
  omega

theorem visited_position (hg : g.Valid) (hT : g.T = (2:ℤ)^r) (hu : Nearby g c u)
    {e : ℤ} (he : |e| = 1)
    (h : Position g.v (R*(g.W:ℝ)) r σ a b e (layer u) u.1)
    {π : Path a b} (hπ : π.IsGeodesic (halfTurn 0 (weights σ))) (hp : π.Visits p)
    {j : ℕ} (hj : (j:ℤ) ≤ 8*g.T) (ht : layer p = layer u + e*(j:ℤ)) :
    |g.X c p| ≤ radius g R := by
  have hj' : j ≤ 8*2^r := by rw [hT] at hj; exact_mod_cast hj
  have hh := h π hπ j hj'
  rw [SeparationPosition.X,← ht,station_eq_of_visits hp] at hh
  have h₁ : |(e:ℝ)| = 1 := by exact_mod_cast he
  have h₂ := congrArg (fun x : ℝ => x^2) h₁
  rw [sq_abs,one_pow] at h₂
  have heq : (e:ℝ)*((p.1:ℝ)-u.1)-g.v*j = e*((g.X c p - g.X c u)*g.W) := by
    rw [Grid.X,Grid.X,sub_mul,div_mul_cancel₀ _ hg.W_pos.ne',div_mul_cancel₀ _ hg.W_pos.ne']
    unfold Grid.s
    rw [ht]
    push_cast
    linear_combination g.v * (j:ℝ) * h₂
  rw [heq,abs_mul,h₁,one_mul,abs_mul,abs_of_pos hg.W_pos] at hh
  have h₃ := le_of_mul_le_mul_right hh hg.W_pos
  unfold radius
  linarith only [hu.2,h₃,abs_sub_abs_le_abs_sub (g.X c p) (g.X c u)]

end LPP.BoundaryData
