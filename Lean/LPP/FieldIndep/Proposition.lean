module

public import LPP.FieldIndep.Restriction
public import LPP.FieldIndep.Weak
public import LPP.FieldIndep.Slab
public import LPP.FieldLimit.Snap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # T1: independence on intervals with disjoint interiors, pp. 146–147 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.FieldIndep

open Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ι : Type*}

open FieldLimit

variable {v α β d b : ℝ} {k : ℕ → ℕ} {ν : ProbabilityMeasure Landscape.Field}
    (hk : Tendsto k atTop atTop) (hβ : 0 < β)
    (hν : Tendsto (fun n => fieldLaw μ v α β d b (k n)) atTop (𝓝 ν))

include hk hβ hν

theorem independent_samples [Fintype ι] {J : ι → Type*} [∀ i, Fintype (J i)]
    (s t : ι → ℝ)
    (hd : Pairwise (fun i j => Disjoint (Ioo (s i) (t i)) (Ioo (s j) (t j))))
    (p : ∀ i, J i → Domain) (hp : ∀ i j, p i j ∈ inInterval (s i) (t i)) :
    iIndepFun (fun i => sample (p i)) (ν : Measure Landscape.Field) := by
  refine independent_of_limits (P:=environment μ)
    (X:=fun n i => obs (k n) v α β d b (p i))
    (fun _ _ => measurable_obs ..) (fun _ => measurable_sample _)
    (fun n => independent_obs μ (k n) v α β d b s t hd p hp) ?_
    (fun i => snap_limit hk hβ hν (p i))
  let r (w : Σ i, J i) := p w.1 w.2
  have hl := grouped_limit (P:=environment μ) (Q:=ν) (J:=J)
    (X:=fun n => obs (k n) v α β d b r) (Y:=sample r)
    (fun _ => measurable_obs ..) (measurable_sample r) (snap_limit hk hβ hν r)
  exact hl

theorem independent_process {J : ι → Type*} (s t : ι → ℝ)
    (hd : Pairwise (fun i j => Disjoint (Ioo (s i) (t i)) (Ioo (s j) (t j))))
    (p : ∀ i, J i → Domain) (hp : ∀ i j, p i j ∈ inInterval (s i) (t i)) :
    iIndepFun (fun i => sample (p i)) (ν : Measure Landscape.Field) := by
  refine iIndepFun.iIndepFun_process (T:=J) (X:=fun i j (M : Landscape.Field) => M (p i j))
    (fun _ _ => ContinuousMap.measurable_eval _) ?_
  intro I E
  exact independent_samples hk hβ hν (fun i : I => s i) (fun i : I => t i)
    (fun _ _ h => hd (Subtype.val_injective.ne h)) (J:=fun i => E i)
    (fun i (j : E i) => p i j) (fun i j => hp i j)

/-- All values with both times in the same interval form a continuous
random field. The restrictions are independent even at shared endpoints. -/
theorem independent (s t : ι → ℝ)
    (hd : Pairwise (fun i j => Disjoint (Ioo (s i) (t i)) (Ioo (s j) (t j)))) :
    iIndepFun (fun i => restrict (s i) (t i)) (ν : Measure Landscape.Field) := by
  apply independent_of_eval
  exact independent_process hk hβ hν s t hd
    (fun i (z : inInterval (s i) (t i)) => z.val) (fun _ z => z.property)

/-- In particular, the time slices have the independence required by
the reference landscape law. -/
theorem independent_slice (s t : ι → ℝ) (hst : ∀ i, s i < t i)
    (hd : Pairwise (fun i j => Disjoint (Ioo (s i) (t i)) (Ioo (s j) (t j)))) :
    iIndepFun (fun i => slice (hst i)) (ν : Measure Landscape.Field) := by
  apply independent_of_eval
  exact independent_process hk hβ hν s t hd (fun i => atTimes (hst i))
    (fun _ _ => ⟨le_rfl,le_rfl⟩)

end LPP.FieldIndep
