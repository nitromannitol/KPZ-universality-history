module

public import LPP.SeparationPosition.Compact
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Simultaneous tilted tests sufficient for one retained record -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.SeparationPosition
open Frequency Layer

abbrev Tilts (μ : Measure ℝ) [IsProbabilityMeasure μ] (p a : ℝ) (j₀ : ℕ) (c C : ℝ) :=
  ∀ j ∈ records μ p a, j₀ ≤ j → ∀ σ : ℝ, |σ| = 1 → Tilt c C (rate (W μ p) j)

def Grid (v : ℝ) (e t i : ℤ) (h : ℕ) (σ q d R : ℝ) (ω : Site → ℝ) : Prop :=
  let w := d*h/32
  ∀ k : ℤ, |k| ≤ ⌊(R+|q| *(2*h)+6*w)/w⌋ → Test v e t i h σ q (k*w) w ω

def AllTests {μ : Measure ℝ} [IsProbabilityMeasure μ] {p a c C : ℝ} {j₀ : ℕ}
    (Ξ : Tilts μ p a j₀ c C) (v : ℝ) (e t i : ℤ) (n r : ℕ) (M ξ J : ℝ)
    (ω : Site → ℝ) : Prop :=
  ∀ j ≤ r, ∀ hj : j ∈ records μ p a, ∀ hj₀ : j₀ ≤ j, ∀ σ : ℝ, ∀ hσ : |σ| = 1,
    ∀ m ∈ Icc 1 n, M + ξ*|(m:ℝ)-r| ≤ (m:ℝ)-j →
      let g := Ξ j hj hj₀ σ hσ
      Grid v e t i (2^m) σ (g.q (m-j)) (g.d (m-j))
        ((2:ℝ)^(J*((m:ℝ)-j)) * W μ p m) ω

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p a c C B M ξ J v : ℝ} {n r j₀ : ℕ}
    {Ξ : Tilts μ p a j₀ c C} {ω : Site → ℝ} {x y : Site} {π : Path x y} {e t i : ℤ}

theorem AllTests.annuli (h : AllTests Ξ v e t i n r M ξ J ω)
    (hM : 1 ≤ M) (hξ : 0 < ξ) (hB : C ≤ B)
    (hu : Unique ω) (he : |e| = 1) (hπ : π.IsGeodesic ω) (hv : ∀ j, 0 < W μ p j)
    (hc : Covers π e t 0 (4*2^n)) :
    Annuli (X v e t i π) (W μ p) (lastIndex μ p a) r n j₀ ξ M J c B := by
  intro j hj hj₀ hj' σ hσ
  have hjm : j ∈ records μ p a := hj' ▸ lastIndex_mem μ p a j
  let g := Ξ j hjm hj₀ σ hσ
  have h₁ : C * rate (W μ p) j ≤ B * rate (W μ p) j :=
    mul_le_mul_of_nonneg_right hB (div_pos (hv _) (by positivity)).le
  refine ⟨⟨g.q,g.d,g.positive,g.lower,fun l hl => (g.upper l hl).trans h₁,g.separate⟩,?_⟩
  intro m hm hlag
  have h' : (j:ℝ)+1 ≤ m := by
    linarith only [hlag,hM,mul_nonneg hξ.le (abs_nonneg ((m:ℝ)-r))]
  have hjm' : j+1 ≤ m := by exact_mod_cast h'
  apply push_of_tests hu he hσ (g.positive (m-j) (by omega)) (by positivity)
    (h j hj hjm hj₀ σ hσ m hm hlag) hπ
  exact fun k hk => hc k ⟨Nat.zero_le _,hk.2.trans (Nat.mul_le_mul_left _
    (Nat.pow_le_pow_right (by decide) hm.2))⟩

end LPP.SeparationPosition
