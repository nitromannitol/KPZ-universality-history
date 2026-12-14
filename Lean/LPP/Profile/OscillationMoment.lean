module

public import LPP.Profile.OscillationBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# High moments for a finite maximum of single steps, p. 57

At order `s` the moment of the maximum is bounded by the sum of the
moments. Taking `s` above the logarithm of the cardinality costs at most
a factor `exp 1` after taking roots.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Real
open scoped ENNReal

namespace LPP.Profile
open Stationary Directional

section FiniteMaximum

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {s B : ℝ}

private theorem eLpNorm_pow_integral {f : Ω → ℝ} (hs : 0 < s) (hf : Measurable f) :
    eLpNorm f (ENNReal.ofReal s) P ^ s = ∫⁻ ω, ‖f ω‖ₑ ^ s ∂P := by
  rw [eLpNorm_eq_lintegral_rpow_eNorm_toReal (ENNReal.ofReal_pos.mpr hs).ne'
    ENNReal.ofReal_ne_top hf.aestronglyMeasurable, ENNReal.toReal_ofReal hs.le,
    ← ENNReal.rpow_mul, one_div, inv_mul_cancel₀ hs.ne', ENNReal.rpow_one]

theorem eLpNorm_rowMax_exp {X : Ω → Row} (hX : Measurable X) {S : Finset ℤ}
    (hne : S.Nonempty) (hs : 0 < s) (hS : (S.card:ℝ) ≤ exp s)
    (hb : ∀ i ∈ S, eLpNorm (fun ω => X ω i) (ENNReal.ofReal s) P ≤ ENNReal.ofReal B) :
    eLpNorm (rowMax S ∘ X) (ENNReal.ofReal s) P ≤ ENNReal.ofReal (exp 1 * B) := by
  have hm (i : ℤ) : Measurable (fun ω => X ω i) := (measurable_pi_apply i).comp hX
  rw [← ENNReal.rpow_le_rpow_iff hs,
    eLpNorm_pow_integral hs ((measurable_rowMax S).comp hX)]
  calc
    _ ≤ ∫⁻ ω, ∑ i ∈ S, ‖X ω i‖ₑ ^ s ∂P := by
      refine lintegral_mono fun ω => ?_
      obtain ⟨i, hi, hu⟩ := S.exists_max_image (fun i => |X ω i|) hne
      have he : rowMax S (X ω) = |X ω i| :=
        le_antisymm (Real.iSup_le (fun j => hu j j.property) (abs_nonneg _))
          (le_rowMax hi _)
      rw [Function.comp_apply, he, Real.eNorm_eq_ofReal_abs, abs_abs,
        ← Real.eNorm_eq_ofReal_abs]
      exact Finset.single_le_sum (f := fun i => ‖X ω i‖ₑ ^ s) (fun _ _ => bot_le) hi
    _ ≤ ∑ _i ∈ S, ENNReal.ofReal B ^ s := by
      rw [lintegral_finsetSum S (f := fun i ω => ‖X ω i‖ₑ ^ s)
        (fun i _ => (hm i).eNorm.pow_const _)]
      exact Finset.sum_le_sum fun i hi =>
        (eLpNorm_pow_integral hs (hm i)).symm.le.trans (ENNReal.rpow_le_rpow (hb i hi) hs.le)
    _ ≤ _ := by
      rw [Finset.sum_const, nsmul_eq_mul, ENNReal.ofReal_mul (exp_pos 1).le,
        ENNReal.mul_rpow_of_nonneg _ _ hs.le, ENNReal.ofReal_rpow_of_nonneg (exp_pos _).le hs.le,
        ← exp_mul,one_mul,← ENNReal.ofReal_natCast]
      exact mul_le_mul_left (ENNReal.ofReal_le_ofReal hS) _

end FiniteMaximum

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {p C D r : ℝ}

theorem abs_stepRow_centered (p q : ℝ) (n : ℕ) (i : ℤ) (σ : State) :
    |stepRow n σ i - (p-q)| ≤ centeredMax p q (-(site i (-(n:ℤ)))) (1,-1) 1 σ := by
  simpa [stepRow] using pinned_sub_le_centeredMax p q (-(n:ℤ)) i
    (i := i+1) (k := 1) (by simp) σ

theorem eLpNorm_stepRow (hmax : MaxBound μ p ν C) (hC : 0 ≤ C)
    (hd : |Shape.slope μ p| ≤ D) (n : ℕ) (i : ℤ) (hr : 1 ≤ r) :
    eLpNorm (fun σ => stepRow n σ i) (ENNReal.ofReal r) (ν : Measure State) ≤
      ENNReal.ofReal (C*r+D) := by
  have hD := (abs_nonneg _).trans hd
  have hr₀ : 0 ≤ r := zero_le_one.trans hr
  have hr' : 1 ≤ ENNReal.ofReal r := by simpa using ENNReal.ofReal_le_ofReal hr
  let x := -(site i (-(n:ℤ)))
  have hm : AEStronglyMeasurable (fun σ => stepRow n σ i) (ν : Measure State) :=
    ((measurable_pi_apply i).comp (measurable_stepRow n)).aestronglyMeasurable
  rw [ENNReal.ofReal_add (by positivity) hD]
  refine (eLpNorm_mono_real (g := centeredMax p (Shape.price μ p) x (1,-1) 1 + fun _ => D)
      hm ?_).trans ((eLpNorm_add_le hr').trans (add_le_add ?_ ?_))
  · intro σ
    rw [Real.norm_eq_abs]
    have hh := abs_sub_le (stepRow n σ i) (Shape.slope μ p) 0
    rw [sub_zero, sub_zero] at hh
    exact hh.trans (add_le_add (abs_stepRow_centered _ _ _ _ _) hd)
  · simpa using hmax x (1,-1) (Or.inr (Or.inr rfl)) r hr 1
  · rw [eLpNorm_const D (one_pos.trans_le hr').ne' (IsProbabilityMeasure.ne_zero (ν : Measure State)),
      Real.eNorm_eq_ofReal_abs, abs_of_nonneg hD, measure_univ, ENNReal.one_rpow, mul_one]

end LPP.Profile
