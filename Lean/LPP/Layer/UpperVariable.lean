module

public import LPP.Layer.Upper
public import LPP.Layer.Multiplier
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # One random multiplier for all paths and both endpoints, (7.1), p. 88 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open Directional Shape Contact LowerTail Slab Growth Frequency
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ}

theorem Upper.mono {T s : ℤ} {hT : 0 < T} {ω : Site → ℝ} {c₀ θ d X Y : ℝ}
    (h : Upper μ p hT s c₀ θ d X ω) (hXY : X ≤ Y) : Upper μ p hT s c₀ θ d Y ω := by
  intro a b π hs hb hab y hy
  have hh : 0 < ((layer b-layer a:ℤ):ℝ) := Int.cast_pos.mpr (sub_pos.mpr hab)
  have hl (t : ℝ) : 0 ≤ Real.log (2+|t|) := Real.log_nonneg (by linarith [abs_nonneg t])
  exact (h π hs hb hab y hy).trans
    (sub_le_sub (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hXY
      (by positivity)) (hl _)) le_rfl)

theorem upper_variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ d D c : ℝ, 0 < θ ∧ 0 < d ∧ 0 < D ∧ 0 < c ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ (s : ℤ) (c₀ : ℝ), ∃ X : (Site → ℝ) → ℝ,
        Measurable X ∧ (∀ ω, 1 ≤ X ω) ∧
        (∀ᵐ ω ∂iid μ, Upper μ p hT s c₀ θ d (X ω) ω) ∧
        ∀ z : ℝ, 0 ≤ z → (iid μ).real {ω | z < X ω} ≤ D*Real.exp (-c*z) := by
  obtain ⟨θ,d,K,M,hθ,hd,_,hM,h⟩ := upper_tail hμ hp₀ hI hα hB
  have hc : 0 < Real.log 2 := Real.log_pos (by norm_num)
  refine ⟨θ,d,max M (Real.exp (Real.log 2)),Real.log 2 / (2*max 1 K),
    hθ,hd,by positivity,by positivity,?_⟩
  intro p hp T hT hr s c₀
  simpa only [Real.rpow_one] using
    multiplier (K:=K) (iid μ) (Upper μ p hT s c₀ θ d) hM hc zero_lt_one
      (fun _ _ _ he hh => hh.mono he) (by simpa only [Real.rpow_one] using h p hp hT hr s c₀)

end LPP.Layer
