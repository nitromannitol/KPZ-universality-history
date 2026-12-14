module

public import LPP.FieldIndep.Coordinates
public import LPP.Priced.StripValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Half-open slabs for snapped observations, pp. 146–147 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.FieldIndep

open Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ι : Type*}

open FieldLimit Priced Layer TightGrid LimitCut

variable {v α β d b : ℝ}

def slab (N : ℕ) (s t : ℝ) := layers ⌊N*s⌋ ⌊N*t⌋

private theorem monotone_cut (N : ℕ) : Monotone (fun t : ℝ => ⌊N*t⌋) :=
  fun _ _ h => Int.floor_mono (mul_le_mul_of_nonneg_left h (Nat.cast_nonneg _))

theorem slab_disjoint (N : ℕ) {s t u w : ℝ}
    (h : Disjoint (Ioo s t) (Ioo u w)) :
    Disjoint (slab N s t) (slab N u w) := by
  have hd : Disjoint (Ioc ⌊N*s⌋ ⌊N*t⌋) (Ioc ⌊N*u⌋ ⌊N*w⌋) := by
    have hh := monotone_cut N (Ioo_disjoint_Ioo.mp h)
    rw [Ioc_disjoint_Ioc,← (monotone_cut N).map_min,← (monotone_cut N).map_max]
    exact hh
  exact disjoint_left.mpr fun _ ha hb => disjoint_left.mp hd ha hb

theorem obs_congr (N : ℕ) (v α β d b : ℝ) {s t : ℝ} (p : ι → Domain)
    (hp : ∀ j, s ≤ (p j).val.1.1 ∧ (p j).val.2.1 ≤ t)
    {ω η : Site → ℝ} (he : EqOn ω η (slab N s t)) :
    obs N v α β d b p ω = obs N v α β d b p η := by
  funext j
  simp only [obs,value,start,finish,layer_snap,Landscape.grid]
  split
  · rw [← K_site,← K_site]
    refine congrArg (· / _) (K_of_layers _ _ _ ?_)
    intro a ha
    exact he (Ioc_subset_Ioc (monotone_cut N (hp j).1) (monotone_cut N (hp j).2) ha)
  rfl

theorem independent_obs {J : ι → Type*} (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (N : ℕ) (v α β d b : ℝ) (s t : ι → ℝ)
    (hd : Pairwise (fun i j => Disjoint (Ioo (s i) (t i)) (Ioo (s j) (t j))))
    (p : ∀ i, J i → Domain)
    (hp : ∀ i j, s i ≤ (p i j).val.1.1 ∧ (p i j).val.2.1 ≤ t i) :
    iIndepFun (fun i => obs N v α β d b (p i)) (iid μ) :=
  independent_of_reads (fun i => slab N (s i) (t i)) (fun _ _ h => slab_disjoint N (hd h))
    _ (fun _ => measurable_obs ..) (fun i _ _ => obs_congr N v α β d b (p i) (hp i))

end LPP.FieldIndep
