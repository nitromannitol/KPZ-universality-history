module

public import LPP.Ancestors.Geometry
public import LPP.Layer.StationaryWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The multiplier needed for the stationary paths in a fixed window -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Ancestors
open Stationary Directional Layer LowerTail HighPaths

theorem path_multiplier {K B θ : ℝ} (hK : 0 < K) (hB : 1 ≤ B) (hθ : 0 < θ) :
    ∃ M P : ℝ, 0 < M ∧ 0 < P ∧ ∀ z : ℝ, 1 ≤ z →
      B+z ≤ M*z^P ∧ K*(B+z)^(2+θ)*z*(3*(B+z))^θ ≤ M*z^P := by
  have hb := zero_lt_one.trans_le hB
  let N := K*(B+1)^(2+θ)*(3*(B+1))^θ
  let M := max (B+1) N
  let P := (2+θ)+1+θ
  have hp : 1 ≤ P := by unfold P; linarith
  have hm : B+1 ≤ M := le_max_left ..
  refine ⟨M,P,by linarith only [hm,hB],zero_lt_one.trans_le hp,?_⟩
  intro z hz
  have hz' := zero_lt_one.trans_le hz
  have h : B+z ≤ (B+1)*z := by linarith only [le_mul_of_one_le_right hb.le hz]
  refine ⟨h.trans (mul_le_mul hm (Real.self_le_rpow_of_one_le hz hp) hz'.le
    (by linarith only [hm,hB])),?_⟩
  calc
    _ ≤ K*((B+1)*z)^(2+θ)*z*(3*((B+1)*z))^θ := by gcongr
    _ = N*z^P := by
      unfold P N
      rw [Real.rpow_add hz',Real.rpow_add hz',Real.rpow_one,
        Real.mul_rpow (by positivity) hz'.le,← mul_assoc 3 (B+1) z,
        Real.mul_rpow (by positivity) hz'.le]
      ring
    _ ≤ M*z^P := mul_le_mul_of_nonneg_right (le_max_right ..) (by positivity)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p v c A W R θ K z : ℝ}
    {r T : ℤ} {s : State}

theorem increment_bound (hT : 0 < T) (hR : 1 ≤ R) (hK : 0 < K)
    (hz : 1 ≤ z) (hθ : 0 < θ)
    (h : ¬ ∃ a, inWindow v c W R r T a ∧
        ∃ b, inWindow v c W R r T b ∧
          (K*R^(2+θ))*z*(delta v c W T a b)^θ < |Z μ p A b s - Z μ p A a s|) :
    ∀ a, inWindow v c W R r T a → ∀ b, inWindow v c W R r T b →
      |Z μ p A b s - Z μ p A a s| ≤ K*R^(2+θ)*z*(3*R)^θ := by
  intro a ha b hb
  have ht : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have ht' : |(layer b:ℝ)-layer a|/T ≤ 1 := by
    rw [div_le_one ht]
    exact_mod_cast ha.layer_sub hb
  have hd : delta v c W T a b ≤ 3*R := by
    unfold delta
    linarith only [ht',(abs_sub _ _).trans (add_le_add hb.2.2 ha.2.2),hR]
  have h₁ : 0 ≤ delta v c W T a b := by unfold delta; positivity
  have h₂ := zero_lt_one.trans_le hR
  have h₃ := zero_lt_one.trans_le hz
  exact (le_of_not_gt fun h' => h ⟨a,ha,b,hb,h'⟩).trans (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow h₁ hd hθ.le) (by positivity))

end LPP.Ancestors
