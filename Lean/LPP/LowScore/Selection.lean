module

public import LPP.LowScore.Count
public import LPP.Frequency.Index
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Choosing the record height and the number of short slabs, p. 92 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
namespace LPP.LowScore
open Layer LowerTail Slab Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B ε X : ℝ} {H₀ : ℤ}

/-- All costs of the selection and both dimensions of the cover are
polynomial in R. The record constant at the selected height is fixed in
advance so that its (6.9) threshold can be used as H₀. -/
theorem select_stack (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hε : ε ∈ Ioc (0:ℝ) 1) (hX : 0 < X) (hH₀ : 0 < H₀) :
    ∃ C P : ℝ, 1 ≤ C ∧ 1 ≤ P ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ R : ℝ, 2 ≤ R → C*R^P ≤ (T:ℝ) →
      ∃ (l q : ℕ), l ∈ records μ p (α/2) ∧ H₀ ≤ (2:ℤ)^l ∧
        (q:ℝ) ≤ C*R^P ∧ (width μ p hT:ℝ) ≤ C*R^P * width μ p (dyadic_pos l) ∧
        (q:ℝ)*(2:ℝ)^l ≤ ε*((T:ℝ)/R) ∧
        (4*X+1)*R*costScale μ p hT + 1 ≤ (q:ℝ)*costScale μ p (dyadic_pos l) := by
  obtain ⟨κ,c,_,hκ,hc,_,hpw⟩ := record_height_power hμ hp₀ hI hα hB
  obtain ⟨P₀,_,hsel⟩ := select_height hμ hp₀ hI hα hB
  have h₀ : (1:ℝ) ≤ H₀ := by exact_mod_cast (show 1 ≤ H₀ from hH₀)
  have hk : κ ∈ Ioc (0:ℝ) 1 := ⟨hκ.1,by linarith only [hκ.2]⟩
  obtain ⟨C,P,hC,hP,hpow⟩ := direction_power hε.1 h₀ hk ((4*X+1+1/weightSpread μ)/c) P₀
  refine ⟨C,P,hC,hP,?_⟩
  intro p hp T hT hrec R hR ht
  have hp' := hp₀.trans_le hp.1
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  obtain ⟨L,hL,h₁,h₂,h₃⟩ := hpow R hR
  have hL₁ : 1 ≤ L := by linarith
  have hL' := zero_lt_one.trans_le hL₁
  have hs := (le_mul_of_one_le_left (by positivity : 0 ≤ 2*L^P₀) h₀).trans h₃
  obtain ⟨l,hl,hlo,hhi,hw⟩ := hsel p hp hT hrec L hL (hs.trans ht)
  have hh : (0:ℝ) < 2^l := by positivity
  have het : (2:ℤ)^l ≤ T := by
    exact_mod_cast hhi.trans (div_le_self hT'.le hL₁)
  have hr : L ≤ (T:ℝ)/2^l := (le_div_iff₀' hh).mpr ((le_div_iff₀ hL').mp hhi)
  have h₄ : (T:ℝ)/2^l ≤ C*R^P := by
    refine le_trans ?_ hs
    rw [div_le_iff₀' hh]
    exact (div_le_iff₀ (by positivity)).mp hlo
  have hn : (H₀:ℝ) ≤ 2^l :=
    ((le_div_iff₀ (by positivity)).mpr (h₃.trans ht)).trans hlo
  have hcost : c*((2:ℝ)^l/T)^(1-κ) ≤ costScale μ p (dyadic_pos l)/costScale μ p hT := by
    simpa only [Int.cast_pow,Int.cast_ofNat] using
      (hpw p hp (dyadic_pos l) hT het hrec).1.trans (min_le_right ..)
  obtain ⟨q,hq,hfit,hloss⟩ := slab_count hT' hh hε (one_le_two.trans hR) hκ.1 hc hX
    (weightSpread_pos hμ) (costScale_lower hμ hp' hT).2 hr h₁ h₂ hL' hcost
  refine ⟨l,q,hl,by exact_mod_cast hn,hq.trans h₄,?_,hfit,hloss⟩
  have hw' : (width μ p hT:ℝ)/T ≤ (width μ p (dyadic_pos l):ℝ)/2^l :=
    (le_mul_of_one_le_left (by positivity) hL₁).trans hw
  refine le_trans ?_ (mul_le_mul_of_nonneg_right h₄ (Nat.cast_nonneg _))
  rw [div_le_div_iff₀ hT' hh] at hw'
  rw [div_mul_eq_mul_div,le_div_iff₀ hh]
  exact hw'.trans_eq (mul_comm ..)

end LPP.LowScore
