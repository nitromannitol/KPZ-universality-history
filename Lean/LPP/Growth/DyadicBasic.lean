module
public import LPP.Growth.Power
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! Dyadic heights for a sequence witnessing nearly linear growth, p. 67. -/

@[expose] public section
noncomputable section

open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Growth
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

/-- A label and base height at each dyadic square where the running
maximum comes within one base unit of linear growth. -/
structure DyadicFamily (μ : Measure ℝ) [IsProbabilityMeasure μ] (p₀ p₁ : ℝ) where
  p : ℕ → ℝ
  a : ℕ → ℤ
  ha : ∀ n, 0 < a n
  hp : ∀ n, p n ∈ Icc p₀ p₁
  h : ∀ n, ((powerFactor n : ℝ)^2 - 1) * maxScale μ (p n) (ha n) <
    maxScale μ (p n) (mul_pos (powerFactor_sq_pos n) (ha n))

namespace DyadicFamily

variable (d : DyadicFamily μ p₀ p₁)

def of_not_contraction (hc : ¬ HeightContraction μ p₀ p₁) : DyadicFamily μ p₀ p₁ :=
  Classical.choice (by
    obtain ⟨p,a,ha,hp,h⟩ := power_counterexample hc
    exact ⟨⟨p,a,ha,hp,h⟩⟩)

def m (n : ℕ) : ℤ := (powerFactor n : ℤ) * d.a n

def D (n : ℕ) : ℝ := (powerFactor n : ℝ) * maxScale μ (d.p n) (d.ha n)

/-- Truncation of the exponent at zero makes every height a positive
multiple of the base height, even at the first few indices. -/
def height (j L n : ℕ) : ℤ :=
  ((L * 2 ^ (n + 1 - j) : ℕ) : ℤ) * d.a n

theorem m_pos (n : ℕ) : 0 < d.m n :=
  mul_pos (Int.natCast_pos.mpr (powerFactor_pos n)) (d.ha n)

theorem D_pos (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀) (n : ℕ) : 0 < d.D n :=
  mul_pos (Nat.cast_pos.mpr (powerFactor_pos n))
    (maxScale_pos hμ (hp₀.trans_le (d.hp n).1) (d.ha n))

theorem height_pos (j : ℕ) {L : ℕ} (hL : 0 < L) (n : ℕ) : 0 < d.height j L n :=
  mul_pos (Int.natCast_pos.mpr (by positivity)) (d.ha n)

@[simp] theorem height_zero (n : ℕ) : d.height 0 1 n = d.m n := by
  simp [height, m, powerFactor]

theorem height_mul (j L R n : ℕ) :
    (L : ℤ) * d.height j R n = d.height j (L * R) n := by
  simp [height, mul_assoc]

theorem height_add (j L R n : ℕ) :
    d.height j (L + R) n = d.height j L n + d.height j R n := by
  simp [height, add_mul]

theorem height_div (j L i : ℕ) :
    ∀ᶠ n in atTop, (2 : ℤ)^i * d.height (j+i) L n = d.height j L n := by
  filter_upwards [eventually_ge_atTop (j+i)] with n hn
  have he : (2 : ℤ) ^ i * 2 ^ (n + 1 - (j + i)) = 2 ^ (n + 1 - j) := by
    rw [← pow_add, show i + (n + 1 - (j+i)) = n + 1 - j by omega]
  simp only [height, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat]
  rw [← mul_assoc, mul_left_comm, he]

theorem height_eq (j L : ℕ) :
    ∀ᶠ n in atTop, (2 : ℤ)^j * d.height j L n = L * d.m n := by
  filter_upwards [d.height_div 0 L j] with n hn
  simpa only [zero_add, ← d.height_zero n, d.height_mul 0 L 1 n, mul_one] using hn

theorem height_factor (j L : ℕ) :
    ∀ᶠ n in atTop, ((L * 2 ^ (n + 1 - j) : ℕ) : ℝ) =
      ((L : ℝ) / 2 ^ j) * powerFactor n := by
  filter_upwards [eventually_ge_atTop j] with n hn
  have he : (2 : ℝ) ^ j * 2 ^ (n + 1 - j) = 2 ^ (n + 1) := by
    rw [← pow_add, Nat.add_sub_of_le (by omega)]
  simp only [powerFactor, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat]
  rw [← he]
  field_simp

end DyadicFamily

end LPP.Growth

