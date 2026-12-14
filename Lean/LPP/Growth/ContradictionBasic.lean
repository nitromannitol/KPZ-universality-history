module
public import LPP.Tube.JensenSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! Exponential weights for summing the block estimates on p. 66. -/

@[expose] public section
noncomputable section

open MeasureTheory Filter Set
open scoped Topology ENNReal

namespace LPP.Growth.Contradiction

abbrev mass (u : ℝ) : ℝ≥0∞ := ENNReal.ofReal (Real.exp u)

theorem mass_add (u v : ℝ) : mass (u + v) = mass u * mass v := by
  rw [mass, Real.exp_add, ENNReal.ofReal_mul (Real.exp_pos u).le]

theorem mass_mono : Monotone mass :=
  fun _ _ h => ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr h)

theorem sum_mass {δ : ℝ} (hδ : 0 < δ) : ∃ K : ℝ, 1 ≤ K ∧ ∀ u : ℝ,
    (∑' l : ℤ, mass (u - δ * |(l : ℝ)|)) ≤ mass u * ENNReal.ofReal K := by
  obtain ⟨K,hK,h⟩ := Tube.exists_tsum_exp_int hδ
  refine ⟨K,hK,fun u => le_trans ?_ (mul_le_mul_right h _)⟩
  rw [← ENNReal.tsum_mul_left]
  refine tsum_le_tsum fun l => ?_
  change mass _ ≤ mass u * mass _
  rw [← mass_add]
  exact mass_mono (by linarith)

/-- A common summable majorant for the minimum of the probability
threshold and the auxiliary truncation level. -/
theorem interpolate {β D δ : ℝ} (hβ : 0 < β) (hD : 0 < D) (hδ : 0 < δ) :
    ∃ γ : ℝ, 0 < γ ∧ ∀ q x : ℝ,
      mass (-β * q) ≤ mass (-(β/2) * q - γ * x) ∨
      mass (D * q - δ * x) ≤ mass (-(β/2) * q - γ * x) := by
  let a := β / (2 * (D + β))
  have ha : 0 < a := by unfold a; positivity
  have ha' : a ≤ 1 := by
    unfold a
    rw [div_le_iff₀ (by positivity)]
    linarith
  refine ⟨a * δ, by positivity, ?_⟩
  intro q x
  have he : -(β/2) * q - a * δ * x =
      (1 - a) * (-β * q) + a * (D * q - δ * x) := by
    unfold a
    field_simp
    ring
  rw [he]
  rcases le_total (-β * q) (D * q - δ * x) with h | h
  · exact Or.inl (mass_mono (by linarith only [mul_le_mul_of_nonneg_left h ha.le]))
  · exact Or.inr (mass_mono (by linarith only [mul_le_mul_of_nonneg_left h (sub_nonneg.mpr ha')]))

theorem quadratic_cost {C : ℝ} (hC : 0 < C) (β : ℝ) (q : ℕ) :
    mass (-((C + β) * q)) * ENNReal.ofReal C ^ q ≤ mass (-β * q) := by
  have h : ENNReal.ofReal C ^ q = mass (Real.log C * q) := by
    rw [mass, mul_comm, Real.exp_nat_mul, Real.exp_log hC, ENNReal.ofReal_pow hC.le]
  rw [h, ← mass_add]
  have hlog := (Real.log_le_sub_one_of_pos hC).trans (sub_le_self _ zero_le_one)
  exact mass_mono (by linarith only [mul_le_mul_of_nonneg_right hlog (Nat.cast_nonneg q)])

theorem mass_tendsto_zero {β : ℝ} (hβ : 0 < β) :
    Tendsto (fun q : ℕ => mass (-β * q)) atTop (𝓝 0) := by
  simpa only [mass, neg_mul, Function.comp_def, ENNReal.ofReal_zero] using
    ENNReal.tendsto_ofReal (Real.tendsto_exp_neg_atTop_nhds_zero.comp
      ((tendsto_natCast_atTop_atTop (R := ℝ)).const_mul_atTop hβ))

end LPP.Growth.Contradiction

