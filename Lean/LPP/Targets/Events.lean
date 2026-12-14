module

public import LPP.Targets.Frame
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Measurability of the simultaneous tests, pp. 106–109 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Targets
open Layer Priced BlockDensity LocalKernel Connection
open scoped Classical

open RewardTubes ConnectionScale RewardTrial Routes
namespace Frame

variable (r : Frame)

theorem reads_link (j : ℕ) : Reads (r.stations j) (r.link j) :=
  (reads_control ..).inter (((reads_agree ..).inter (reads_flat ..)).inter
    ((reads_agree ..).inter (reads_flat ..)))

theorem measurable_rewards : MeasurableSet r.allRewards := by
  simp only [allRewards,ofPred_forall]
  exact MeasurableSet.iInter fun i => MeasurableSet.iInter fun _ =>
    (Reward.reads_success ..).1

theorem measurable_S : MeasurableSet r.S := by
  simp only [S,ofPred_and,ofPred_forall]
  exact r.measurable_rewards.inter (MeasurableSet.iInter fun j => MeasurableSet.iInter
    fun _ => (r.reads_link j).1)

variable (P Q : ℤ → ℝ) (y₀ : ℝ)

theorem measurable_difference : Measurable (r.difference P Q) :=
  ((r.p.measurable_V (-1) P Q r.d r.q).sub (r.p.measurable_V 1 P Q r.d r.q)).div_const _

theorem measurable_target : Measurable (r.target P Q y₀) :=
  (measurable_const.sub ((r.p.measurable_V0 (-1) P Q r.d r.q).sub
    (r.p.measurable_V0 1 P Q r.d r.q))).div_const _

theorem measurable_early (n : ℕ) : MeasurableSet (r.early P Q y₀ n) := by
  simp only [early,ofPred_and,ofPred_forall]
  refine r.measurable_rewards.inter (MeasurableSet.iInter fun j => MeasurableSet.iInter
    fun _ => (r.reads_link j).1.inter ((Side.measurableSet_flat ..).inter ?_))
  simp only [Side.Flat,ofPred_forall]
  repeat' (apply MeasurableSet.iInter; intro)
  exact measurableSet_le (continuous_abs.measurable.comp
    ((measurable_K _ _ _).sub (r.measurable_target P Q y₀))) measurable_const

theorem splice_measurable (D : Set Site) (ω : ArrayEnv) :
    Measurable (fun η : ArrayEnv => splice D (ω,η)) := by
  refine Measurable.of_eval fun z => ?_
  by_cases hz : z ∈ D
  · simp only [splice,hz,ite_true]
    exact measurable_pi_apply _
  simp only [splice,hz,ite_false]
  exact measurable_const

end Frame
end LPP.Targets
