module

public import LPP.Directional.Scale
import Mathlib.Tactic.Linarith

/-! # First dyadic height of a prescribed width, (6.1) on p. 70 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (p n : ℝ)

theorem dyadic_pos (j : ℕ) : 0 < (2:ℤ)^j := by positivity

/-- Exponent of the first dyadic height attaining width at least `n`. -/
def exponent : ℕ :=
  sInf {j : ℕ | n ≤ (width μ p (dyadic_pos j) : ℝ)}

/-- The first dyadic height attaining width at least `n`. -/
def height : ℤ := 2 ^ exponent μ p n

theorem height_pos : 0 < height μ p n := dyadic_pos _

theorem one_le_height : 1 ≤ height μ p n := height_pos μ p n

/-- The cost at the first dyadic height, denoted by Λ in (6.1). -/
def Λ : ℝ := costScale μ p (height_pos μ p n)

variable {μ p n}

theorem exponent_le {j : ℕ} (h : n ≤ (width μ p (dyadic_pos j) : ℝ)) :
    exponent μ p n ≤ j :=
  Nat.sInf_le (s := {k : ℕ | n ≤ (width μ p (dyadic_pos k) : ℝ)}) h

theorem width_lt_of_lt_exponent {j : ℕ} (h : j < exponent μ p n) :
    (width μ p (dyadic_pos j) : ℝ) < n :=
  lt_of_not_ge fun hw => h.not_ge (exponent_le hw)

theorem height_le_of_width {j : ℕ} (h : n ≤ (width μ p (dyadic_pos j) : ℝ)) :
    height μ p n ≤ (2:ℤ)^j :=
  pow_le_pow_right₀ (by norm_num) (exponent_le h)

variable (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)

include hμ hp

theorem Λ_pos (n : ℝ) : 0 < Λ μ p n := costScale_pos hμ hp _

theorem le_width_height (n : ℝ) : n ≤ (width μ p (height_pos μ p n) : ℝ) := by
  obtain ⟨c,_,hc,_,hw⟩ := Directional.scale_estimates hμ hp (le_refl p)
  obtain ⟨j,hj⟩ := pow_unbounded_of_one_lt ((n/c)^2) (by norm_num : (1:ℝ) < 2)
  refine Nat.sInf_mem (s := {k : ℕ | n ≤ (width μ p (dyadic_pos k) : ℝ)})
    ⟨j,?_⟩
  refine le_trans ?_ (hw p ⟨le_rfl,le_rfl⟩ (dyadic_pos j)).2
  rw [mul_comm, ← div_le_iff₀ hc]
  apply Real.le_sqrt_of_sq_le
  push_cast
  exact hj.le

theorem height_mono : Monotone (height μ p) :=
  fun _ N h => height_le_of_width (j := exponent μ p N) (h.trans (le_width_height hμ hp N))

end LPP.Slab
