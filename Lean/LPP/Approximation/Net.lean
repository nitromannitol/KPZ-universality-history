module

public import LPP.Approximation.Count
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A polynomial net of recorded paths from no alternation, pp. 99–100 -/

@[expose] public section
noncomputable section

namespace LPP.Approximation

variable {D c : ℝ}

private theorem test_count (hD : 0 < D) (hc : 0 < c)
    {M N : ℕ} (hM : 0 < M) (hN : N = ⌈4*D/(c/M)⌉₊+2) (P : ℕ) :
    ((P:ℝ)+2)*(((M:ℝ)+1)*N)^(P+1) ≤
      (((P:ℝ)+2)*(2*(4*D/c+3))^(P+1))*(M:ℝ)^(2*(P+1)) := by
  have hm : (1:ℝ) ≤ M := by exact_mod_cast hM
  have hu : (N:ℝ) ≤ (4*D/c+3)*M := by
    rw [hN,Nat.cast_add,Nat.cast_ofNat,div_div_eq_mul_div,mul_div_right_comm]
    linarith only [hm,Nat.ceil_lt_add_one (by positivity : 0 ≤ 4*D/c*M)]
  rw [pow_mul, mul_assoc ((P:ℝ)+2),← mul_pow]
  refine mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) ?_ _) (by positivity)
  exact (mul_le_mul (show (M:ℝ)+1 ≤ 2*M by linarith) hu (by positivity)
    (by positivity)).trans_eq (by ring)

/-- The margin r is chosen before the family F, depending only on the
number of cuts and the two fixed scales. -/
theorem net (hD : 0 < D) (hc : 0 < c) (P : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ M : ℕ, 0 < M → ∃ r : ℝ, 0 < r ∧
      ∀ F : Finset (Fin (M+1) → ℝ), (∀ f ∈ F, ∀ i, |f i| ≤ D) →
        (∀ f ∈ F, ∀ g ∈ F, ∀ J : Fin (P+2) → Fin (M+1), StrictMono J →
          (∀ i, r ≤ |f (J i) - g (J i)|) →
          (∀ i : Fin (P+1), (f (J i.castSucc) - g (J i.castSucc)) *
            (f (J i.succ) - g (J i.succ)) < 0) → False) →
        ∃ S ⊆ F, (S.card:ℝ) ≤ C*(M:ℝ)^(2*(P+1)) ∧
          ∀ f ∈ F, ∃ g ∈ S, ∀ i, |f i - g i| ≤ c/M := by
  refine ⟨((P:ℝ)+2)*(2*(4*D/c+3))^(P+1),by positivity,?_⟩
  intro M hM
  let a : ℝ := c/M
  let N := ⌈4*D/a⌉₊ + 2
  have ha : 0 < a := by unfold a; positivity
  have hN : 4*D/a+1 < N := by
    unfold N
    rw [Nat.cast_add,Nat.cast_ofNat]
    linarith only [Nat.le_ceil (4*D/a)]
  obtain ⟨r,hr,hm⟩ := threshold_margin ha hN (Fin (M+1))
  refine ⟨r,hr,?_⟩
  intro F hF halt
  obtain ⟨S,hs,hsep,hcover⟩ := packing ha F
  obtain ⟨t,ht,ht'⟩ := hm S hsep (fun f hf => hF f (hs hf))
  refine ⟨S,hs,?_,hcover⟩
  have hdim := dimension_le (P := P) hr ht' fun f hf g hg => halt f (hs hf) g (hs hg)
  have hs' := code_count (show 0 < N by unfold N; omega) ht hdim
  refine le_trans ?_ (test_count hD hc hM (N := N) rfl P)
  exact_mod_cast hs'

end LPP.Approximation
