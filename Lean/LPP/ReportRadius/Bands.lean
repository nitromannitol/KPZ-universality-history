module

public import LPP.ReportRadius.Choice
public import LPP.LowerTail.ScaleBounds
public import LPP.Growth.Width
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Radii, widths and continuation units on the dyadic band -/

@[expose] public section
noncomputable section
open Set MeasureTheory Real Filter

namespace LPP.ReportRadius
open Frequency Slab LowerTail ReportGrid

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α γ ζ : ℝ}
  {M N L : ℕ} {P Q : Finset ℕ} {r : ℕ → ℕ}

theorem actual_band (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hle : ∀ i, i+1 < M → 8*width μ p (dyadic_pos (r (i+1))) ≤ width μ p (dyadic_pos (r i))) :
    Band (W μ p ∘ r) M where
  one i _ := by
    have h : 1 ≤ width μ p (dyadic_pos (r i)) := widthAt_pos hμ hp le_rfl
    simp only [Function.comp_apply,W]
    exact_mod_cast h
  step i hi := by
    simp only [Function.comp_apply,W]
    exact_mod_cast hle i hi

theorem time_band (h : Bands μ p α γ ζ N L P Q)
    (hL : 3 ≤ L) (hr : ∀ i < M, r i ∈ P) (hs : ∀ i, i+1 < M → r (i+1) < r i) :
    Band (fun i => (2:ℝ)^(r i)) M where
  one _ _ := one_le_pow₀ (by norm_num)
  step i hi := by
    have hh := h.gap _ (Finset.mem_union_left _ (hr (i+1) hi))
      _ (Finset.mem_union_left _ (hr i (by omega))) (hs i hi)
    rw [show (8:ℝ) = 2^3 by norm_num,← pow_add]
    exact pow_le_pow_right₀ (by norm_num) (by omega)

theorem width_log (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hγ : 0 < γ) :
    ∃ U : ℝ, 0 < U ∧ ∀ p ∈ Icc p₀ p₁, ∀ {j N : ℕ}, 1 ≤ N →
      (j:ℝ) ≤ 9*γ/20*N → log (W μ p j) ≤ U*N := by
  obtain ⟨_,D,_,hD,hd⟩ := scale_bounds hμ hp₀ hI
  refine ⟨D+γ,by positivity,?_⟩
  intro p hp j N hN hj
  have hw := (hd p hp (dyadic_pos j) (dyadic_pos j) le_rfl).2.2.2.1
  have hw' : W μ p j ≤ D*(2:ℝ)^j := by
    simpa only [W,Int.cast_pow,Int.cast_ofNat] using hw
  apply (log_le_log (W_pos hμ (hp₀.trans_le hp.1) j) hw').trans
  rw [log_mul hD.ne' (by positivity),log_pow]
  have hj' : j * log 2 ≤ (j:ℝ) := by
    apply mul_le_of_le_one_right (by positivity)
    linarith only [log_le_sub_one_of_pos (by norm_num : (0:ℝ) < 2)]
  have hN' : 1 ≤ (N:ℝ) := by exact_mod_cast hN
  linarith only [log_le_sub_one_of_pos hD,hj',hj,
    le_mul_of_one_le_right hD.le hN',mul_nonneg hγ.le (Nat.cast_nonneg N)]

theorem principal_choice (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hγ : 0 < γ) {a ξ : ℝ} (ha : 0 < a) (hξ : 0 < ξ)
    (j : ℕ) (D₀ : ℝ) :
    ∃ D : ℝ, max D₀ (8^j) ≤ D ∧ 1 < D ∧ ∀ᶠ N : ℕ in atTop, ∀ p ∈ Icc p₀ p₁,
      ∀ {L : ℕ} {P Q : Finset ℕ} {α ζ : ℝ}, Bands μ p α γ ζ N L P Q →
      a*N ≤ (P.card:ℝ) → ∀ {r : ℕ → ℕ}, (∀ i < P.card, r i ∈ P) →
      Band (W μ p ∘ r) P.card →
      ((discarded (W μ p ∘ r) j D P.card).card:ℝ) ≤ ξ*P.card := by
  obtain ⟨U,hU,hu⟩ := width_log hμ hp₀ hI hγ
  obtain ⟨D,hD,hD',ht⟩ := choose_radius hξ ha hU j D₀
  refine ⟨D,hD,hD',?_⟩
  filter_upwards [ht,eventually_ge_atTop 1] with N hn hN p hp L P Q α ζ h hm r hr hw
  exact hn hw hm fun i hi => hu p hp hN (h.high _ (hr i hi)).2

/-- At a retained principal level the earlier cost bound is converted
to current units with a constant chosen before either radius cutoff. -/
theorem cost_units (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) :
    ∃ C β : ℝ, 0 < C ∧ β ∈ Ioo (1/2:ℝ) 1 ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {M i j : ℕ} {D : ℝ} {r : ℕ → ℕ}, i < M →
      i ∉ discarded (W μ p ∘ r) j D M → r i ≤ r (i-j) →
      F μ p (r (i-j)) / F μ p (r i) ≤ C * (radius (W μ p ∘ r) j D i)^β := by
  obtain ⟨C,β,hC,hβ,h⟩ := Growth.width_power hμ hp₀ hI
  refine ⟨C,β,hC,hβ,?_⟩
  intro p hp M i j D r hi he hr
  rw [(retained hi he).2.2,div_le_iff₀ (F_pos hμ (hp₀.trans_le hp.1) (r i))]
  exact h p hp (dyadic_pos (r i)) (dyadic_pos (r (i-j))) (pow_le_pow_right₀ (by norm_num) hr)

end LPP.ReportRadius
