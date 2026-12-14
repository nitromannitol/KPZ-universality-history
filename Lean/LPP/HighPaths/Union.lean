module

public import LPP.HighPaths.Cover
public import LPP.HighPaths.Short

/-! # Summing the short-interval estimates -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.HighPaths
open Layer

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {s T H : ℤ} {m n k r w : ℕ}
  {d q v c W A X F b : ℝ}

theorem many_le (hk : 0 < k) (hH : 0 < H) (hlen : (m:ℤ)*H ≤ T)
    (hF : 2*X*A < m*F) (hW : 0 < W) (hw : 0 < w) (hn : 2*X*W < (n:ℝ)*w)
    (hr : m*n*r ≤ k)
    (hb : ∀ (u y : ℤ) (j : ℕ), (iid μ).real (pack d q F u H y w j) ≤ (1-b)^j) :
    (iid μ).real (Many d q v c W A X s T k) ≤ ((m*n:ℕ):ℝ)*Real.exp (-b*r) := by
  have hb' : 0 ≤ 1-b := measureReal_nonneg.trans (by simpa only [pow_one] using hb 0 0 1)
  have hpow : (1-b)^r ≤ Real.exp (-b*r) := by
    rw [mul_comm,Real.exp_nat_mul]
    apply pow_le_pow_left₀ hb'
    rw [sub_eq_neg_add]
    exact Real.add_one_le_exp _
  refine (measureReal_mono (many_cover hk hH hlen hF hW hw hn hr)).trans
    ((measureReal_iUnion_fintype_le _).trans ?_)
  refine (Finset.sum_le_sum (g := fun _ => Real.exp (-b*r)) (fun p _ =>
    (hb _ _ _).trans hpow)).trans ?_
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_prod,Fintype.card_fin,nsmul_eq_mul]
  exact le_rfl

end LPP.HighPaths
