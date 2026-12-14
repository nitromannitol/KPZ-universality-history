module

public import LPP.RecoveryBox.Comparison
public import LPP.SelectedCoordinates.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Proposition 11.1 for all bounded Lipschitz profile tests -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.RecoveryBox
open BlockDensity ReportGrid Priced Layer Stationary Profile ReportMarks
open scoped Classical


open ReportAges Reports ReportLaw InitialRatio
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {g : Grid} {c : Cell} {t₀ t : ℤ} {D : Set Site} {z : Data} {σ : State}
    {K b v : ℝ} {n : ℕ}

open RecoveryShift (shift invariant)
open RecoveryError (Ustar)
open SeparationLaw (Sample observed displaced)
open ReportRatio (q δ)
open Shape (simplex)

variable {j l : ℤ} {k : ℕ} {B C M L Q : ℝ} {φ : Row → ℝ} {r : Realization μ v}

open scoped NNReal
open SelectedCoordinates (Y)

variable {R ρ d : ℝ}

theorem normalized {ι : Type*} [Fintype ι] (d : ℝ) {f : ι → ℤ}
    (hf : ∀ a, |f a| ≤ (n:ℤ)) {G : (ι → ℝ) → ℝ} {P : ℝ≥0}
    (hG : LipschitzWith P G) (hb : ∀ x, |G x| ≤ M) :
    WindowTest n (G ∘ Y n d f) M P := by
  refine ⟨hG.continuous.measurable.comp (SelectedCoordinates.measurable_Y ..),
    fun _ => hb _,(abs_nonneg _).trans (hb 0),P.coe_nonneg,?_⟩
  intro x y u hu h
  have he : dist (Y n d f x) (Y n d f y) ≤ u / Real.sqrt n := by
    refine (dist_pi_le_iff (by positivity)).mpr fun a => ?_
    rw [Real.dist_eq,Y,Y,← sub_div,sub_sub_sub_cancel_right,abs_div,
      abs_of_nonneg (Real.sqrt_nonneg _)]
    exact div_le_div_of_nonneg_right (h _ (hf a)) (Real.sqrt_nonneg _)
  rw [Function.comp_apply,Function.comp_apply,← Real.dist_eq]
  refine (hG.dist_le_mul _ _).trans ((mul_le_mul_of_nonneg_left he P.coe_nonneg).trans ?_)
  exact le_of_eq (by ring)

abbrev Index (n : ℕ) := ↥(Finset.Icc (-(n:ℤ)) n)

def Zₙ (n : ℕ) (d : ℝ) : Row → Index n → ℝ := Y n d Subtype.val

theorem index_le (a : Index n) : |(a:ℤ)| ≤ (n:ℤ) :=
  abs_le.mpr (Finset.mem_Icc.mp a.property)

theorem Compares.normalized_bound (h : Compares μ ν d ρ C n)
    (hj : |j| ≤ (n:ℤ)) (hl : |l| ≤ (n:ℤ)) (hne : j ≠ l)
    {G : (Index n → ℝ) → ℝ} {P : ℝ≥0} (hG : LipschitzWith P G) (hb : ∀ x, |G x| ≤ M) :
    |signedD μ ν (min j l) (max j l) (G ∘ Zₙ n d) -
      δ μ d * (∫ σ, G (Zₙ n d (H 0 σ)) ∂(ν : Measure State))| ≤
      C * ((|j-l|:ℤ):ℝ)^(-ρ) * M + C * (n:ℝ)^(-(7/16:ℝ)) * P := by
  have ht : WindowTest n (G ∘ Zₙ n d) M P := normalized d index_le hG hb
  rw [mul_assoc,mul_assoc C ((n:ℝ)^_),← mul_add]
  rcases lt_or_gt_of_ne hne with hjl|hlj
  · rw [min_eq_left hjl.le,max_eq_right hjl.le,abs_sub_comm j l,abs_of_nonneg (sub_nonneg.mpr hjl.le)]
    exact h j l hj hl hjl _ _ _ ht
  rw [min_eq_right hlj.le,max_eq_left hlj.le,abs_of_nonneg (sub_nonneg.mpr hlj.le)]
  exact h l j hl hj hlj _ _ _ ht

/-- The nonnegative locally bounded function is the same δ for every
window, all pairs of distinct terminals, and all realizations. -/
theorem proposition11_1 (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ ρ C Q : ℝ, ρ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < C ∧
      (∀ d : ℝ, |d| ≤ R → δ μ d ∈ Icc 0 Q) ∧
      ∀ {v} (r : Realization μ v) (d : ℝ), deriv (simplex μ) v = d → |d| ≤ R →
        ∀ (n : ℕ), 1 ≤ n → ∀ j l : ℤ, |j| ≤ (n:ℤ) → |l| ≤ (n:ℤ) → j ≠ l →
        ∀ {G : (Index n → ℝ) → ℝ} {P : ℝ≥0} {M : ℝ}, LipschitzWith P G →
        (∀ x, |G x| ≤ M) →
        |signedD μ r.ν (min j l) (max j l) (G ∘ Zₙ n d) -
          δ μ d * (∫ σ, G (Zₙ n d (H 0 σ)) ∂(r.ν : Measure State))| ≤
          C * ((|j-l|:ℤ):ℝ)^(-ρ) * M + C * (n:ℝ)^(-(7/16:ℝ)) * P := by
  obtain ⟨ρ,C,hρ,hC,hu⟩ := compact hμ hR
  obtain ⟨_,Q,_,_,_,_,hb⟩ :=
    ReportRatio.compact_rate hμ hR (InitialRatio.local_rate hμ R hR)
  refine ⟨ρ,C,Q,hρ,hC,fun d hd => ⟨ReportRatio.δ_nonneg μ d,(hb d hd).1⟩,?_⟩
  intro v r d he hd n hn j l hj hl hjl G P M hG hM
  subst d
  exact (hu r hd n hn).normalized_bound hj hl hjl hG hM

end LPP.RecoveryBox
