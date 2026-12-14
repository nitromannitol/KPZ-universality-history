module

public import LPP.StartLaw.Input
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Stationarity with independent initial data, (12.1) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology

namespace LPP.StartLaw
open Layer hiding Z
open Stationary Directional Shape Landscape LowerTail Contact NeighborWidth
open Profile (Z H pinned Row Realization)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T i j k : ℤ} {s : State}
  {ω : Site → ℝ} {d q v R C c z : ℝ}

open BlockDensity

abbrev Window (T j : ℤ) := ↥(Finset.Icc (j-T) j)

theorem window_feasible (i : Window T j) : Feasible T j i :=
  feasible_iff.mpr (Finset.mem_Icc.mp i.property)

theorem window_nonempty (hT : 0 < T) (j : ℤ) :
    (Finset.univ : Finset (Window T j)).Nonempty :=
  ⟨⟨j,Finset.mem_Icc.mpr ⟨sub_le_self _ hT.le,le_rfl⟩⟩,Finset.mem_univ _⟩

def full (hT : 0 < T) (j : ℤ) (z : Row × ArrayEnv) : ℝ :=
  Finset.univ.sup' (window_nonempty hT j) fun i => z.1 i + arrival z.2 (window_feasible i)

@[fun_prop] theorem measurable_full (hT : 0 < T) (j : ℤ) : Measurable (full hT j) := by
  convert Finset.measurable_sup' (window_nonempty hT j) (f := fun i (z : Row × ArrayEnv) =>
    z.1 i + arrival z.2 (window_feasible i)) (fun i _ => by fun_prop) using 1
  ext z
  simp only [full,Finset.sup'_apply]

theorem full_eq_H (hs : ∀ x, Update x s) (hT : 0 < T) (j : ℤ) :
    full hT j (actual s) = H T s j := by
  unfold full actual
  rw [Profile.pinned_layer_zero]
  refine le_antisymm (Finset.sup'_le _ _ (fun i _ => arrival_le_H hs (window_feasible i))) ?_
  obtain ⟨hi,he⟩ := start_arrival hs hT j
  let i : Window T j := ⟨start T j s,Finset.mem_Icc.mpr (feasible_iff.mp hi)⟩
  exact he.symm.le.trans (Finset.le_sup' (fun k : Window T j =>
    H 0 s k + arrival (array s) (window_feasible k)) (Finset.mem_univ i))

theorem mean_H (hμ : ConditionB μ) (r : Realization μ v) (hd : deriv (simplex μ) v = d)
    (T j : ℤ) :
    (∫ s, H T s j ∂(r.ν : Measure State)) = d*j + T*intercept (simplex μ) d := by
  have hs := r.slope_eq.trans hd
  have he : r.p = label μ d := by rw [← hs,label_slope hμ r.label_gt]
  rw [Profile.integral_H r.mean]
  change Shape.slope μ r.p * j + price μ r.p * T = _
  rw [hs,he,price_label hμ,mul_comm (intercept _ _)]

theorem full_mean (hμ : ConditionB μ) (r : Realization μ v) (hd : deriv (simplex μ) v = d)
    (hT : 0 < T) (j : ℤ) :
    (∫ ω, ∫ s, full hT j (pinned 0 s,ω) ∂(r.ν : Measure State) ∂iid μ) =
      d*j + T*intercept (simplex μ) d := by
  have he : (fun s => full hT j (actual s)) =ᵐ[(r.ν : Measure State)] (fun s => H T s j) :=
    r.law.localRule.mono (fun _ hs => full_eq_H hs hT j)
  have hi := (Profile.integrable_H r.integrable T j).congr he.symm
  have hf : ∀ h : Row, ∀ ω η : ArrayEnv, (∀ a, 0 < layer a → ω a = η a) →
      full hT j (h,ω) = full hT j (h,η) := by
    intro h ω η hω
    unfold full
    exact congrArg (Finset.univ.sup' (window_nonempty hT j))
      (funext fun i => congrArg (h i + ·) (arrival_congr (window_feasible i) hω))
  rw [← (transfer r (measurable_full hT j) hf hi).2, integral_congr_ae he]
  exact mean_H hμ r hd T j

theorem stationary_max (hμ : ConditionB μ) (r : Realization μ v) (hd : deriv (simplex μ) v = d)
    (hT : 0 < T) (j : ℤ) :
    (∫ ω, ∫ s, Finset.univ.sup' (window_nonempty hT j)
      (fun i => Z d i s + d*i.val + arrival ω (window_feasible i))
        ∂(r.ν : Measure State) ∂iid μ) = d*j + T*intercept (simplex μ) d := by
  simpa only [Z,sub_add_cancel,full] using full_mean hμ r hd hT j

end LPP.StartLaw
