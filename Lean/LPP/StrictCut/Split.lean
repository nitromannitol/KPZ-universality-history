module

public import LPP.StrictCut.Basic
import Mathlib.Tactic.Linarith

/-! # Reading the terminal pair through a cut -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.StrictCut
open Profile Stationary SeparationLaw

variable {μ : Measure ℝ} {o : Option Source} {s k : ℕ} {σ : State}

theorem cut_some {O : Source} (ha : s < O.1) :
    cutRow μ s (some O) σ = evolved μ O (O.1-s) σ := by
  simp only [cutRow,prior,evolved]
  conv_rhs => rw [show O.1-s = O.1-s-1+1 by omega]
  rw [Qs_succ]
  have hl : later O.1 σ (O.1-s-1) = W (-(s:ℤ)) σ := by
    unfold later
    congr 1
    omega
  rw [hl]

theorem cut_later {O : Source} (ha : s < O.1) :
    (fun n => later O.1 σ (O.1-s+n)) = later s σ := by
  funext n
  unfold later
  congr 1
  omega

theorem cut_output {O : Source} (ha : s < O.1) :
    Qs (later s σ) s (cutRow μ s (some O) σ) = output μ O σ := by
  rw [cut_some ha]
  change Qs _ s (Qs _ _ _) = Qs (later O.1 σ) O.1 (replacement μ O σ)
  have he := Qs_add (later O.1 σ) (O.1-s) s (replacement μ O σ)
  rw [Nat.sub_add_cancel ha.le,cut_later ha] at he
  exact he.symm

theorem cut_ancestor {O : Source} (ha : s < O.1) (i : ℤ) :
    ancestor (later O.1 σ) (O.1-s) (replacement μ O σ) (pick μ s (some O) i σ) =
      ancestor (later O.1 σ) O.1 (replacement μ O σ) i := by
  have he := ancestor_add (later O.1 σ) (O.1-s) s (replacement μ O σ) i
  rw [Nat.sub_add_cancel ha.le,cut_later ha] at he
  rw [pick,cut_some ha]
  exact he.symm

theorem pick_distinct_success {O : Source} (ha : s < O.1) (hh : success μ k O σ) :
    pick μ s (some O) 0 σ < pick μ s (some O) k σ := by
  apply lt_of_le_of_ne (pick_le ..)
  intro he
  have hf := (cut_ancestor (μ := μ) (σ := σ) ha 0).trans hh.1
  have hg := (cut_ancestor (μ := μ) (σ := σ) ha k).trans hh.2
  rw [he,hg] at hf
  omega

theorem split_difference (hs : ∀ x, Update x σ) (ha : After s o) (μ : Measure ℝ) (k : ℕ) :
    difference μ k o σ =
      score μ s o (pick μ s o 0 σ) 0 σ - score μ s o (pick μ s o k σ) k σ := by
  rw [picked,picked,difference]
  cases o with
  | some O => rw [cut_output ha]; rfl
  | none =>
    change H 0 σ 0 - H 0 σ k =
      Qs (later s σ) s (initial (s,0) σ) 0 - Qs (later s σ) s (initial (s,0) σ) k
    have hh (i : ℤ) := initial_output hs (s,0) i
    simp only at hh
    rw [hh,hh,sub_sub_sub_cancel_right]

theorem strict_scores (hs : ∀ x, Update x σ) (ha : After s o)
    {l r : ℤ} (hl : pick μ s o 0 σ = l) (hr : pick μ s o k σ = r)
    (hf : Feasible s k l r) {ε : ℝ}
    (hF : ε < |score μ s o l 0 σ - score μ s o r 0 σ|)
    (hG : ε < |score μ s o l k σ - score μ s o r k σ|) :
    difference μ k o σ + ε < Δ s k l σ ∧
      Δ s k r σ + ε < difference μ k o σ := by
  have hh := split_difference hs ha μ k
  rw [hl,hr] at hh
  have hu : score μ s o r 0 σ ≤ score μ s o l 0 σ := by
    rw [← hl,picked]
    exact routeWeight_le _ _ hf.2
  have hv : score μ s o l k σ ≤ score μ s o r k σ := by
    rw [← hr,picked]
    exact routeWeight_le _ _ hf.1
  rw [abs_of_nonneg (sub_nonneg.mpr hu)] at hF
  rw [abs_of_nonpos (sub_nonpos.mpr hv)] at hG
  rw [hh]
  unfold Δ score at *
  constructor <;> linarith only [hF,hG]

theorem strict_bin {l r : ℤ} {z ℓ : ℝ}
    (hz : difference μ k o σ ∈ Ico z (z+ℓ))
    (hh : difference μ k o σ + ℓ < Δ s k l σ ∧
      Δ s k r σ + ℓ < difference μ k o σ) :
    Slack s k l r z ℓ σ := by
  constructor <;> linarith only [hz.1,hz.2,hh.1,hh.2]

end LPP.StrictCut
