module

public import LPP.ConnectionScale.Tests
public import LPP.Slab.RecordLarge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Choosing the number of connections and transferring the record, p. 106 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ConnectionScale
open Slab LowerTail RewardScale

variable {K Q N : ℝ} {H h T : ℤ}

/-- A duration comparable to T/N is comparable to H, and the ratio T/h
is comparable to N. These conclusions use only N ≤ T/H ≤ N+1. -/
theorem duration (hK : 1 ≤ K) (hT : 0 < T) (hH : 0 < H) (hh : 0 < h)
    (hN : 1 ≤ N) (hn : 3*K ≤ N) (hf : N ≤ (T:ℝ)/H) (hf' : (T:ℝ)/H ≤ N+1)
    (hl : (T:ℝ)/(K*N) ≤ h) (hu : (h:ℝ) ≤ K*T/N) :
    (H:ℝ) ≤ K*h ∧ (h:ℝ) ≤ 2*K*H ∧ h ≤ T ∧
    (T:ℝ)/h ≤ K*N ∧ N/K ≤ (T:ℝ)/h ∧ (T:ℝ)/h ≤ N^2/3 := by
  have hk := zero_lt_one.trans_le hK
  have hn' := zero_lt_one.trans_le hN
  have ht : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hh' : 0 < (h:ℝ) := Int.cast_pos.mpr hh
  have h₁ := (le_div_iff₀ hH').mp hf
  have h₂ := (div_le_iff₀ hH').mp hf'
  have h₃ := (div_le_iff₀ (by positivity)).mp hl
  have h₄ := (le_div_iff₀ hn').mp hu
  have hr := (div_le_iff₀' hh').mpr h₃
  refine ⟨?_,?_,?_,hr,?_,hr.trans ?_⟩
  · exact le_of_mul_le_mul_left
      (h₁.trans (h₃.trans_eq (by ring))) hn'
  · apply le_of_mul_le_mul_right _ hn'
    have h₂' : (T:ℝ) ≤ 2*N*H := h₂.trans (mul_le_mul_of_nonneg_right
      (by linarith only [hN]) hH'.le)
    exact h₄.trans ((mul_le_mul_of_nonneg_left h₂' hk.le).trans_eq (by ring))
  · have h' : (h:ℝ) ≤ T := hu.trans ((div_le_iff₀' hn').mpr
      (mul_le_mul_of_nonneg_right (by linarith only [hn,hK]) ht.le))
    exact_mod_cast h'
  · rw [div_le_div_iff₀ hk hh']
    linarith only [h₄]
  · linarith only [mul_le_mul_of_nonneg_right hn hn'.le]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B₀ : ℝ}

theorem height (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B₀) (hK : 1 ≤ K) :
    ∃ B' P : ℝ, 1 ≤ B' ∧ 0 < P ∧
      ∀ Q : ℝ, 3*K ≤ Q-1 → ∀ H₀ : ℤ, 0 < H₀ → ∃ T₀ : ℤ, 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B₀ →
      ∃ (H : ℤ) (hH : 0 < H) (N : ℕ), IsRecord μ p hH (α/2) B' ∧
        N = ⌊(T:ℝ)/H⌋₊ ∧ Q-1 ≤ (N:ℝ) ∧ (N:ℝ) ≤ 2*Q^P ∧ 2 ≤ N ∧
        ∀ {h : ℤ} (hh : 0 < h), (T:ℝ)/(K*N) ≤ h → (h:ℝ) ≤ K*T/N →
          H₀ ≤ h ∧ 2 ≤ h ∧ h ≤ T ∧ IsRecord μ p hh (α/2) B' ∧
          (T:ℝ)/h ≤ K*N ∧ (N:ℝ)/K ≤ (T:ℝ)/h ∧ (T:ℝ)/h ≤ (N:ℝ)^2/3 := by
  obtain ⟨B₁,P,hB₁,hP,h⟩ := short_record hμ hp₀ hI hα hB
  obtain ⟨B',hB',hr⟩ := record_comparable hμ hp₀ hI (half_pos hα.1).le hB₁ (2*K)
  refine ⟨B',P,hB',hP,?_⟩
  intro Q hQ H₀ hH₀
  have hK' := zero_lt_one.trans_le hK
  let m := max H₀ 2
  have hm : 0 < m := hH₀.trans_le (le_max_left ..)
  have hm' : 0 < (m:ℝ) := Int.cast_pos.mpr hm
  obtain ⟨T₀,hT₀,ht⟩ := h Q (by linarith only [hQ,hK]) ⌈K*(m:ℝ)⌉
    (Int.ceil_pos.mpr (by positivity))
  refine ⟨T₀,hT₀,?_⟩
  intro p hp T hT ht₀ hrec
  obtain ⟨H,hH,hg,_,hHrec,_,_,hl,hu,_⟩ := ht p hp hT ht₀ hrec
  let N := ⌊(T:ℝ)/H⌋₊
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hf : (N:ℝ) ≤ (T:ℝ)/H := Nat.floor_le (by positivity)
  have hf' : (T:ℝ)/H ≤ (N:ℝ)+1 := (Nat.lt_floor_add_one _).le
  have hN : Q-1 ≤ (N:ℝ) := by linarith only [hl,hf']
  have hN' : 2 ≤ (N:ℝ) := by linarith only [hN,hQ,hK]
  have hhc : (H:ℝ) ≤ 2*K*H := le_mul_of_one_le_left hH'.le (by linarith only [hK])
  refine ⟨H,hH,N,hr p hp hH hH hHrec hhc hhc,rfl,hN,hf.trans hu,
    by exact_mod_cast hN',?_⟩
  intro h hh h₁ h₂
  obtain ⟨h₃,h₄,h₅,h₆,h₇,h₈⟩ := duration hK hT hH hh (one_le_two.trans hN')
    (hQ.trans hN) hf hf' h₁ h₂
  have hm₁ : m ≤ h := by
    exact_mod_cast le_of_mul_le_mul_left ((Int.ceil_le.mp hg).trans h₃) hK'
  have h₃' := h₃.trans (mul_le_mul_of_nonneg_right
    (show K ≤ 2*K by linarith only [hK]) (Int.cast_pos.mpr hh).le)
  exact ⟨(le_max_left ..).trans hm₁,(le_max_right ..).trans hm₁,h₅,
    hr p hp hH hh hHrec h₄ h₃',h₆,h₇,h₈⟩

end LPP.ConnectionScale
