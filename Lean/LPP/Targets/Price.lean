module

public import LPP.Targets.Frame
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Effect of boundary prices with the connecting matrices set to zero, p. 108 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Targets
open Layer Priced BlockDensity LocalKernel Connection
open scoped Classical

open RewardTubes ConnectionScale RewardTrial Routes
namespace Frame

variable {r : Frame} {zmin : ℝ} {P Q : ℤ → ℝ} {ω : ArrayEnv}

theorem Valid.opens (h : r.Valid zmin) (hw : ω ∈ r.allRewards) (σ : ℝ) (hσ : |σ| = 1)
    (j : ℕ) (hj : j ≤ r.p.N) : r.p.Open σ j := by
  have hm : r.p.rewardOrigin σ j ∈
      ({r.p.rewardOrigin (-1) j,r.p.rewardOrigin 1 j} : Finset ℝ) := by
    rcases (abs_eq (by norm_num : (0:ℝ) ≤ 1)).mp hσ with rfl | rfl <;> simp
  have hlo := ((hw j hj).2.1 _ hm).1
  by_contra hn
  have hh : freeMax (r.p.start j) (r.p.stop j) r.d r.q r.A r.p.v
      (r.p.rewardOrigin σ j) r.p.W r.p.α ω ≤ 0 := by
    refine freeMax_le h.space.width le_rfl ?_
    intro a b π ha hb he
    exact (hn ⟨a,b,π,ha,hb,he⟩).elim
  exact (show 0 < r.F₀ by linarith [h.floor]).not_ge (hlo.trans hh)

def totalFree (r : Frame) (σ : ℝ) (ω : ArrayEnv) :=
  ∑ j ∈ Finset.range (r.p.N+1), freeMax (r.p.start j) (r.p.stop j)
    r.d r.q r.A r.p.v (r.p.rewardOrigin σ j) r.p.W r.p.α ω

theorem totalFree_close (hw : ω ∈ r.allRewards) :
    |r.totalFree (-1) ω - r.totalFree 1 ω| ≤ 1 := by
  unfold totalFree
  rw [← Finset.sum_sub_distrib]
  refine (Finset.abs_sum_le_sum_abs ..).trans ((Finset.sum_le_sum fun j hj =>
    (hw j (Nat.le_of_lt_succ (Finset.mem_range.mp hj))).2.2).trans ?_)
  rw [Finset.sum_const,Finset.card_range,nsmul_eq_mul,Nat.cast_succ,
    mul_one_div,div_self (by positivity)]

theorem Valid.base (h : r.Valid zmin) (hp : r.Bounded P Q) (hw : ω ∈ r.allRewards) :
    |r.p.V0 (-1) P Q r.d r.q ω/r.A - r.p.V0 1 P Q r.d r.q ω/r.A| ≤ 4*r.B+1 := by
  have hx (σ : ℝ) (hσ : |σ| = 1) :
      |r.p.V0 σ P Q r.d r.q ω/r.A - r.totalFree σ ω| ≤ 2*r.B :=
    Plan.V0_close h.time h.space hσ (h.opens hw σ hσ) r.d r.q ω h.long
      (hp σ hσ).1 (hp σ hσ).2
  have hl := hx (-1) (by norm_num)
  have hr := hx 1 (by norm_num)
  have hd := totalFree_close hw
  rw [abs_le] at hl hr hd ⊢
  constructor <;> linarith

end Frame
end LPP.Targets
