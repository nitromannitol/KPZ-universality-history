module

public import LPP.Layer.StationaryWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Comparing the powers in the output increment estimate, p. 90 -/

@[expose] public section
noncomputable section
open Real Set

namespace LPP.Layer

variable {R C K P α θ : ℝ}

/-- Lowering the exponent to at most α costs only a polynomial in
the spatial radius, since all comparisons lie in the same window. -/
theorem window_delta_power {v c W : ℝ} {T s₀ : ℤ} {a z : Site}
    (hT : 0 < T) (hR : 1 ≤ R) (hθ : 0 < θ) (hα : 0 < α)
    (ha : inWindow v c W R s₀ T a) (hz : inWindow v c W R s₀ T z) :
    (delta v c W T a z)^θ ≤ (3*R)^θ * (delta v c W T a z)^(min θ α) := by
  have ht : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hδ : 0 ≤ delta v c W T a z := by unfold delta; positivity
  have hr : 1 ≤ 3*R := by linarith only [hR]
  have hd : delta v c W T a z ≤ 3*R := by
    have h₁ : |(layer z:ℝ)-layer a|/T ≤ 1 := by
      rw [div_le_one ht]
      exact_mod_cast ha.layer_sub hz
    have h₂ := (abs_sub _ _).trans (add_le_add hz.2.2 ha.2.2)
    unfold delta
    linarith only [h₁,h₂,hR]
  rcases le_total (delta v c W T a z) 1 with h|h
  · exact (rpow_le_rpow_of_exponent_ge' hδ h (lt_min hθ hα).le
      (min_le_left ..)).trans (le_mul_of_one_le_left
        (rpow_nonneg hδ _) (one_le_rpow hr hθ.le))
  · exact (rpow_le_rpow hδ hd hθ.le).trans (le_mul_of_one_le_right
      (rpow_nonneg (zero_le_one.trans hr) _) (one_le_rpow h (lt_min hθ hα).le))

/-- Choose the same constants for the minimum height, the output
bound, and the prefactor of the failure probability. -/
theorem output_power (hC : 1 ≤ C) (hP : 1 ≤ P) (hK : 0 < K)
    (hθ : 0 < θ) (D : ℝ) :
    ∃ F Q : ℝ, 1 ≤ F ∧ 1 ≤ Q ∧ D ≤ F ∧ ∀ R : ℝ, 1 ≤ R →
      C*R^P ≤ F*R^Q ∧
      K*(C*R^P)^5*R^(2+θ)*R*(3*R)^θ + 2*R*(C*R^P) ≤ F*R^Q := by
  let F := max D (K*C^5*(3:ℝ)^θ+2*C)
  let Q := P*5+(2+θ)+1+θ
  have hc := zero_lt_one.trans_le hC
  have hcf : C ≤ F :=
    le_trans (by linarith only [show 0 < K*C^5*(3:ℝ)^θ by positivity,hC])
      (le_max_right ..)
  have hq : 1+P ≤ Q := by unfold Q; linarith only [hP,hθ]
  have hpq : P ≤ Q := by linarith only [hq]
  refine ⟨F,Q,hC.trans hcf,hP.trans hpq,le_max_left ..,?_⟩
  intro R hR
  have hr := zero_lt_one.trans_le hR
  have he : R^Q = (R^P)^5*R^(2+θ)*R*R^θ := by
    unfold Q
    rw [rpow_add hr, rpow_add hr _ 1, rpow_add hr (P*5), rpow_one,
      show R^(P*5) = (R^P)^5 by
        simpa only [Nat.cast_ofNat] using (rpow_mul_natCast hr.le P 5)]
  refine ⟨mul_le_mul hcf (rpow_le_rpow_of_exponent_le hR hpq) (by positivity) (hc.le.trans hcf),?_⟩
  calc
    _ = K*C^5*(3:ℝ)^θ*R^Q + 2*C*R^(1+P) := by
      rw [mul_pow, mul_rpow (by norm_num : (0:ℝ) ≤ 3) hr.le,he,
        rpow_add hr (1:ℝ) P, rpow_one]
      ring
    _ ≤ K*C^5*(3:ℝ)^θ*R^Q + 2*C*R^Q :=
      add_le_add le_rfl (mul_le_mul_of_nonneg_left
        (rpow_le_rpow_of_exponent_le hR hq) (by positivity))
    _ ≤ _ := by
      rw [← add_mul]
      exact mul_le_mul_of_nonneg_right (le_max_right ..) (by positivity)

end LPP.Layer
