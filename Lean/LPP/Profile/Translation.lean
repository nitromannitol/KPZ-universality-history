module

public import LPP.Profile.TranslationZero
public import LPP.Profile.TranslationFreeze
public import LPP.Profile.TranslationLaw
import Mathlib.Tactic.Ring

/-!
# Mean signed displacement of the translated output, pp. 57–58

Restoring the pin contributes the initial height at station one plus
the lift. The other two terms have equal laws and cancel in expectation.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set ProbabilityTheory
open scoped ENNReal

namespace LPP.Profile
open Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State} {p C v r : ℝ}

theorem Dstar_eq_sub_add (j : ℤ) (s : ℕ) (a : ℝ) (σ : State) :
    Dstar j s a σ =
      (Qs (later s σ) s (pin (lifted (pinned (-(s:ℤ)) σ) a)) j -
        Qs (later s σ) s (pinned (-(s:ℤ)) σ) j) + (pinned (-(s:ℤ)) σ 1 + a) := by
  rw [Dstar, Qs_pin, show lifted (pinned (-(s:ℤ)) σ) a 0 =
    pinned (-(s:ℤ)) σ 1 + a by simp [lifted]]
  ring

theorem translateIntegral_const (j : ℤ) (s : ℕ) (a c : ℝ) (σ : State) :
    translateIntegral j s a (fun _ => c) σ = c * Dstar j s a σ := by
  have he (w : ℕ → Row) (h : Row) (x : ℤ) :
      segmentIntegral w h j s x a (fun _ => c) =
        c * (cutOutput w h j s a (x+1) - cutOutput w h j s a x) := by
    have hb := abs_segmentIntegral_sub_mul_le w h j s x a (T := fun _ => c)
      continuous_const (c := c) (E := 0) (fun _ _ => by simp)
    simpa [sub_eq_zero] using hb
  unfold translateIntegral
  simp_rw [he]
  rw [← Finset.mul_sum, sum_cutOutput_step]
  rfl

variable (hν : RecoveringLaw (iidLaw μ) ν) (hmax : MaxBound μ p ν C)
include hν hmax

theorem memLp_Qs_later_pinned (s : ℕ) (j : ℤ) (hr : 1 ≤ r) :
    MemLp (fun σ => Qs (later s σ) s (pinned (-(s:ℤ)) σ) j) (ENNReal.ofReal r)
      (ν : Measure State) := by
  refine (memLp_increment hmax (-(site j 0)) (-(site 0 (-(s:ℤ)))) hr).ae_eq ?_
  filter_upwards [Qs_later_pinned hν] with σ hσ
  rw [hσ, H_sub_H]

omit hν in
theorem memLp_pinned (t i : ℤ) (hr : 1 ≤ r) :
    MemLp (fun σ => pinned t σ i) (ENNReal.ofReal r) (ν : Measure State) := by
  refine (memLp_increment hmax (-(site i t)) (-(site 0 t)) hr).ae_eq ?_
  exact ae_of_all _ fun σ => (pinned_eq_increment t i σ).symm

theorem integral_pinned_of_maxBound (t i : ℤ) :
    (∫ σ, pinned t σ i ∂(ν : Measure State)) = Shape.slope μ p * i := by
  have h := (identDistrib_pinned hν t).comp (measurable_pi_apply i)
  have h' := (identDistrib_pinned hν 0).comp (measurable_pi_apply i)
  refine (h.trans h'.symm).integral_eq.trans ?_
  have hi := (memLp_pinned hmax 0 i (show (1 : ℝ) ≤ 2 by norm_num)).integrable
    (by norm_num)
  have he := integral_Z_of_maxBound hmax hν i
  unfold Z at he
  rw [integral_sub hi (integrable_const _), integral_const, probReal_univ, one_smul] at he
  exact sub_eq_zero.mp he

variable (hv : v ∈ Ioo (0 : ℝ) 1) (hlim : DirectionalLimit ν v)
include hv hlim

theorem memLp_Dstar (j : ℤ) (s : ℕ) (a : ℝ) (hr : 1 ≤ r) :
    MemLp (Dstar j s a) (ENNReal.ofReal r) (ν : Measure State) := by
  have he := (identDistrib_lifted_output hν hv hlim s a).comp (measurable_pi_apply j)
  have h₀ := memLp_Qs_later_pinned hν hmax s j hr
  have h₁ := he.symm.memLp_snd h₀
  have h₂ := (memLp_pinned hmax (-(s:ℤ)) 1 hr).add (memLp_const a)
  exact ((h₁.sub h₀).add h₂).ae_eq (ae_of_all _ fun σ => (Dstar_eq_sub_add j s a σ).symm)

theorem integral_Dstar (j : ℤ) (s : ℕ) (a : ℝ) :
    (∫ σ, Dstar j s a σ ∂(ν : Measure State)) = Shape.slope μ p + a := by
  have he := (identDistrib_lifted_output hν hv hlim s a).comp (measurable_pi_apply j)
  have hi (x : ℤ) := (memLp_pinned hmax (-(s:ℤ)) x
    (show (1 : ℝ) ≤ 2 by norm_num)).integrable (by norm_num)
  have h₀ := (memLp_Qs_later_pinned hν hmax s j
    (show (1 : ℝ) ≤ 2 by norm_num)).integrable (by norm_num)
  have h₁ := he.symm.integrable_snd h₀
  have heq := he.integral_eq
  simp only [Function.comp_def] at h₁ heq
  simp_rw [Dstar_eq_sub_add]
  rw [integral_add (h₁.sub' h₀) ((hi 1).fun_add (integrable_const _)),
    integral_sub h₁ h₀, heq, sub_self, zero_add, integral_add (hi 1) (integrable_const _),
    integral_pinned_of_maxBound hν hmax, integral_const, probReal_univ, one_smul,
    Int.cast_one, mul_one]

theorem M_const (j : ℤ) (s : ℕ) (a c : ℝ) :
    M ν j s a (fun _ => c) = c * (Shape.slope μ p + a) := by
  unfold M
  simp_rw [translateIntegral_const]
  rw [integral_const_mul, integral_Dstar hν hmax hv hlim]

end LPP.Profile
