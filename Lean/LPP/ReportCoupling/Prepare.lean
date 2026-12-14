module

public import LPP.ReportCoupling.Jump

import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Backward induction with the next level chosen from the pair of reports -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Classical ENNReal MeasureTheory ProbabilityTheory

namespace LPP.ReportCoupling
open ReportGrid Reports ReportRatio ReportLaw ReportAges Refinements
open BlockDensity (ArrayEnv)
open ReportMarks (Data)
open OrderedTests (many)


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {x x' : Model μ} {G : ℕ → Grid}
    {V V' : ℕ → Set Report} {m l i j : ℕ} {U δ ε c τ : ℝ}

def ValidAt (x x' : Model μ) (G : ℕ → Grid) (V V' : ℕ → Set Report)
    (m l : ℕ) (τ U : ℝ) (i : ℕ) : Prop :=
  ∀ᵐ h ∂(x.P (G i)).prod (x'.P (G i)), Paid x x' G V V' m l τ U i h

/-- The null set inherited from the next level is removed under the product
law first. Failed trials are dominated by this product at the fixed history. -/
theorem prepare (b : Band x G V m U ε δ) (b' : Band x' G V' m U ε δ)
    (hU : 0 ≤ U) (hij : i < j) (hj : j < m) (h : ValidAt x x' G V V' m l τ U j) :
    ∀ᵐ y ∂(x.P (G i)).prod (x'.P (G i)),
      Move x G V m U i j y.1 (step x (G i) (G j) y.1) ∧
      Move x' G V' m U i j y.2 (step x' (G i) (G j) y.2) ∧
      ∀ᵐ z ∂(step x (G i) (G j) y.1).prod (step x' (G i) (G j) y.2),
        Paid x x' G V V' m l τ U j z := by
  have hs := next_ae (b.ready i (hij.trans hj)) (b'.ready i (hij.trans hj)) (b.ready j hj).1
    (b.nested i j hij hj) h
  filter_upwards [Measure.quasiMeasurePreserving_fst.ae (b.move hU hij hj),
    Measure.quasiMeasurePreserving_snd.ae (b'.move hU hij hj),hs] with y h₁ h₂ h₃
  exact ⟨h₁,h₂,h₃⟩

theorem miss_nonneg (V : ℕ → Set Report) (i : ℕ) (y : Report) : 0 ≤ miss V i y := by
  unfold miss
  split <;> norm_num

theorem increase_single {h : History} (hn : ¬ (i+l < m ∧ h.1 ∈ V i ∧ h.2 ∈ V' i)) :
    increase V V' m l i (i+1) h ≤ 0 := by
  unfold increase
  by_cases hu : i+l < m
  · have he : ((min (i+1) (m-l):ℕ):ℝ) ≤ (min i (m-l):ℕ) + 1 := by
      exact_mod_cast (by omega : min (i+1) (m-l) ≤ min i (m-l) + 1)
    by_cases hl : h.1 ∈ V i
    · have hr : h.2 ∉ V' i := fun h' => hn ⟨hu,hl,h'⟩
      simp only [miss,hl,hr,ite_true,ite_false]
      linarith only [he]
    have ht : miss V i h.1 = 1 := by simp [miss,hl]
    linarith only [he,ht,miss_nonneg V' i h.2]
  have he : min (i+1) (m-l) = min i (m-l) := by omega
  rw [he]
  linarith only [miss_nonneg V i h.1,miss_nonneg V' i h.2]

theorem increase_trial (V V' : ℕ → Set Report) (m l i : ℕ) (h : History) :
    increase V V' m l i (i+l) h ≤ l := by
  have he : ((min (i+l) (m-l):ℕ):ℝ) ≤ (min i (m-l):ℕ) + (l:ℝ) := by
    exact_mod_cast (by omega : min (i+l) (m-l) ≤ min i (m-l) + l)
  unfold increase
  linarith only [he,miss_nonneg V i h.1,miss_nonneg V' i h.2]

end LPP.ReportCoupling
