module

public import LPP.Profile.Oscillation
public import LPP.Profile.TranslationLaw
import Mathlib.Tactic.Linarith

/-!
# Freezing the test before taking expectations, p. 58

The pointwise error is bounded by the product of the test displacement
and four times `U`. Cauchy–Schwarz controls its expectation without any
independence assumption. Translation invariance restores the height
at layer zero in the frozen term.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal Interval

namespace LPP.Profile
open Stationary

/-- A product bound gives both integrability of the second test and the
error estimate after integration. -/
theorem integral_sub_le_of_L2_product {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {X Y F G : Ω → ℝ} {A B : ℝ} (hx : Integrable X P)
    (hy : AEStronglyMeasurable Y P) (hA : 0 ≤ A) (hB : 0 ≤ B)
    (hf : eLpNorm F 2 P ≤ ENNReal.ofReal A)
    (hg : eLpNorm G 2 P ≤ ENNReal.ofReal B)
    (h : ∀ᵐ ω ∂P, |X ω - Y ω| ≤ F ω * G ω) :
    Integrable Y P ∧ |(∫ ω, X ω ∂P) - ∫ ω, Y ω ∂P| ≤ A * B := by
  have hm := hx.aestronglyMeasurable.sub hy
  have he : eLpNorm (X-Y) 1 P ≤ ENNReal.ofReal (A*B) := by
    rw [ENNReal.ofReal_mul hA]
    refine (eLpNorm_mono_ae (g := F • G) hm ?_).trans
      ((eLpNorm_smul_le_mul_eLpNorm_of_pos (p := 2) (q := 2) one_pos).trans
        (mul_le_mul' hf hg))
    filter_upwards [h] with ω hω
    rw [Real.norm_eq_abs, Real.norm_eq_abs]
    exact hω.trans (le_abs_self _)
  have hi : MemLp (X-Y) 1 P := he.trans_lt ENNReal.ofReal_lt_top
  have hy' : Integrable Y P := by
    have hs := hx.sub (memLp_one_iff_integrable.mp hi)
    rwa [sub_sub_cancel] at hs
  refine ⟨hy', ?_⟩
  rw [← integral_sub hx hy', ← ENNReal.ofReal_le_ofReal_iff (mul_nonneg hA hB),
    ← Real.eNorm_eq_ofReal_abs]
  rw [eLpNorm_one_eq_lintegral_eNorm hm] at he
  exact (eNorm_integral_le_lintegral_eNorm _).trans he

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {p C D r a B : ℝ} {j : ℤ} {n : ℕ} {T : Row → ℝ} {E : State → ℝ}

theorem eLpNorm_Dstar_le (hmax : MaxBound μ p ν C) (hC : 0 ≤ C)
    (hd : |Shape.slope μ p| ≤ D) (hj : |j| ≤ (n:ℤ)) (ha : |a| ≤ 1/8) (hr : 1 ≤ r) :
    eLpNorm (Dstar j n a) (ENNReal.ofReal r) (ν : Measure State) ≤
      ENNReal.ofReal (oscillationConstant C D r * Real.log (2+(n:ℝ))) := by
  refine (eLpNorm_mono_real (measurable_Dstar j n a).aestronglyMeasurable ?_).trans
    (eLpNorm_U hmax hC hd n hr)
  intro σ
  rw [Real.norm_eq_abs]
  exact abs_Dstar_le_U hj ha σ

theorem eLpNorm_four_U (hmax : MaxBound μ p ν C) (hC : 0 ≤ C)
    (hd : |Shape.slope μ p| ≤ D) (n : ℕ) :
    eLpNorm (fun σ => 4 * U n σ) 2 (ν : Measure State) ≤
      ENNReal.ofReal (4 * (oscillationConstant C D 2 * Real.log (2+(n:ℝ)))) := by
  have hu := eLpNorm_U hmax hC hd n (show 1 ≤ (2:ℝ) by norm_num)
  rw [ENNReal.ofReal_ofNat] at hu
  rw [ENNReal.ofReal_mul (by norm_num : (0:ℝ) ≤ 4)]
  refine (eLpNorm_const_smul_le (f := U n) (c := (4:ℝ))).trans ?_
  rw [Real.eNorm_eq_ofReal_abs, abs_of_pos (by norm_num : (0:ℝ) < 4)]
  exact mul_le_mul_right hu _

theorem ae_translateIntegral_sub_mul_H_le (hν : RecoveringLaw (iidLaw μ) ν)
    (hj : |j| ≤ (n:ℤ)) (ha : |a| ≤ 1/8) (ht : Continuous T)
    (hs : ∀ (f : Row) (c : ℝ), T (fun i => f i+c) = T f)
    (hT : ∀ᵐ σ ∂(ν : Measure State), let h := pinned (-(n:ℤ)) σ
      ∀ x ∈ Icc (j-n) j, ∀ z ∈ [[h x, h (x+1) + a]],
        |T (Qs (later n σ) n (segment h x a z)) - T (Qs (later n σ) n h)| ≤ E σ) :
    ∀ᵐ σ ∂(ν : Measure State),
      |translateIntegral j n a T σ - T (H 0 σ) * Dstar j n a σ| ≤ E σ * (4 * U n σ) := by
  filter_upwards [hT, Qs_later_pinned hν] with σ hσ hq
  have he : 0 ≤ E σ := (abs_nonneg _).trans
    (hσ j ⟨sub_le_self _ (by positivity), le_rfl⟩ _ left_mem_uIcc)
  have hh : T (Qs (later n σ) n (pinned (-(n:ℤ)) σ)) = T (H 0 σ) := by
    rw [show Qs (later n σ) n (pinned (-(n:ℤ)) σ) =
      (fun i => H 0 σ i + - H (-(n:ℤ)) σ 0) from funext (hq n), hs]
  have h := abs_translateIntegral_sub_le_U hj ha σ ht he hσ
  rwa [hh] at h

theorem abs_M_sub_integral_le (hν : RecoveringLaw (iidLaw μ) ν)
    (hmax : MaxBound μ p ν C) (hC : 0 ≤ C) (hd : |Shape.slope μ p| ≤ D)
    (hj : |j| ≤ (n:ℤ)) (ha : |a| ≤ 1/8) (ht : Continuous T)
    (hs : ∀ (f : Row) (c : ℝ), T (fun i => f i+c) = T f)
    (hi : Integrable (translateIntegral j n a T) (ν : Measure State))
    (hB : 0 ≤ B) (he : eLpNorm E 2 (ν : Measure State) ≤ ENNReal.ofReal B)
    (hT : ∀ᵐ σ ∂(ν : Measure State), let h := pinned (-(n:ℤ)) σ
      ∀ x ∈ Icc (j-n) j, ∀ z ∈ [[h x, h (x+1) + a]],
        |T (Qs (later n σ) n (segment h x a z)) - T (Qs (later n σ) n h)| ≤ E σ) :
    |M ν j n a T - ∫ σ, T (H 0 σ) * Dstar j n a σ ∂(ν : Measure State)| ≤
      B * (4 * (oscillationConstant C D 2 * Real.log (2+(n:ℝ)))) := by
  have hc := oscillationConstant_pos hC ((abs_nonneg _).trans hd) (show 1 ≤ (2:ℝ) by norm_num)
  have hl : 0 ≤ Real.log (2+(n:ℝ)) :=
    Real.log_nonneg (by linarith only [Nat.cast_nonneg (α := ℝ) n])
  have hm := ((ht.measurable.comp (measurable_H 0)).mul (measurable_Dstar j n a))
  exact (integral_sub_le_of_L2_product hi hm.aestronglyMeasurable hB (by positivity)
    he (eLpNorm_four_U hmax hC hd n)
    (ae_translateIntegral_sub_mul_H_le hν hj ha ht hs hT)).2

end LPP.Profile
