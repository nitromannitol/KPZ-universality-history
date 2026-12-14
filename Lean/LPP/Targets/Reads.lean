module

public import LPP.Targets.Setup
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The simultaneous segment bounds depend only on this connection -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Targets
open Layer Priced BlockDensity LocalKernel Connection
open scoped Classical

open RewardTubes ConnectionScale

theorem reads_agree (L : Side) (s t : ℤ) (d q : ℝ) :
    Reads (layers s t) {ω | L.Agree s t d q ω} := by
  have he : ScoreEvent s t {ω | L.Agree s t d q ω} := by
    refine ⟨L.measurableSet_agree ..,?_⟩
    intro ω η h
    simp only [Side.Agree,mem_ofPred]
    refine forall_congr' fun i => forall_congr' fun _ =>
      forall_congr' fun j => forall_congr' fun _ => exists_congr fun π => ?_
    have he' := h _ _ (layer_site i s).ge (layer_site j t).le
    rw [K_congr π.le (fun τ => he' τ _ _),he' π d q]
  exact ⟨he.1,he.congr⟩

theorem reads_flat (L : Side) (s t : ℤ) (d q F ξ y : ℝ) :
    Reads (layers s t) {ω | L.Flat s t d q F ξ y ω} := by
  have he : ScoreEvent s t {ω | L.Flat s t d q F ξ y ω} := by
    refine ⟨L.measurableSet_flat ..,?_⟩
    intro ω η h
    simp only [Side.Flat,mem_ofPred]
    refine forall_congr' fun i => forall_congr' fun _ =>
      forall_congr' fun j => forall_congr' fun _ => forall_congr' fun h' => ?_
    rw [K_congr h' (fun τ => h _ _ (layer_site i s).ge (layer_site j t).le τ _ _)]
  exact ⟨he.1,he.congr⟩

theorem reads_control (s t : ℤ) (v c₀ W d q A F u N C c B L g : ℝ) :
    Reads (layers s t) {ω | Control ω s t v c₀ W d q A F u N C c B L g} := by
  have hc (ω : ArrayEnv) : Control ω s t v c₀ W d q A F u N C c B L g ↔
      (∀ (a b : Site) (π : Path a b), s ≤ layer a → layer b ≤ t →
        π.centeredArrival ω d q/A ≤ C*(F/A)*(2+Real.log N)^2 -
          c*(F*W/(A*u))*diam v W π + N^(-3:ℝ)*|x v c₀ W a|) ∧
      (∀ (a b : Site) (π : Path a b), s ≤ layer a → layer b ≤ t →
        π.centeredArrival ω d q/A ≤ 1 - diam v W π + N^(-3:ℝ)*|x v c₀ W a|) ∧
      (∀ (a b : Site) (π : Path a b), s ≤ layer a → layer b ≤ t →
        |x v c₀ W a| ≤ L+g/2 → g/2 ≤ diam v W π →
        π.centeredArrival ω d q/A < -200*B ∧ π.centeredArrival ω d q < -3*F) :=
    ⟨fun h => ⟨fun _ _ => h.fine,fun _ _ => h.coarse,fun _ _ => h.low⟩,
     fun h => ⟨h.1 _ _,h.2.1 _ _,h.2.2 _ _⟩⟩
  have he : ScoreEvent s t {ω | Control ω s t v c₀ W d q A F u N C c B L g} := by
    constructor
    · simp only [hc,ofPred_forall,ofPred_and]
      repeat' first | apply MeasurableSet.inter | (apply MeasurableSet.iInter; intro)
      all_goals first
        | exact measurableSet_le (((Path.measurable_arrival _).sub measurable_const).sub
            measurable_const |>.div_const _) measurable_const
        | exact measurableSet_lt (((Path.measurable_arrival _).sub measurable_const).sub
            measurable_const |>.div_const _) measurable_const
        | exact measurableSet_lt (((Path.measurable_arrival _).sub measurable_const).sub
            measurable_const) measurable_const
    intro ω η h
    simp only [mem_ofPred,hc]
    refine and_congr ?_ (and_congr ?_ ?_)
    all_goals
      refine forall_congr' fun a => forall_congr' fun b => forall_congr' fun π =>
        forall_congr' fun ha => forall_congr' fun hb => ?_
      rw [h _ _ ha hb π d q]
  exact ⟨he.1,he.congr⟩

end LPP.Targets
