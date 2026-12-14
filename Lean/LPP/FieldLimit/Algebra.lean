module

public import LPP.FieldLimit.Approximation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Addition and negation of moving lattice coordinates -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.FieldLimit
open Landscape

open Layer LimitCut TightGrid
variable {ι : Type*} {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b : ℝ} {ν : ProbabilityMeasure Landscape.Field}
  {k : ℕ → ℕ} {a z : ℕ → ι → Site}

variable {u w : ℕ → Site} {p q : ℝ × ℝ}

theorem Approaches.add (hu : Approaches k v β u p) (hw : Approaches k v β w q) :
    Approaches k v β (fun n => u n+w n) (p.1+q.1,p.2+q.2) := by
  constructor
  · refine (hu.1.add hw.1).congr' (Eventually.of_forall fun n => ?_)
    simp only [layer,Prod.fst_add,Prod.snd_add,Int.cast_add]
    ring
  refine (hu.2.add hw.2).congr' (Eventually.of_forall fun n => ?_)
  simp only [pos,Layer.x,layer,Prod.fst_add,Prod.snd_add,Int.cast_add]
  ring

theorem Approaches.neg (hu : Approaches k v β u p) :
    Approaches k v β (fun n => -u n) (-p.1,-p.2) := by
  constructor
  · refine hu.1.neg.congr' (Eventually.of_forall fun n => ?_)
    simp only [layer,Prod.fst_neg,Prod.snd_neg,Int.cast_neg,Int.cast_add]
    ring
  refine hu.2.neg.congr' (Eventually.of_forall fun n => ?_)
  simp only [pos,Layer.x,layer,Prod.fst_neg,Prod.snd_neg,Int.cast_neg,Int.cast_add]
  ring

theorem start_approaches (hk : Tendsto k atTop atTop) (hβ : 0 < β) (v : ℝ)
    (p : Domain) : Approaches k v β (fun n => start (k n) v β p) p.val.1 :=
  approaches_snap hk hβ v _

theorem finish_approaches (hk : Tendsto k atTop atTop) (hβ : 0 < β) (v : ℝ)
    (p : Domain) : Approaches k v β (fun n => finish (k n) v β p) p.val.2 :=
  approaches_snap hk hβ v _

theorem snap_ordered [Fintype ι] (hk : Tendsto k atTop atTop) (hβ : 0 < β) (v : ℝ)
    (p : ι → Domain) :
    ∀ᶠ n in atTop, ∀ i, layer (start (k n) v β (p i)) < layer (finish (k n) v β (p i)) :=
  ordered (a:=fun n i => start (k n) v β (p i)) (z:=fun n i => finish (k n) v β (p i))
    hk p (fun i => start_approaches hk hβ v (p i)) (fun i => finish_approaches hk hβ v (p i))

end LPP.FieldLimit
