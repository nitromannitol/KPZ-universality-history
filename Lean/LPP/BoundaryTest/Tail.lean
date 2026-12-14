module

public import LPP.BoundaryTest.Reads
public import LPP.Deviation.Lemma
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Joint cost of the three exceptional events -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Classical
namespace LPP.BoundaryTest
open Profile Stationary ReportGrid ReportLaw ReportAges Reports BoundaryData
open SeparationLaw (Source Sample point)
open ReportMarks (Data)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {g : Grid} {c : Cell} {t₀ j : ℤ} {k : ℕ} {v d b A L D ℓ : ℝ}
open Frequency Directional
variable {p α γ ζ K L₀ ε B γ₀ b₀ C : ℝ} {n h : ℕ} {X Y : Finset ℕ}
    {O : Source} {σ : State} {x : Experiment} {w : Raw}

open SeparationLaw
variable {p₀ p₁ M U : ℝ}

theorem inputs_le (hn : 1 ≤ (n:ℝ)) (hK : 0 ≤ K+1)
    (hd : (ν : Measure State).real {s | ¬ Deviation.Simultaneous μ p α γ L ε (K+1) n k s}
        ≤ 503*(n:ℝ)^(-(10:ℝ)) ∧
      (SeparationLaw.displaced μ ν k).real {r | (r.1.1:ℝ) ≤ (n:ℝ)^(K+1) ∧
        ¬ Deviation.Simultaneous μ p α γ L ε (K+1) n k r.2} ≤ 2012*(n:ℝ)^(-(10:ℝ)))
    (hs : (ν : Measure State).real {s | ¬ StrictCut.AllCuts μ k n (K+1) (1/2) ℓ s}
        ≤ M*(n:ℝ)^(-(10:ℝ)) ∧
      (SeparationLaw.displaced μ ν k).real {r | (r.1.1:ℝ) ≤ (n:ℝ)^(K+1) ∧
        ¬ StrictCut.AllCuts μ k n (K+1) (1/2) ℓ r.2} ≤ M*(n:ℝ)^(-(10:ℝ)))
    (hp : (ν : Measure State).real {s | ¬ Controlled k ((n:ℝ)^(K+2)) B s} ≤
      12*(n:ℝ)^(-(10+2*(K+1)))) :
    (ν : Measure State).real {s | ¬ Inputs μ p α γ L ε K B ℓ n k s} ≤
      (2060+M)*(n:ℝ)^(-(10:ℝ)) ∧
    (SeparationLaw.displaced μ ν k).real {r | (r.1.1:ℝ) ≤ (n:ℝ)^(K+1) ∧
      ¬ Inputs μ p α γ L ε K B ℓ n k r.2} ≤ (2060+M)*(n:ℝ)^(-(10:ℝ)) := by
  let E := {s | ¬ Deviation.Simultaneous μ p α γ L ε (K+1) n k s}
  let F := {s | ¬ StrictCut.AllCuts μ k n (K+1) (1/2) ℓ s}
  let G := {s | ¬ Controlled k ((n:ℝ)^(K+2)) B s}
  have hh : {s | ¬ Inputs μ p α γ L ε K B ℓ n k s} ⊆ E ∪ F ∪ G := by
    intro s h
    by_contra he
    have h₁ := not_or.mp he
    have h₂ := not_or.mp h₁.1
    exact h ⟨not_not.mp h₂.1,not_not.mp h₂.2,not_not.mp h₁.2⟩
  constructor
  · refine (measureReal_mono hh).trans ((measureReal_union_le ..).trans ?_)
    have hp' := hp.trans (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hn
      (show -(10+2*(K+1)) ≤ -(10:ℝ) by linarith)) (by norm_num))
    exact (add_le_add ((measureReal_union_le ..).trans (add_le_add hd.1 hs.1)) hp').trans
      (by linarith only [show 0 ≤ (n:ℝ)^(-(10:ℝ)) by positivity])
  let H := fun A : Set State => {r : Sample | (r.1.1:ℝ) ≤ (n:ℝ)^(K+1) ∧ r.2 ∈ A}
  have h' : H {s | ¬ Inputs μ p α γ L ε K B ℓ n k s} ⊆ H E ∪ H F ∪ H G := by
    intro r hr
    rcases hh hr.2 with (h|h)|h
    · exact Or.inl (Or.inl ⟨hr.1,h⟩)
    · exact Or.inl (Or.inr ⟨hr.1,h⟩)
    exact Or.inr ⟨hr.1,h⟩
  have hf : SeparationLaw.displaced μ ν k (H E ∪ H F ∪ H G) ≠ ∞ :=
    ne_top_of_le_ne_top (StrictCut.displaced_age_finite μ ν k
      (by positivity : 0 ≤ (n:ℝ)^(K+1)) univ) (measure_mono (by
        rintro r ((hr|hr)|hr) <;> exact ⟨hr.1,mem_univ _⟩))
  have hp' := age_pow_bound μ ν k hn hK (D := 10) hp
  refine (measureReal_mono h' hf).trans ((measureReal_union_le ..).trans ?_)
  exact (add_le_add ((measureReal_union_le ..).trans (add_le_add hd.2 hs.2)) hp').trans_eq
    (by ring)

end LPP.BoundaryTest
