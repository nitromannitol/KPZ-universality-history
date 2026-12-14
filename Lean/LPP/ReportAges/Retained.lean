module

public import LPP.ReportAges.Cells

/-! # Uniform negligible mass of reports omitted by truncation -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped ENNReal

namespace LPP.ReportAges
open Stationary Profile SeparationLaw Ancestors ReportGrid

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v C p₀ p₁ K : ℝ} {n k : ℕ}

theorem flag_bound (ν : ProbabilityMeasure State) (g : Grid) (hn : 2 ≤ n) (hl : n ≤ k) :
    (ν : Measure State).real (flag g n k K) ≤
      (ν : Measure State).real {s | (⌊(n:ℝ)^K⌋₊:ℕ∞) < τ 0 0 k s} :=
  measureReal_mono fun _ hs => lt_of_not_ge fun ht => not_flag g hn hl ht hs

theorem omitted_bound (hμ : ConditionB μ) (r : Realization μ v) (g : Grid)
    (hn : 2 ≤ n) (hl : n ≤ k) :
    (displaced μ r.ν k).real (accepted g n K)ᶜ ≤
      (displaced μ r.ν k).real {x | ⌊(n:ℝ)^K⌋₊ < x.1.1} := by
  let := displaced_finite hμ r k
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  apply measure_mono_ae
  filter_upwards [ae_success μ r.ν k] with x hs
  exact fun hx => lt_of_not_ge fun ho => hx (accepted_of_success g hn hl hs ho)

theorem retained_estimate (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hC : 0 < C) :
    ∃ K₀ B : ℝ, 4 < K₀ ∧ 0 < B ∧ ∀ K ≥ K₀, ∀ {v : ℝ} (r : Realization μ v),
    r.p ∈ Icc p₀ p₁ → r.C ≤ C → ∀ n k : ℕ, 2 ≤ n → n ≤ k → k ≤ n^2 → ∀ g : Grid,
    (r.ν : Measure State).real (flag g n k K) ≤ B*(n:ℝ)^(-(10:ℝ)) ∧
    (displaced μ r.ν k).real (accepted g n K)ᶜ ≤ B*(n:ℝ)^(-(10:ℝ)) := by
  obtain ⟨K₀,B,hK₀,hB,h⟩ := age_estimate hμ hp₀ hI hC
  refine ⟨K₀,B,hK₀,hB,?_⟩
  intro K hK v r hp hr n k hn hl hu g
  obtain ⟨h₁,h₂⟩ := h K hK r hp hr n k hn hl hu
  exact ⟨(flag_bound r.ν g hn hl).trans h₁,(omitted_bound hμ r g hn hl).trans h₂⟩

end LPP.ReportAges
