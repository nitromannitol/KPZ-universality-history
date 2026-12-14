module

public import LPP.TightConnections.Deterministic
public import LPP.TightConnections.Budget
public import LPP.TightConnections.Measurable
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Tight lower bound for short characteristic connections, p. 145 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.TightGrid

open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β d b v R Y : ℝ}
  {ω : Site → ℝ} {s t : ℤ} {N : ℕ} {a z : Site}

open _root_.LPP.TightGrid.Connection

theorem connect (hμ : ConditionB μ) (hr : Curvature.LocalRatio (intercept (simplex μ)))
    (hα : 0 < α) (hβ : 0 < β) (d : ℝ) (hR : 2 ≤ R) {ε : ℝ} (hε : 0 < ε) :
    ∃ Y : ℝ, 0 < Y ∧ ∀ N : ℕ, 0 < N →
      (iid μ).real {ω | ¬ Connect N (velocity μ d) α β d (intercept (simplex μ) d)
        R Y ω} ≤ ε := by
  obtain ⟨S,C,hS,hC,hsc⟩ := fit hμ hr hβ d hR
  have hp := mean_lt_label hμ d
  obtain ⟨B,hB,hrec⟩ := all_records hμ hp le_rfl
  obtain ⟨θ,D,c,χ,_,hD,hc,hχ,htail⟩ := fixed_tail hμ hp le_rfl
    (by constructor <;> norm_num : (1/4:ℝ) ∈ Ioo (0:ℝ) 1) hB
  obtain ⟨M,hM,hb⟩ := htail S (by linarith only [hS])
  obtain ⟨Z,hZ,hu⟩ := Connection.union hD hc hχ hε
  have hZ₀ := zero_lt_one.trans_le hZ
  have hR₀ := zero_lt_two.trans_le hR
  refine ⟨amplitude R α C M Z, by unfold amplitude; positivity,?_⟩
  intro N hN
  let E (k : ℕ) (i j : ℤ) := {ω | ¬ Test μ N β d R S θ M Z k i j ω}
  have hI : label μ d ∈ Icc (label μ d) (label μ d) := ⟨le_rfl,le_rfl⟩
  refine le_trans (measureReal_mono ?_ (measure_ne_top _ _)) (hu (iid μ) E (fun k i j =>
    hb _ hI (height_pos N R k) (hrec _ hI _) (i*chunk N R k) (j*spacing N R β k)
      _ (level_one hZ k)))
  intro ω h
  by_contra h'
  apply h
  refine of_test hμ hN hα hβ hR hS hC hM hZ (hsc N) (θ:=θ) ?_
  intro k i hi j hj
  by_contra he
  exact h' (mem_iUnion.mpr ⟨k,mem_iUnion₂.mpr ⟨i,hi,mem_iUnion₂.mpr ⟨j,hj,he⟩⟩⟩)

end LPP.TightGrid
