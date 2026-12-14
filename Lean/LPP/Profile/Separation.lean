module

public import LPP.Profile.SeparationRoute
import Mathlib.Tactic.Linarith

/-!
# Comparison of output increments by separation of origins, p. 57

Tracing two maximizing paths backwards preserves the order of their
current sites until they meet. At their meeting point the two backward
portions can be interchanged. The induction below makes this exchange
using the update recursion, including tied predecessors.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.Profile

private theorem exists_predecessor (w : ℕ → Row) (n : ℕ) (h : Row) (j : ℤ) :
    ∃ k : ℤ, j - 1 ≤ k ∧ k ≤ j ∧
      ancestor w (n + 1) h j = ancestor w n h k ∧
      Qs w (n + 1) h j = w n j + Qs w n h k ∧
      ∀ g : Row, w n j + Qs w n g k ≤ Qs w (n + 1) g j := by
  rw [ancestor_succ, Qs_succ, update]
  split
  · rename_i hle
    refine ⟨j - 1, le_rfl, by omega, rfl, by rw [max_eq_left hle], ?_⟩
    exact fun _ => add_le_add le_rfl (le_max_left ..)
  · rename_i hlt
    refine ⟨j, by omega, le_rfl, rfl, by rw [max_eq_right (le_of_not_ge hlt)], ?_⟩
    exact fun _ => add_le_add le_rfl (le_max_right ..)

theorem Qs_sub_le_of_ancestor {w : ℕ → Row} {n : ℕ} {h g : Row} {i j : ℤ}
    (hij : i ≤ j) (ho : ancestor w n h j ≤ ancestor w n g i) :
    Qs w n h j - Qs w n h i ≤ Qs w n g j - Qs w n g i := by
  induction n generalizing i j with
  | zero =>
    have hji : j ≤ i := ho
    simp [hij.antisymm hji]
  | succ n ih =>
    rcases hij.eq_or_lt with rfl | hij
    · simp
    obtain ⟨k, hk, _, he, hq, hb⟩ := exists_predecessor w n h j
    obtain ⟨l, _, hl, he', hq', hb'⟩ := exists_predecessor w n g i
    rw [he, he'] at ho
    have hkl := ih (show l ≤ k by omega) ho
    linarith only [hkl, hq, hq', hb g, hb' h]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {C : ℝ}

/-- Uniform comparison for two slopes at least `n^(-1/12)` apart. Choosing
either adjacent pair of the three slopes gives the two gradient bounds. -/
theorem gradient_comparison (hμ : ConditionB μ) (e₀ e₁ : ℝ) (hC : 0 ≤ C) :
    ∀ᶠ n : ℕ in atTop, ∀ e ∈ Icc e₀ e₁, ∀ e' ∈ Icc e₀ e₁,
      e + (n : ℝ) ^ (-1 / 12 : ℝ) ≤ e' →
      ∀ (w : ℕ → Row) (h g : Row) (i : ℤ),
        RouteBounds μ C e w n h (i + 1) → RouteBounds μ C e' w n g i →
        Qs w n h (i + 1) - Qs w n h i ≤ Qs w n g (i + 1) - Qs w n g i := by
  obtain ⟨c, hc, he⟩ := ancestor_separation hμ e₀ e₁ hC
  filter_upwards [he] with n hn
  intro e h₁ e' h₂ hd w h g i hh hg
  have ho := hn e h₁ e' h₂ hd w h g (i + 1) i le_rfl hh hg
  apply Qs_sub_le_of_ancestor (by omega)
  have hle : (0 : ℝ) ≤ ((ancestor w n g i - ancestor w n h (i + 1) : ℤ) : ℝ) :=
    le_trans (by positivity) ho
  exact sub_nonneg.mp (by exact_mod_cast hle)

/-- Three-slope comparison at the common weight array, uniform in the
middle slope and in all middle inputs satisfying the same bounds. -/
theorem gradient_sandwich (hμ : ConditionB μ) (d₀ d₁ : ℝ) (hC : 0 ≤ C) :
    ∀ᶠ n : ℕ in atTop, ∀ d ∈ Icc d₀ d₁,
      ∀ (w : ℕ → Row) (lo h up : Row) (i : ℤ),
        RouteBounds μ C (d - (n : ℝ) ^ (-1 / 12 : ℝ)) w n lo (i + 1) →
        RouteBounds μ C d w n h i → RouteBounds μ C d w n h (i + 1) →
        RouteBounds μ C (d + (n : ℝ) ^ (-1 / 12 : ℝ)) w n up i →
        Qs w n h (i + 1) - Qs w n h i ∈
          Icc (Qs w n lo (i + 1) - Qs w n lo i) (Qs w n up (i + 1) - Qs w n up i) := by
  filter_upwards [gradient_comparison hμ (d₀ - 1) (d₁ + 1) hC,
    eventually_ge_atTop (1 : ℕ)] with n hn hn1
  intro d hd w lo h up i hL hl hr hR
  let ε := (n : ℝ) ^ (-1 / 12 : ℝ)
  have hε : ε ≤ 1 := Real.rpow_le_one_of_one_le_of_nonpos
    (by exact_mod_cast hn1) (by norm_num)
  have hε' : 0 ≤ ε := Real.rpow_nonneg (Nat.cast_nonneg _) _
  have h₁ : d - ε ∈ Icc (d₀ - 1) (d₁ + 1) := by
    constructor <;> linarith only [hε, hε', hd.1, hd.2]
  have h₂ : d ∈ Icc (d₀ - 1) (d₁ + 1) := by
    constructor <;> linarith only [hd.1, hd.2]
  have h₃ : d + ε ∈ Icc (d₀ - 1) (d₁ + 1) := by
    constructor <;> linarith only [hε, hε', hd.1, hd.2]
  exact ⟨hn _ h₁ _ h₂ (sub_add_cancel d ε).le w lo h i hL hl,
    hn _ h₂ _ h₃ le_rfl w h up i hr hR⟩

end LPP.Profile
