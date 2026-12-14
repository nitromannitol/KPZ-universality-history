module

public import LPP.TwoSided.Limit
public import LPP.ProfileTight.Tight
public import LPP.Vendor.FPP.WeakLimit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Existence of the two-sided Brownian law of variance rate one -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal NNReal

namespace LPP.TwoSided
open BrownianGrid
open GaussianMax (normal)
open RecoveryBox (Index)

variable {n N : ℕ} {L r : ℝ} {ν : ProbabilityMeasure C(ℝ,ℝ)}

theorem approx_tight :
    IsTightMeasureSet (range fun n : ℕ => (approx (n+1) : Measure C(ℝ,ℝ))) := by
  obtain ⟨C,hC,h⟩ := BrownianGrid.bound
  exact ProfileTight.tight (L:=fun n => ((n+1:ℕ):ℝ))
    (fun n => normal (Edge ((n+1)^2))) (fun n => W ((n+1)^2))
    (by intro; positivity) (fun _ => measurable_W _) (fun _ => W_zero _) hC (fun _ => h _)

theorem exists_brownian : ∃ ν : ProbabilityMeasure C(ℝ,ℝ), IsBrownian ν := by
  obtain ⟨ν,k,hk,hν⟩ := AhlbergHoffman.WeakLimit.exists_subseq_tendsto_of_isTightMeasureSet
    (fun n => approx (n+1)) approx_tight
  exact ⟨ν,brownian_of_limit (k:=fun n => k n + 1)
    (tendsto_atTop_mono (fun n => Nat.le_succ (k n)) hk.tendsto_atTop) hν⟩

def law : ProbabilityMeasure C(ℝ,ℝ) := exists_brownian.choose

theorem isBrownian_law : IsBrownian law := exists_brownian.choose_spec

theorem grid_law (hL : 0 < L) (n : ℕ) :
    (law : Measure C(ℝ,ℝ)).map (grid L n) = (normal (Edge n)).map (walk L n) :=
  isBrownian_law hL n

end LPP.TwoSided
