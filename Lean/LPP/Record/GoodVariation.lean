module

public import LPP.Record.Entropy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Absorbing the variation term with the negative part of the total score, p. 80 -/

@[expose] public section
noncomputable section
open MeasureTheory
open scoped ENNReal

namespace LPP.Record

variable {A c θ M C₀ : ℝ} {q : ℕ}

/-- The score loss is charged only once, after summing over the slabs. -/
private theorem variation_add_abs_le (hA : 0 < A) (hc : 0 < c)
    (k : Fin (q+1) → ℤ) (r y : Fin q → ℝ) {X : ℝ}
    (hy : ∀ i, 0 ≤ y i) (hr : ∀ i, r i / A ≤ y i)
    (hstep : ∀ i, r i / A + c * (|(k i.succ:ℝ) - k i.castSucc| - 1) ≤ y i)
    (hs : ∑ i, y i ≤ c/2 * variation k + X) :
    variation k + (∑ i, |r i|) / A ≤
      (2/c+4) * (c*q + X + (∑ i, r i)⁻ / A) := by
  have h₁ := Finset.sum_le_sum (s := Finset.univ) (fun i _ => hstep i)
  rw [Finset.sum_add_distrib,← Finset.sum_div,← Finset.mul_sum,Finset.sum_sub_distrib,
    Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,mul_one] at h₁
  have h₂ : (∑ i, |r i|) / A ≤ 2 * (∑ i, y i) - (∑ i, r i) / A := by
    rw [Finset.sum_div,Finset.sum_div,Finset.mul_sum, ← Finset.sum_sub_distrib]
    apply Finset.sum_le_sum
    intro i _
    rw [← abs_of_pos hA, ← abs_div, abs_of_pos hA, abs_le']
    constructor <;> linarith only [hy i,hr i]
  have h₃ := div_le_div_of_nonneg_right (neg_le_negPart (∑ i, r i)) hA.le
  rw [neg_div] at h₃
  have hv : c * variation k ≤ 2 * (c*q + X + (∑ i, r i)⁻ / A) := by
    unfold variation at *
    linarith only [h₁,h₃,hs]
  rw [add_mul,div_mul_eq_mul_div]
  refine add_le_add ((le_div_iff₀' hc).mpr hv) ?_
  linarith only [hv,h₂,h₃,hs,mul_nonneg hc.le (Nat.cast_nonneg (α := ℝ) q),
    div_nonneg (negPart_nonneg (∑ i, r i)) hA.le]

/-- A uniform first moment for both the total variation and the absolute scores.
Measurability of the indices suffices, with no separate moment assumption. -/
theorem entropy_loss (hc : 0 < c) (hθ : 0 < θ) (hM : 1 ≤ M) (hC₀ : 0 < C₀) :
    ∃ C : ℝ, 0 < C ∧ ∀ {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
      [IsProbabilityMeasure P] {q : ℕ} {A : ℝ}, 0 < A →
      ∀ (Y : Fin q → ℤ → Ω → ℝ) (k : Ω → Fin (q+1) → ℤ) (r : Fin q → Ω → ℝ),
      (∀ l i, Measurable (Y l i)) → (∀ l i ω, 0 ≤ Y l i ω) →
      (∀ a : Fin q → ℤ, (∫⁻ ω, ENNReal.ofReal (Real.exp (θ * ∑ l, Y l (a l) ω)) ∂P)
        ≤ ENNReal.ofReal (M^q)) →
      Measurable k → (∀ ω, k ω 0 = 0) → (∀ l, Measurable (r l)) →
      Integrable (fun ω => (∑ l, r l ω)⁻) P →
      (∫ ω, (∑ l, r l ω)⁻ ∂P) ≤ C₀*q*A →
      (∀ᵐ ω ∂P, ∀ i, r i ω / A ≤ Y i (k ω i.castSucc) ω ∧
        r i ω / A + c * (|(k ω i.succ:ℝ) - k ω i.castSucc| - 1) ≤ Y i (k ω i.castSucc) ω) →
      Integrable (fun ω => variation (k ω) + (∑ i, |r i ω|) / A) P ∧
        (∫ ω, variation (k ω) + (∑ i, |r i ω|) / A ∂P) ≤ C*q := by
  obtain ⟨D,hD,h⟩ := entropy_bound hθ hM (half_pos hc)
  refine ⟨(2/c+4) * (c+D+C₀), by positivity, ?_⟩
  intro Ω _ P _ q A hA Y k r hY hY₀ hmgf hk hk₀ hr hi hl hstep
  obtain ⟨X,_,_,hXi,hXl,hXs⟩ := h P Y hY hmgf
  have hm : Measurable (fun ω => variation (k ω) + (∑ i, |r i ω|) / A) :=
    ((measurable_variation q).comp hk).add
      ((Finset.measurable_sum _ (fun i _ => (continuous_abs.measurable.comp (hr i)))).div_const A)
  have hg : Integrable (fun ω => (2/c+4) * (c*q + X ω + (∑ i, r i ω)⁻ / A)) P :=
    (((integrable_const _).add hXi).add (hi.div_const A)).const_mul _
  have hle : ∀ᵐ ω ∂P, variation (k ω) + (∑ i, |r i ω|) / A ≤
      (2/c+4) * (c*q + X ω + (∑ i, r i ω)⁻ / A) := by
    filter_upwards [hstep,hXs] with ω hs hx using
      variation_add_abs_le hA hc (k ω) (fun i => r i ω)
        (fun i => Y i (k ω i.castSucc) ω) (fun i => hY₀ i _ ω)
        (fun i => (hs i).1) (fun i => (hs i).2) (hx (k ω) (hk₀ ω))
  have hf : Integrable (fun ω => variation (k ω) + (∑ i, |r i ω|) / A) P := by
    apply hg.mono' hm.aestronglyMeasurable
    filter_upwards [hle] with ω hω
    rwa [Real.norm_of_nonneg (add_nonneg (variation_nonneg _)
      (div_nonneg (Finset.sum_nonneg fun _ _ => abs_nonneg _) hA.le))]
  refine ⟨hf,(integral_mono_ae hf hg hle).trans ?_⟩
  have hci : Integrable (fun ω => c*q + X ω) P := (integrable_const _).add hXi
  rw [integral_const_mul,integral_add hci (hi.div_const A),
    integral_add (integrable_const _) hXi,integral_const,probReal_univ,one_smul,integral_div,
    mul_assoc (2/c+4)]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  linarith only [hXl,(div_le_iff₀ hA).mpr hl]

end LPP.Record
