module

public import LPP.StrictCut.Ordinary
public import LPP.SeparationPosition.Coarse
public import LPP.ReportGrid.Box
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Feasibility of the cross comparisons throughout all short boxes -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.StrictCut
open Profile Stationary SeparationLaw

open Layer SeparationPosition ReportGrid

variable {μ : Measure ℝ} {n H s k : ℕ} {σ : State} {o : Source}
    {v γ L ε : ℝ} {g : Grid} {c : Cell}

/-- The whole-segment estimate only enters through these two displacements. -/
theorem full_displacement (hco : Coarse v γ L n H σ) {a : Site} {i : ℤ} {d : ℕ}
    (ht : layer a = -(d:ℤ)) (hr : SegmentRange n H a (site i 0))
    (ha : Aligned σ a (site i 0) (L*(1+Real.log n))) :
    |(i:ℝ)-a.1-v*d| ≤ (d:ℝ)*(n:ℝ)^(-γ) := by
  obtain ⟨π,hπ,_⟩ := ha.exists_path
  obtain ⟨he,hc⟩ := covers_first π (l := d) (by rw [ht,layer_site]; omega)
  have hb := hco hr ha π hπ 1 (layer a) a.1 (by simp) he d hc
  rw [X,ht,one_mul,neg_add_cancel,station_last π (by rw [layer_site]),
    layer_site,zero_sub,neg_neg,Int.cast_natCast,Int.cast_one,one_mul] at hb
  exact hb

/-- Age of the top face, in the time convention of the terminal. -/
def cut (g : Grid) (c : Cell) := (-g.top c).toNat

theorem cut_bounds (hg : g.Valid) (ho : point o ∈ g.cell c) (ht : g.top c ≤ 0) :
    cut g c < o.1 ∧ (o.1:ℤ) - cut g c ≤ 3*g.T := by
  have he := (hg.cell_bounds ho).1
  have hb := hg.cell_before_top ho
  rw [Grid.s,layer_point,abs_le,Grid.h] at he
  rw [layer_point] at hb
  unfold cut
  rw [Int.toNat_of_nonneg (neg_nonneg.mpr ht)]
  unfold Grid.top at *
  omega

theorem feasible_of_bounds {l r : ℤ} (hk : n ≤ k) (hn : 2 ≤ n)
    (ho : k ≤ o.1+1) (hε : 0 < ε) (hv : v ∈ Icc (2*ε) (1-2*ε))
    (hγ : (n:ℝ)^(-γ) ≤ ε)
    (ht : ((o.1:ℝ) - s) + 1 ≤ ε*(n:ℝ)/2)
    (hpick : o.2 ≤ l ∧ r ≤ o.2 + 1 + o.1 - s)
    (hl : l ∈ Icc (0-(s:ℤ)) 0) (hr : r ∈ Icc ((k:ℤ)-s) (k:ℤ))
    (hF : |(0:ℝ)-o.2-v*o.1| ≤ (o.1:ℝ)*(n:ℝ)^(-γ))
    {j : ℤ} (hj : j ≤ o.2 + 1)
    (hG : |(k:ℝ)-j-v*o.1| ≤ (o.1:ℝ)*(n:ℝ)^(-γ)) :
    Feasible s k l r := by
  have h₀ : (n:ℝ) ≤ 2*o.1 := by exact_mod_cast (by omega : n ≤ 2*o.1)
  have h₁ := mul_le_mul_of_nonneg_left h₀ hε.le
  have h₂ := mul_le_mul_of_nonneg_left hγ (Nat.cast_nonneg (α := ℝ) o.1)
  have h₃ := mul_le_mul_of_nonneg_right hv.1 (Nat.cast_nonneg (α := ℝ) o.1)
  have h₄ := mul_le_mul_of_nonneg_right hv.2 (Nat.cast_nonneg (α := ℝ) o.1)
  have hp : (o.2:ℝ) ≤ l := by exact_mod_cast hpick.1
  have hq : (r:ℝ) ≤ (o.2:ℝ) + 1 + (o.1:ℝ) - s := by exact_mod_cast hpick.2
  have hj' : (j:ℝ) ≤ (o.2:ℝ)+1 := by exact_mod_cast hj
  have hh : (k:ℝ)-s ≤ l := by
    linarith only [ht,h₁,h₂,h₄,(abs_le.mp hG).2,hp,hj']
  have he : (r:ℝ) ≤ 0 := by linarith only [ht,h₁,h₂,h₃,(abs_le.mp hF).1,hq]
  refine ⟨⟨?_,hl.2.trans (Int.natCast_nonneg _)⟩,⟨?_,?_⟩⟩
  · exact_mod_cast hh
  · have := hr.1; omega
  exact_mod_cast he

end LPP.StrictCut
