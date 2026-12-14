module

public import LPP.DV.Geometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # From lattice coupling to local uniform convergence of the actual interpolants, p. 155 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.DV
open Landscape FieldLimit Layer TightGrid

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}


open TightWindow

variable {ω : ℕ → Site → ℝ}

/-- Uniformly on a compact window, every possible corner has the same
limit as the interpolated value at the observation point. -/
theorem Converges.corners (hv : Converges ω M) {K : Set Domain} (hK : IsCompact K)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, ∀ p ∈ K, ∀ a z : Site, Near n (1/2) 1 p.val.1 a →
      Near n (1/2) 1 p.val.2 z → |TightGrid.value n 2 0 2 (ω n) a z - M p| ≤ ε := by
  rw [eventually_atTop]
  by_contra! hn
  choose k hk p hp a z ha hz he using hn
  obtain ⟨q,_,j,hj,hq⟩ := hK.tendsto_subseq hp
  have ht : Tendsto (k ∘ j) atTop atTop :=
    (tendsto_atTop_mono hk tendsto_id).comp hj.tendsto_atTop
  have h₁ : Approaches (k ∘ j) (1/2) 1 (a ∘ j) q.val.1 :=
    approaches_near ht ((continuous_subtype_val.fst.tendsto q).comp hq)
      (.of_forall fun i => ha (j i))
  have h₂ : Approaches (k ∘ j) (1/2) 1 (z ∘ j) q.val.2 :=
    approaches_near ht ((continuous_subtype_val.snd.tendsto q).comp hq)
      (.of_forall fun i => hz (j i))
  have h₃ : q.val.1.1 < q.val.2.1 := q.property
  have hl := hv.ordered ht h₃ h₁ h₂ (feasible ht h₃ h₁ h₂)
  have heq : atTimes h₃ (q.val.1.2,q.val.2.2) = q := rfl
  rw [heq] at hl
  have hh := (hl.sub ((M.continuous.tendsto q).comp hq)).abs
  rw [sub_self,abs_zero] at hh
  obtain ⟨i,hi⟩ := (hh.eventually (gt_mem_nhds hε)).exists
  exact (he (j i)).not_ge hi.le

theorem Converges.interpolants (hv : Converges ω M) :
    Tendsto (fun n => interpolant n (1/2) 2 1 0 2 (ω n)) atTop (𝓝 M) := by
  rw [ContinuousMap.tendsto_iff_forall_isCompact_tendstoUniformlyOn]
  intro K hK
  refine Metric.tendstoUniformlyOn_iff.mpr ?_
  intro ε hε
  filter_upwards [hv.corners hK (half_pos hε)] with n hn
  intro p hp
  rw [dist_comm,Real.dist_eq]
  exact lt_of_le_of_lt (TightWindow.corners (hn p hp)) (half_lt_self hε)

end LPP.DV
