module

public import LPP.OrderedTests.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Ordered failure probabilities for the ordinary and displaced reports -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal

namespace LPP.OrderedTests
open ReportGrid ReportRadius Reports ReportAges ReportRatio Frequency Stationary
open Passing
open SeparationLaw (Sample)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {x x' : Model μ}
    {P : Finset ℕ} {G : ℕ → Grid} {V : ℕ → Set Report}
    {i k : ℕ} {ε M d U B : ℝ}

private theorem card_not_mem {Ω : Type*} (P : Finset ℕ) (H : ℕ → Ω → Report)
    (V : ℕ → Set Report) (s : Ω) :
    ((Finset.range P.card).filter fun i => H (level P i) s ∉ V (level P i)).card =
      (P.filter fun i => H i s ∉ V i).card := by
  convert card_reindex P (fun i => H i s ∉ V i) using 2 <;> ext i <;> simp

theorem many_obs (x : Model μ) (G : ℕ → Grid) (P : Finset ℕ) (V : ℕ → Set Report)
    (ε : ℝ) :
    many P.card (fun i => x.obs (reindex P G i)) (reindex P V) ε =
      failures x G P V ε := by
  ext s
  exact iff_of_eq (congrArg (fun n : ℕ => ε*P.card < (n:ℝ))
    (card_not_mem P (fun i => x.obs (G i)) V s))

theorem many_alt (x : Model μ) (G : ℕ → Grid) (P : Finset ℕ) (V : ℕ → Set Report)
    (ε : ℝ) :
    many P.card (fun i => x.alt (reindex P G i)) (reindex P V) ε =
      displacedFailures x G P V ε := by
  ext s
  exact iff_of_eq (congrArg (fun n : ℕ => ε*P.card < (n:ℝ))
    (card_not_mem P (fun i => x.alt (G i)) V s))

theorem ordinary (h : Most x G P V ε M d)
    (hf : (x.r.ν : Measure State).real (flag x.root x.n x.k x.K) ≤ B*(x.n:ℝ)^(-(10:ℝ))) :
    (x.r.ν : Measure State).real
      (many P.card (fun i => x.obs (reindex P G i)) (reindex P V) ε) ≤
      (B+M)*(x.n:ℝ)^(-(10:ℝ)) := by
  rw [many_obs]
  exact h.usual hf

theorem displaced (h : Most x G P V ε M d) :
    (truncated μ x.r.ν x.root x.n x.k x.K).real
      (many P.card (fun i => x.alt (reindex P G i)) (reindex P V) ε) ≤
      M*(x.n:ℝ)^(-(10:ℝ)) := by
  rw [many_alt]
  exact h.shifted

theorem measurable_reindex (h : Most x G P V ε M d) (hi : i < P.card) :
    MeasurableSet (reindex P V i) :=
  h.measurable _ (level_mem hi)

theorem plain_reindex (h : Most x G P V ε M d) (hi : i < P.card)
    {y : Report} (hy : y ∈ reindex P V i) : y.1.1 = false :=
  h.plain _ (level_mem hi) _ hy

theorem density_reindex (h : Most x G P V ε M d) (hi : i < P.card)
    {y : Report} (hy : y ∈ reindex P V i) :
    ENNReal.ofReal d * ENNReal.ofReal (x.ℓ/F μ x.r.p (level P i)) ≤
      (x.pair (reindex P G i) y).1 :=
  h.density _ (level_mem hi) _ hy

end LPP.OrderedTests

