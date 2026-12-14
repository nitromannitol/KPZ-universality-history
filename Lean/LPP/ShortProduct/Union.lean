module

public import LPP.ShortProduct.Bound
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Summing the simultaneous short-interval events over admissible lists, p. 101 -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.ShortProduct
open BlockDensity ShortSegments Deficit

variable {M : ℕ} {H : ℤ} {e C d q F v c u R ε δ : ℝ}

theorem short_union (μ : Measure ℝ) [IsProbabilityMeasure μ] (hH : 0 < H)
    (he : 0 < e) (he' : e ≤ 1) (hsmall : 2*e ≤ Real.exp (-C-1))
    {Z : Finset (Fin (M+1) → ℤ)} (hZ : (Z.card:ℝ) ≤ Real.exp (C*M))
    (h : ∀ k ∈ Z, ∀ i : Fin M, ((iid μ).prod (iid μ)).real
      (shortHit (cutTime 0 H i.val) H d q F v
        (c + (k i.castSucc:ℝ)*u) u R ε δ) ≤ e^2) :
    ((iid μ).prod (iid μ)).real (⋃ k ∈ Z, {w | ∃ S : Finset (Fin M), M ≤ 2*S.card ∧
      ∀ i ∈ S, w ∈ shortHit (cutTime 0 H i.val) H d q F v
        (c + (k i.castSucc:ℝ)*u) u R ε δ}) ≤ Real.exp (-(M:ℝ)) := by
  let G (k : Fin (M+1) → ℤ) := {w | ∃ S : Finset (Fin M), M ≤ 2*S.card ∧
      ∀ i ∈ S, w ∈ shortHit (cutTime 0 H i.val) H d q F v
        (c + (k i.castSucc:ℝ)*u) u R ε δ}
  have hg (k) (hk : k ∈ Z) : ((iid μ).prod (iid μ)).real (G k) ≤ (2*e)^M :=
    short_bound (M := M) (d := d) (q := q) (F := F) (v := v) (u := u)
      (R := R) (ε := ε) (δ := δ) μ hH he he' (fun i => c + (k i.castSucc:ℝ)*u) (h k hk)
  refine (measureReal_biUnion_finset_le Z G).trans ((Finset.sum_le_card_nsmul Z
    (fun k => ((iid μ).prod (iid μ)).real (G k)) ((2*e)^M) hg).trans ?_)
  rw [nsmul_eq_mul]
  refine (mul_le_mul hZ (pow_le_pow_left₀ (by positivity) hsmall M)
    (by positivity) (Real.exp_pos _).le).trans_eq ?_
  rw [← Real.exp_nat_mul,← Real.exp_add]
  congr 1
  ring

end LPP.ShortProduct
