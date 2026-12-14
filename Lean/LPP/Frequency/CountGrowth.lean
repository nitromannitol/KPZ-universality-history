module

public import LPP.Frequency.CountBasic
public import LPP.Frequency.Ratio
public import LPP.Frequency.Gap
public import LPP.Frequency.GapLog
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Growth of the logarithmic maximum between two indices, p. 83 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Frequency
open LowerTail Slab Real
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ a : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
include hμ hp₀ hI

/-- The loss from the last record is logarithmic in the upper endpoint. -/
theorem width_log_growth (ha : a ∈ Ioo (0:ℝ) (1/3)) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ m n : ℕ, m ≤ n →
      c*((n:ℝ)-m) - C * log (2+(n:ℝ)) ≤ log (Wbar μ p n) - log (Wbar μ p m) := by
  obtain ⟨β,hβ,h⟩ := ratio_bounds hμ hp₀ hI
  obtain ⟨A,hA,hu⟩ := h a ⟨ha.1,by linarith only [ha.2]⟩
  obtain ⟨D,hD,hd⟩ := gap_log hμ hp₀ hI ha
  obtain ⟨K,hK,hk⟩ := Wbar_le hμ hp₀ hI
  have hk0 : 0 < K := zero_lt_one.trans_le hK
  have hb : 0 < β := by linarith only [hβ.1]
  have h₂ : 0 < log 2 := log_pos (by norm_num)
  have ha0 := ha.1
  refine ⟨log 2/(1+2*β), |log (K*A)| / log 2 + 2*a*D*log 2, by positivity,
    by positivity, ?_⟩
  intro p hp m n hmn
  have hp' := hp₀.trans_le hp.1
  have hm := Wbar_pos hμ hp' m
  have hn := Wbar_pos hμ hp' n
  have hs := W_pos hμ hp' n
  have ht := W_pos hμ hp' m
  have hw : Wbar μ p m / Wbar μ p n ≤ K*A * (2:ℝ)^
      (-(1/(1+2*β))*((n:ℝ)-m) + 2*a*gap μ p a m) := by
    refine (div_le_div₀ (mul_pos hk0 ht).le (hk p hp m) hs (W_le_Wbar μ p n)).trans ?_
    rw [mul_div_assoc,mul_assoc K A]
    exact mul_le_mul_of_nonneg_left (hu p hp m n hmn).1 hk0.le
  have hl := log_le_log (div_pos hm hn) hw
  rw [log_div hm.ne' hn.ne',log_mul (by positivity) (by positivity),
    log_rpow (by norm_num : (0:ℝ)<2)] at hl
  have hg := (hd p hp m).trans (mul_le_mul_of_nonneg_left
    (log_two_add_index_mono hmn) hD.le)
  have hx := mul_le_mul_of_nonneg_left hg (show 0 ≤ 2*a*log 2 by positivity)
  have ht₀ := const_le_log_index (log (K*A)) n
  simp only [div_eq_mul_inv,one_mul] at hl ht₀ ⊢
  linarith only [hl,hx,ht₀]

theorem running_lower (ha : a ∈ Ioo (0:ℝ) (1/3)) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ m n : ℕ, m ≤ n →
      c*((n:ℝ)-m) - C * log (2+(n:ℝ)) ≤ runningLog μ p a n - runningLog μ p a m := by
  obtain ⟨c,C,hc,hC,hw⟩ := width_log_growth hμ hp₀ hI ha
  obtain ⟨L,hL,hl⟩ := running_log hμ hp₀ hI ha
  have h : 0 < 1/2-a := by linarith only [ha.2]
  refine ⟨(1/2-a)*c,(1/2-a)*C+2*L,by positivity,by positivity,?_⟩
  intro p hp m n hmn
  have hm := (abs_le.mp (hl p hp m)).2.trans
    (mul_le_mul_of_nonneg_left (log_two_add_index_mono hmn) hL.le)
  have hn := (abs_le.mp (hl p hp n)).1
  unfold runningLog
  linarith only [hm,hn,mul_le_mul_of_nonneg_left (hw p hp m n hmn) h.le]

end LPP.Frequency
