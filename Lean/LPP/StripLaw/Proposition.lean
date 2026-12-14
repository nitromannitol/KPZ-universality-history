module

public import LPP.StripLaw.Agreement
public import LPP.StripLaw.Transfer
public import LPP.StripLaw.Tight
public import LPP.StripLaw.Independent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # T4: localized couplings in the limiting field, pp. 149–150 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.StripLaw

open Landscape TightGrid LimitCut

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b h r y : ℝ}
  {N : ℕ} {S : Finset ℝ}

/-- A copy of the full field yields the required restriction by evaluation.
The group independence is stated for the full copies as well. -/
structure Coupled (ν : ProbabilityMeasure Landscape.Field) (hh : 0 < h)
    (r ε : ℝ) (Q : ProbabilityMeasure (Family S)) : Prop where
  law (i : Option ↥S) : Q.map (fun M => M i) = ν
  independent {ι : Type} (G : ι → Set ↥S)
    (hd : Pairwise (fun i j => Disjoint (zones r (G i)) (zones r (G j)))) :
    iIndepFun (fun i => group (G i)) (Q : Measure (Family S))
  error (y : S) :
    (Q : Measure (Family S)).real {M | ¬ Matches hh r y M} ≤ ε

def T4 (ν : ProbabilityMeasure Landscape.Field) : Prop :=
  ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ {h : ℝ} (hh : 0 < h) (r : ℝ), 1 ≤ r →
    ∀ S : Finset ℝ, ∃ Q : ProbabilityMeasure (Family S),
      Coupled ν hh r (C * Real.exp (-c*r)) Q

variable {ν : ProbabilityMeasure Landscape.Field} {k : ℕ → ℕ}

theorem t4 (hg : Good μ v α β d b) (hk : Tendsto k atTop atTop) (hβ : 0 < β)
    (hν : Tendsto (fun n => fieldLaw μ v α β d b (k n)) atTop (𝓝 ν)) :
    T4 ν := by
  obtain ⟨C,c,hC,hc,hG⟩ := hg
  refine ⟨2*C,c,by positivity,hc,?_⟩
  intro h hh r hr S
  obtain ⟨Q,j,hj,ht⟩ := subsequence hν h r S
  refine ⟨Q,marginal_limit (k:=k ∘ j) (hν.comp hj.tendsto_atTop) ht,
    independent_limit (k:=k ∘ j) ht (zero_le_one.trans hr),?_⟩
  intro y
  have hu := hk.comp hj.tendsto_atTop
  refine transfer_le (P:=⟨iid μ,inferInstance⟩)
    (f:=fun n => copies (k (j n)) v α β d b h r S) (fun _ => measurable_copies ..)
    ht (Matches hh r y) (fun n => successful (k (j n)) v α β d b h r y)
    (by positivity) ?_ ?_
  · filter_upwards [hu.eventually (hG h hh r hr y)] with n hn
    obtain ⟨E,hE,he,hm⟩ := hn
    refine (successful_le (μ:=μ) hE hm y rfl).trans ?_
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left he zero_le_two
  intro l w M hl hs ht'
  exact matches_of_tendsto (k:=(k ∘ j) ∘ l) (ω:=w) (hu.comp hl) hβ hh y hs ht'

end LPP.StripLaw
