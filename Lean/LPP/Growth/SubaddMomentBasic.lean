module

public import LPP.Growth.SubaddCopies
public import LPP.Directional.LocationMoment
public import Mathlib.Probability.Moments.Variance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Second moments for the free loss and its independent copies, p. 67 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory
open scoped ENNReal

namespace LPP.Growth
open LowerTail Shape Directional

variable {m : ℤ} {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ}

/-- Absolute numerical constant for the root mean square of the free loss. -/
def lossMomentConstant : ℝ := squareTailConstant (1/16) (Real.exp (1/4))

theorem lossMomentConstant_nonneg : 0 ≤ lossMomentConstant := squareTailConstant_nonneg ..

theorem freeLoss_moment (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hm : 0 < m) :
    MemLp (fun ω => (freeScore p (price μ p) hm ω)⁻) 2 (iid μ) ∧
    (∫ ω, ((freeScore p (price μ p) hm ω)⁻)^2 ∂iid μ) ≤
      (lossMomentConstant * freeAbsMean μ p hm)^2 := by
  let X := fun ω => (freeScore p (price μ p) hm ω)⁻
  have hX : Measurable X := (measurable_freeScore ..).neg.sup_const 0
  have hd := freeAbsMean_pos hμ hp hm
  have hb : eLpNorm X 2 (iid μ) ≤ ENNReal.ofReal (lossMomentConstant * freeAbsMean μ p hm) := by
    apply eLpNorm_two_of_square_tail hX hd (by norm_num : (0:ℝ) < 1/16)
      (Real.one_le_exp (by norm_num : (0:ℝ) ≤ 1/4))
    intro n hn
    refine le_trans (measureReal_mono ?_) (((free_estimates hμ hp hm).2.2.1 (n:ℝ)).trans_eq ?_)
    · intro ω hω
      change (n:ℝ)^2 * freeAbsMean μ p hm < |X ω| at hω
      rw [abs_of_nonneg (show 0 ≤ X ω from negPart_nonneg _)] at hω
      have hn' : 1 ≤ (n:ℝ) := by exact_mod_cast hn
      have hle := mul_le_mul_of_nonneg_right (show (n:ℝ) ≤ (n:ℝ)^2 by
        rw [sq]; exact le_mul_of_one_le_left (Nat.cast_nonneg n) hn') hd.le
      have hh : (n:ℝ) * freeAbsMean μ p hm < X ω := hle.trans_lt hω
      have hx := (lt_sup_iff.mp hh).resolve_right (not_lt_of_ge (by positivity))
      change freeScore p (price μ p) hm ω ≤ _
      linarith only [hx]
    · rw [show -(n:ℝ) / 16 = -(1/16) * n by ring]
  refine ⟨hb.trans_lt ENNReal.ofReal_lt_top, ?_⟩
  have hs := pow_le_pow_left' hb 2
  rw [eLpNorm_two_sq hX, ← ENNReal.ofReal_pow (mul_nonneg lossMomentConstant_nonneg hd.le)] at hs
  simp only [sq_abs] at hs
  rw [integral_eq_lintegral_of_nonneg_ae (ae_of_all _ fun _ => sq_nonneg _)
    (hX.pow_const 2).aestronglyMeasurable]
  exact ENNReal.toReal_le_of_le_ofReal (sq_nonneg _) hs

/-- Centering an independent sum gives a square-root bound on the mean
absolute deviation using only the uncentered second moment of one copy. -/
theorem independent_sum_moment {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {X : Ω → ℝ} {A : ℝ} (hX : Measurable X) (hi : MemLp X 2 P)
    (hA : 0 ≤ A) (hb : (∫ x, X x ^ 2 ∂P) ≤ A ^ 2) (L : ℕ) :
    let Q := Measure.pi (fun _ : Fin L => P)
    let S := fun z : Fin L → Ω => ∑ i, X (z i)
    Integrable S Q ∧ (∫ z, S z ∂Q) = L * (∫ x, X x ∂P) ∧
      (∫ z, |S z - L * (∫ x, X x ∂P)| ∂Q) ≤ Real.sqrt L * A := by
  intro Q S
  let Y := fun (i : Fin L) (z : Fin L → Ω) => X (z i)
  have hy (i : Fin L) : MemLp (Y i) 2 Q :=
    hi.comp_measurePreserving (measurePreserving_eval (fun _ : Fin L => P) i)
  have hs : MemLp S 2 Q := memLp_finsetSum Finset.univ (f := Y) fun i _ => hy i
  have he (i : Fin L) : (∫ z, Y i z ∂Q) = ∫ x, X x ∂P := by
    have hm := measurePreserving_eval (fun _ : Fin L => P) i
    have h := integral_map_of_stronglyMeasurable (μ := Q) hm.measurable hX.stronglyMeasurable
    rw [hm.map_eq] at h
    exact h.symm
  have hm : (∫ z, S z ∂Q) = L * (∫ x, X x ∂P) := by
    unfold S
    rw [integral_finsetSum Finset.univ (f := Y) (fun i _ => (hy i).integrable (by norm_num))]
    simp only [he, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  refine ⟨hs.integrable (by norm_num), hm, ?_⟩
  have hv : variance S Q = L * variance X P := by
    have h := variance_sum_pi (μ := fun _ : Fin L => P) (X := fun _ => X) (fun _ => hi)
    have heq : S = ∑ i : Fin L, fun z => X (z i) := by
      funext z
      simp only [S, Finset.sum_apply]
    rw [heq]
    simpa only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] using h
  have hc : MemLp (fun z => |S z - (∫ x, S x ∂Q)|) 2 Q := by
    simpa only [Pi.sub_apply, Pi.sub_def, Real.norm_eq_abs] using
      (hs.sub (memLp_const (∫ x, S x ∂Q))).norm
  have hh := variance_nonneg (fun z => |S z - (∫ x, S x ∂Q)|) Q
  rw [variance_eq_sub hc] at hh
  simp only [Pi.pow_apply, sq_abs] at hh
  rw [← hm, ← Real.sqrt_sq hA, ← Real.sqrt_mul (Nat.cast_nonneg _)]
  apply Real.le_sqrt_of_sq_le
  refine (sub_nonneg.mp hh).trans ?_
  rw [← variance_eq_integral hs.aemeasurable, hv]
  exact mul_le_mul_of_nonneg_left ((variance_le_expectation_sq hi.aestronglyMeasurable).trans hb)
    (Nat.cast_nonneg _)

end LPP.Growth
