module

public import LPP.LimitCut.Attainment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # The composition identity simultaneously throughout one bounded window -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.LimitCut
open Landscape Layer Shape Contact TightGrid

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure Landscape.Field}
  {v α β d b R θ ψ c B s t u x y z : ℝ}
  {ω : Site → ℝ} {N : ℕ} {a i w : Site}

/-- The upper comparison tests a single z. Exhausting the windows will
permit every z, with no bound on where the maximum was attained. -/
def OnWindow (R : ℝ) (M : Landscape.Field) : Prop :=
  ∀ ⦃s u t : ℝ⦄ (hsu : s < u) (hut : u < t) (x z y : ℝ),
    |s| < R → |u| < R → |t| < R → |x| < R → |z| < R → |y| < R →
    1/R < u-s → 1/R < t-u →
    (M (atTimes hsu (x,z)) + M (atTimes hut (z,y)) ≤ M (atTimes (hsu.trans hut) (x,y))) ∧
    ∃ w : ℝ, M (atTimes hsu (x,w)) + M (atTimes hut (w,y)) =
      M (atTimes (hsu.trans hut) (x,y))

theorem on_window {k : ℕ → ℕ} {M : Landscape.Field} {f : ℕ → Site → ℝ}
    (hR : 2 ≤ R) (hψ : 0 < ψ) (hc : 0 < c) (hB : 1 ≤ B) (hα : 0 < α) (hβ : 0 < β)
    (hk : Tendsto k atTop atTop)
    (hg : ∀ n, Fixed (k n) v α β d b R θ B (f n) ∧ Short (k n) v α β d b R ψ c B (f n))
    (hf : Tendsto (fun n => interpolant (k n) v α β d b (f n)) atTop (𝓝 M)) :
    OnWindow R M := by
  intro s u t hsu hut x z y hs hu ht hx hz hy h₁ h₂
  have h₃ : 1/R < t-s := by linarith only [h₁,hut]
  have hs' := tendsto_time hk v β s x
  have hu' := tendsto_time hk v β u z
  have ht' := tendsto_time hk v β t y
  have hx' := tendsto_pos hk hβ v s x
  have hz' := tendsto_pos hk hβ v u z
  have hy' := tendsto_pos hk hβ v t y
  have hA := inside_eventually hk hβ v hs hx
  have hW := inside_eventually hk hβ v ht hy
  have hl := eventually_layer_lt hk hsu hs' hu'
  have hr := eventually_layer_lt hk hut hu' ht'
  constructor
  · refine le_of_tendsto_of_tendsto
      ((tendsto_value hk hβ hf hsu hs' hu' hx' hz').add
        (tendsto_value hk hβ hf hut hu' ht' hz' hy'))
      (tendsto_value hk hβ hf (hsu.trans hut) hs' ht' hx' hy') ?_
    filter_upwards [hk.eventually (eventually_gt_atTop 0),hA,hW,
      inside_eventually hk hβ v hu hz,gap_eventually hk v β h₁ x z,
      gap_eventually hk v β h₂ z y,hl,hr] with n hn ha hw hi hh hh' hli hir
    exact value_super hn hα d b (f n) ((hg n).1.le ha hi hh) ((hg n).1.le hi hw hh') hli hir
  apply attainment hk hβ hf hsu hut (L := bound R B ψ c)
  filter_upwards [hk.eventually (eventually_gt_atTop 0),hA,hW,gap_eventually hk v β h₃ x y,
    hl,hr] with n hn ha hw hh hli hir
  rw [layer_snap (k n) v β u z] at hli hir
  exact bounded_cut hn hR hψ hc hB (hg n).1 (hg n).2 ha hw hh hli hir

end LPP.LimitCut
