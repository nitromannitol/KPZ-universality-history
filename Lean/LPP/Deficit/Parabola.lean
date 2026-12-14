module

public import LPP.Deficit.Walk
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Mean separation after a square number of steps, p. 97 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Deficit
open ProbabilityTheory
open scoped Classical


/-- The parabola (n+j²)c/(2m) evolves exactly by nearest-neighbor
averaging. On the boundary j=±m it stays below m c until time m².
Comparing with it avoids a fourth-moment expansion. -/
theorem parabola {c : ℝ} (hc : 0 ≤ c) {m : ℕ} (hm : 0 < m) (F : ℕ → ℤ → ℝ)
    (hb : ∀ n (j : ℤ), |(j:ℝ)| * c ≤ F n j)
    (hs : ∀ n j, F n (j+1) + F n (j-1) ≤ 2*F (n+1) j) :
    m*c/2 ≤ F (m^2) 0 := by
  have hm' : 0 < (m:ℝ) := by exact_mod_cast hm
  have hi (n : ℕ) (hn : n ≤ m^2) (j : ℤ) (hl : -(m:ℤ) ≤ j) (hr : j ≤ m) :
      ((n:ℝ)+(j:ℝ)^2)*c ≤ 2*m * F n j := by
    induction n generalizing j with
    | zero =>
      have ha : |(j:ℝ)| ≤ m := abs_le.mpr ⟨by exact_mod_cast hl,by exact_mod_cast hr⟩
      have h₂ := mul_le_mul_of_nonneg_right (ha.trans (show (m:ℝ) ≤ 2*m by linarith))
        (mul_nonneg (abs_nonneg (j:ℝ)) hc)
      rw [← mul_assoc,← sq,sq_abs] at h₂
      simpa only [Nat.cast_zero,zero_add] using
        h₂.trans (mul_le_mul_of_nonneg_left (hb 0 j) (by positivity : (0:ℝ) ≤ 2*m))
    | succ n ih =>
      by_cases he : j = m ∨ j = -(m:ℤ)
      · have hh : |(j:ℝ)| = m := by
          rcases he with rfl | rfl <;> simp
        have hx := hb (n+1) j
        rw [hh] at hx
        rw [← sq_abs,hh]
        have hn' : ((n+1:ℕ):ℝ) ≤ (m:ℝ)^2 := by exact_mod_cast hn
        linarith only [mul_le_mul_of_nonneg_right hn' hc,
          mul_le_mul_of_nonneg_left hx hm'.le]
      have h₁ := ih (by omega) (j+1) (by omega) (by omega)
      have h₂ := ih (by omega) (j-1) (by omega) (by omega)
      push_cast at h₁ h₂ ⊢
      linarith only [h₁,h₂,mul_le_mul_of_nonneg_left (hs n j) hm'.le]
  have h := hi (m^2) le_rfl 0 (by omega) (by omega)
  push_cast at h
  apply le_of_mul_le_mul_left _ hm'
  linarith only [h]

theorem walk_gain {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {c : ℝ} (hc : 0 ≤ c) {m : ℕ} (hm : 0 < m)
    (S Y : ℕ → Ω → ℝ) (hs : ∀ n ω, S (n+1) ω = S n ω + Y n ω)
    (hi : ∀ n, Integrable (S n) P) (hj : ∀ n, Integrable (Y n) P)
    (hx : ∀ n, Measurable (S n)) (hy : ∀ n, Measurable (Y n))
    (hind : ∀ n, IndepFun (S n) (Y n) P)
    (he : ∀ n, (∫ ω, S n ω ∂P) = 0) (hf : ∀ n, (∫ ω, Y n ω ∂P) = 0)
    (ha : ∀ n, 2*c ≤ ∫ ω, |Y n ω| ∂P) :
    m*c/2 ≤ ∫ ω, |S (m^2) ω| ∂P := by
  let F (n : ℕ) (j : ℤ) := ∫ ω, |S n ω + j*c| ∂P
  have h₁ (n : ℕ) (j : ℤ) : |(j:ℝ)| * c ≤ F n j := by
    simpa only [abs_mul,abs_of_nonneg hc,F] using abs_shift (hi n) (he n) (j*c)
  have h₂ (n : ℕ) (j : ℤ) : F n (j+1) + F n (j-1) ≤ 2*F (n+1) j := by
    simpa only [F,hs,Int.cast_add,Int.cast_sub,Int.cast_one,add_mul,sub_mul,one_mul] using
      independent_step hc (hi n) (hj n) (hx n) (hy n) (hind n) (hf n) (ha n) (j*c)
  simpa only [F,Int.cast_zero,zero_mul,add_zero] using parabola hc hm F h₁ h₂

end LPP.Deficit
