module

public import LPP.Profile.GradientSum

/-!
# A common freezing error for a Lipschitz cylinder test, p. 58

Subtract the output at the left endpoint before evaluating the test.
That endpoint need not be in the support of the test. Only the diameter
of the containing interval enters the estimate.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal NNReal Interval

namespace LPP.Profile
open Stationary

variable {ι : Type*} [Fintype ι] {T : (ι → ℝ) → ℝ} {L : ℝ≥0}
  {ν : ProbabilityMeasure State} {d R a : ℝ} {n r : ℕ} {b j : ℤ}

/-- Bound the change of a translation-invariant test by the largest
change after subtraction of an anchor height. -/
theorem abs_test_sub_le_of_anchor (ht : LipschitzWith L T)
    (hs : ∀ (u : ι → ℝ) (c : ℝ), T (fun k => u k + c) = T u)
    {u v : ι → ℝ} {x y B : ℝ} (hB : 0 ≤ B)
    (h : ∀ k, |(u k - x) - (v k - y)| ≤ B) :
    |T u - T v| ≤ L * B := by
  have he : dist (fun k => u k - x) (fun k => v k - y) ≤ B :=
    (dist_pi_le_iff hB).mpr fun k => by rw [Real.dist_eq]; exact h k
  have hh := (ht.dist_le_mul _ _).trans (mul_le_mul_of_nonneg_left he L.coe_nonneg)
  simpa only [Real.dist_eq, sub_eq_add_neg, hs] using hh

theorem GradientControl.test_interval (hc : GradientControl ν d n R) (hR : 0 ≤ R)
    (hw : ∀ i ∈ Ico b (b+r), 2*|i| + 2 ≤ (n:ℤ))
    {i : ι → ℤ} (hi : ∀ k, i k ∈ Icc b (b+r)) (ht : LipschitzWith L T)
    (hs : ∀ (u : ι → ℝ) (c : ℝ), T (fun k => u k + c) = T u) :
    ∃ E : State → ℝ, Measurable E ∧ (∀ σ, 0 ≤ E σ) ∧
      eLpNorm E 2 (ν : Measure State) ≤ ENNReal.ofReal ((L:ℝ)*((r:ℝ)*R)) ∧
      ∀ᵐ σ ∂(ν : Measure State), ∀ a : ℝ, |a| ≤ 1/8 →
        ∀ m : Row, Middle d a (pinned (-(n:ℤ)) σ) m →
          |T (fun k => Qs (later n σ) n m (i k)) -
            T (fun k => Qs (later n σ) n (pinned (-(n:ℤ)) σ) (i k))| ≤ E σ := by
  obtain ⟨E, hm, hn, hb, he⟩ := hc.interval hR hw
  refine ⟨fun σ => (L:ℝ) * E σ, measurable_const.mul hm,
    fun σ => mul_nonneg L.coe_nonneg (hn σ), ?_, ?_⟩
  · rw [ENNReal.ofReal_mul L.coe_nonneg]
    refine (eLpNorm_const_smul_le (f := E) (c := (L:ℝ))).trans ?_
    rw [Real.eNorm_eq_ofReal_abs, abs_of_nonneg L.coe_nonneg]
    exact mul_le_mul_right hb _
  · filter_upwards [he] with σ hσ a ha m hm'
    exact abs_test_sub_le_of_anchor ht hs (hn σ)
      (fun k => hσ a ha m hm' (i k) (hi k) b ⟨le_rfl,by omega⟩)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p C D : ℝ}

theorem GradientControl.freeze (hc : GradientControl ν d n R) (hR : 0 ≤ R)
    (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν) (hmax : MaxBound μ p ν C)
    (hC : 0 ≤ C) (hd : |Shape.slope μ p| ≤ D) (hj : |j| ≤ (n:ℤ)) (ha : |a| ≤ 1/8)
    (hw : ∀ i ∈ Ico b (b+r), 2*|i| + 2 ≤ (n:ℤ))
    {i : ι → ℤ} (hi : ∀ k, i k ∈ Icc b (b+r)) (ht : LipschitzWith L T)
    (hs : ∀ (u : ι → ℝ) (c : ℝ), T (fun k => u k + c) = T u) :
    |M ν j n a (fun f => T (fun k => f (i k))) -
      ∫ σ, T (fun k => H 0 σ (i k)) * Profile.Dstar j n a σ ∂(ν : Measure State)| ≤
      ((L:ℝ)*((r:ℝ)*R)) * (4 * (oscillationConstant C D 2 * Real.log (2+(n:ℝ)))) := by
  obtain ⟨E, _, _, hb, he⟩ := hc.test_interval hR hw hi ht hs
  have ht' : Continuous (fun f : Row => T (fun k => f (i k))) :=
    ht.continuous.comp (continuous_pi fun k => continuous_apply (i k))
  refine abs_M_sub_integral_le hν hmax hC hd hj ha ht'
    (fun f c => hs (fun k => f (i k)) c)
    (integrable_translateIntegral hμ hν hmax j n a i ht) (by positivity) hb ?_
  filter_upwards [he] with σ hσ
  intro h x _ z hz
  exact hσ a ha _ (Middle.segment d hz)

end LPP.Profile
