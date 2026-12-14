module

public import LPP.Profile.ReflectionMax
public import LPP.Profile.LinearLimit
import Mathlib.Tactic.Linarith

/-!
# Reduction to nonnegative slope in (5.1) and (5.2), p. 62

Reflection reverses the station coordinate. Stationarity thus preserves
the variance at each integer separation. The variance recurrence (4.7)
then identifies the two-site masses on both sides of the reflection.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary Shape

theorem Z_transpose (d : ℝ) (k : ℤ) (σ : State) :
    Z (-d) k (transposeState σ) = Z d (-k) σ := by
  have he : (-(site k 0)).swap = -(site (-k) 0) := by
    ext <;> simp [site]
  simp only [Z, pinned_layer_zero, H, increment, height, transposeState, he,
    Int.cast_neg, neg_mul, mul_neg]
  rfl

namespace Realization

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v : ℝ}
  (r : Realization μ v) (hμ : ConditionB μ) (s : Realization μ (1-v))

theorem V_transpose (d : ℝ) (k : ℤ) : V s.ν (-d) k = V r.ν d k := by
  have h := integral_map_of_stronglyMeasurable (r.transpose_preserving s).measurable
    (μ := (r.ν : Measure State)) ((measurable_Z (-d) k).pow_const 2).stronglyMeasurable
  rw [(r.transpose_preserving s).map_eq] at h
  simp_rw [Z_transpose] at h
  exact h.trans (V_neg r.law d k)

include hμ

theorem V_reflection (k : ℤ) :
    V s.ν (deriv (simplex μ) (1-v)) k = V r.ν (deriv (simplex μ) v) k := by
  rw [r.deriv_reflect hμ]
  exact r.V_transpose s _ _

theorem Dij_reflection {i j : ℤ} (hij : i < j) :
    (Dij μ s.ν i j (fun _ => 1)).toReal = (Dij μ r.ν i j (fun _ => 1)).toReal := by
  have h := s.variance_recurrence hμ hij
  rw [r.V_reflection hμ s, r.V_reflection hμ s, r.deriv_reflect hμ, neg_sq] at h
  linarith only [h,r.variance_recurrence hμ hij]

theorem Dij_one_reflection {i j : ℤ} (hij : i < j) :
    Dij μ s.ν i j (fun _ => 1) = Dij μ r.ν i j (fun _ => 1) := by
  rw [← ENNReal.ofReal_toReal (s.mass_finite hμ i j), r.Dij_reflection hμ s hij,
    ENNReal.ofReal_toReal (r.mass_finite hμ i j)]

theorem Dij_one_reflection_all (i j : ℤ) :
    Dij μ s.ν i j (fun _ => 1) = Dij μ r.ν i j (fun _ => 1) := by
  rcases lt_or_ge i j with h | h
  · exact r.Dij_one_reflection hμ s h
  rw [Dij_reverse μ s.ν h,Dij_reverse μ r.ν h]

/-- The absolute increments needed for (5.2) have the same law. -/
theorem identDistrib_abs_Z_reflection (k : ℤ) :
    ProbabilityTheory.IdentDistrib (fun σ => |Z (deriv (simplex μ) (1-v)) k σ|)
      (fun σ => |Z (deriv (simplex μ) v) k σ|) (s.ν : Measure State) (r.ν : Measure State) := by
  rw [r.deriv_reflect hμ]
  let d := deriv (simplex μ) v
  have hZ := (identDistrib_Z r.law d k (-k)).comp (show Measurable (fun x : ℝ => |x|) from
    continuous_abs.measurable)
  have he : ProbabilityTheory.IdentDistrib (fun σ => |Z d (-k) σ|) (fun σ => |Z d k σ|)
      (r.ν : Measure State) (r.ν : Measure State) := by
    simpa only [Function.comp_def, add_neg_cancel, Z_zero, zero_sub, abs_neg] using hZ
  refine ProbabilityTheory.IdentDistrib.trans ?_ he
  have hm : Measurable (fun σ => |Z (-deriv (simplex μ) v) k σ|) :=
    continuous_abs.measurable.comp (measurable_Z (-d) k)
  have hp := r.transpose_preserving s
  refine ⟨hm.aemeasurable,(continuous_abs.measurable.comp (measurable_Z d (-k))).aemeasurable,?_⟩
  rw [← hp.map_eq, Measure.map_map hm hp.measurable]
  simp only [Function.comp_def, Z_transpose, d]

theorem integral_abs_Z_reflection (k : ℤ) :
    (∫ σ, |Z (deriv (simplex μ) (1-v)) k σ| ∂(s.ν : Measure State)) =
      ∫ σ, |Z (deriv (simplex μ) v) k σ| ∂(r.ν : Measure State) :=
  (r.identDistrib_abs_Z_reflection hμ s k).integral_eq

theorem reflect_V (k : ℤ) :
    V (r.reflect hμ).ν (deriv (simplex μ) (1-v)) k = V r.ν (deriv (simplex μ) v) k :=
  r.V_reflection hμ _ k

theorem reflect_q {k : ℤ} (hk : 0 < k) :
    (Dij μ (r.reflect hμ).ν 0 k (fun _ => 1)).toReal =
      (Dij μ r.ν 0 k (fun _ => 1)).toReal :=
  r.Dij_reflection hμ _ hk

/-- One choice of nonnegative slope works for all separations and retains
the given maximal constant. -/
theorem exists_nonnegative_slope :
    ∃ w : ℝ, ∃ t : Realization μ w, (w = v ∨ w = 1-v) ∧ t.C = r.C ∧
      deriv (simplex μ) w = |deriv (simplex μ) v| ∧
      (∀ k : ℤ, V t.ν (deriv (simplex μ) w) k = V r.ν (deriv (simplex μ) v) k) ∧
      ∀ k : ℤ, 0 < k → (Dij μ t.ν 0 k (fun _ => 1)).toReal =
        (Dij μ r.ν 0 k (fun _ => 1)).toReal := by
  rcases le_total 0 (deriv (simplex μ) v) with h | h
  · exact ⟨v,r,Or.inl rfl,rfl,(abs_of_nonneg h).symm,fun _ => rfl,fun _ _ => rfl⟩
  exact ⟨1-v,r.reflect hμ,Or.inr rfl,r.reflect_C hμ,
    (r.deriv_reflect hμ).trans (abs_of_nonpos h).symm,r.reflect_V hμ,fun _ => r.reflect_q hμ⟩

end Realization
end LPP.Profile
