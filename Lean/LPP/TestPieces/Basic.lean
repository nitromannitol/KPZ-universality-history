module

public import LPP.Walk.Add
public import LPP.TestLayers.Cover

/-! # Hypotheses on an individual piece of the central layers, p. 118 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.TestPieces
open BlockDensity Walk

def q (j₀ i m : ℕ) : ℕ := max j₀ (i-(m+2))

def decay (θ : ℝ) (j : ℕ) : ℝ := (2:ℝ)^(-θ*j)

def z (θ Z C : ℝ) (j₀ i m : ℕ) : ℝ :=
  if i ≤ m+j₀+2 then Z else C*decay θ (q j₀ i m)

/-- On one piece, upper control holds on all intervals. A short interval
may be prescribed at either end. A long one may be prescribed at both ends. -/
structure Good (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) (X : Site → ℝ)
    (d b A b₀ B θ Z C : ℝ) (j₀ i m : ℕ) (l r : ℤ) : Prop where
  upper : ∀ s t : ℤ, l ≤ s → s ≤ t → t ≤ r → ∀ π : Trace, Valid o s t π →
    ∀ u ∈ Icc s t, ∀ w ∈ Icc s t,
      energy μ o ω d b A s t π ≤ z θ Z C j₀ i m * Real.log (2+|X (vertex π s)|) -
        2*b₀*|X (vertex π u)-X (vertex π w)|
  long : i ≤ m+j₀+2 → ∀ p r' : Site,
    l ≤ layer p → layer r' ≤ r → decay 1 j₀*2^i ≤ (layer r':ℝ)-layer p →
    |X p| ≤ B+1 → |X r'| ≤ B+1 →
    ∃ π : Trace, Valid o (layer p) (layer r') π ∧ π (layer p) = p.1 ∧ π (layer r') = r'.1 ∧
      -Z ≤ energy μ o ω d b A (layer p) (layer r') π
  short : ∀ s t : ℤ, l ≤ s → s ≤ t → t ≤ r →
    (t:ℝ)-s ≤ decay 1 (q j₀ i m)*2^i →
    ∀ p : Site, (layer p = s ∨ layer p = t) → |X p| ≤ B+1 →
    ∃ π : Trace, Valid o s t π ∧ π (layer p) = p.1 ∧
      -decay θ (q j₀ i m) ≤ energy μ o ω d b A s t π ∧
      ∀ u ∈ Icc s t, ∀ w ∈ Icc s t,
        |X (vertex π u)-X (vertex π w)| ≤ decay θ (q j₀ i m)

end LPP.TestPieces
