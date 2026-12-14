module

public import LPP.Profile.GradientControl
public import LPP.Profile.GradientGap
public import LPP.Profile.GradientScales
public import LPP.Profile.JointGood
public import LPP.Profile.MiddleRough
public import LPP.Directional.LocationMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Gradient stability for a translation at time -n, pp. 56–57

Choose one measurable majorant per edge. On the common good event use
the two stationary gradients. On its complement a single maximum of
the initial row suffices. This also covers the affine comparison.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal

namespace LPP.Profile
open Stationary Shape Directional

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {C C' D p : ℝ}
  {ν : ProbabilityMeasure State}

theorem joint_sandwich (hμ : ConditionB μ) (D : ℝ) :
    ∀ᶠ n : ℕ in atTop, ∀ {p : ℝ} {ν : ProbabilityMeasure State},
    (∫ t, t ∂μ) < p → |Shape.slope μ p| ≤ D → RecoveringLaw (iidLaw μ) ν →
    ∀ (lo : SlopeField μ C' (Shape.slope μ p - (n:ℝ)^(-1/12:ℝ)))
      (up : SlopeField μ C' (Shape.slope μ p + (n:ℝ)^(-1/12:ℝ))),
    ∀ᵐ σ ∂(ν : Measure State), σ ∈ jointGood p lo up n →
      MiddleSandwich (Shape.slope μ p) n σ (fun i => J i (lo.pull σ))
        (fun i => J i (up.pull σ)) := by
  filter_upwards [middle_sandwich_J hμ (-D) D] with n hn
  intro p ν hp hd hν lo up
  filter_upwards [(lo.pull_preserving hν).quasiMeasurePreserving.ae (Qs_later_pinned lo.law),
    (up.pull_preserving hν).quasiMeasurePreserving.ae (Qs_later_pinned up.law)]
    with σ hl hu
  rintro ⟨hr,hg,hlo,hup⟩
  exact hn _ (abs_le.mp hd) _ σ _ hlo (by rwa [label_slope hμ hp]) hup hg rfl rfl (hl n) (hu n)

private theorem eLpNorm_le_of_sq {X : State → ℝ} {A t : ℝ}
    (hm : Measurable X) (hi : Integrable (fun σ => (X σ)^2) (ν : Measure State))
    (hA : 0 ≤ A) (ht : 0 ≤ t)
    (hb : (∫ σ, (X σ)^2 ∂(ν : Measure State)) ≤ A*t^2) :
    eLpNorm X 2 (ν : Measure State) ≤ ENNReal.ofReal (Real.sqrt A * t) := by
  have he := ofReal_integral_eq_lintegral_ofReal hi (ae_of_all _ fun _ => sq_nonneg _)
  rw [← ENNReal.rpow_le_rpow_iff (by norm_num : (0 : ℝ) < 2), ENNReal.rpow_two,
    ENNReal.rpow_two, eLpNorm_two_sq hm, ← ENNReal.ofReal_pow (by positivity),
    mul_pow, Real.sq_sqrt hA]
  simp only [sq_abs, ← he]
  exact ENNReal.ofReal_le_ofReal hb

/-- The bound is uniform over compact intervals of slopes. It includes
the translated endpoint, every segment and the affine input. -/
theorem gradient_control (hμ : ConditionB μ) (hC : 0 < C) (hD : 0 ≤ D) :
    ∃ L : ℝ, 0 < L ∧ ∀ᶠ n : ℕ in atTop, ∀ {p : ℝ} {ν : ProbabilityMeasure State},
      (∫ t, t ∂μ) < p → |Shape.slope μ p| ≤ D →
      RecoveringLaw (iidLaw μ) ν → MaxBound μ p ν C →
      GradientControl ν (Shape.slope μ p) n (L * (n:ℝ)^(-1/36:ℝ)) := by
  classical
  obtain ⟨C',hC',hf⟩ := slopeFields hμ (show -(D+1) ≤ D+1 by linarith)
  obtain ⟨K,hK,hk⟩ := jointGood_tail hμ hC hC' 4
  obtain ⟨B,hB,hb⟩ := roughGradient_fourth μ hC hD
  let A := (2*(C'*4+(D+1)))^4
  have hA : 0 ≤ A := by unfold A; positivity
  refine ⟨Real.sqrt (2 + A + B + 2*K), by positivity, ?_⟩
  filter_upwards [joint_sandwich (C' := C') hμ D, eventually_gt_atTop 0] with n hs hn
  intro p ν hp hd hν hmax i hi

  have hn' : (1:ℝ) ≤ n := by exact_mod_cast hn
  let r := (n:ℝ)^(-1/12:ℝ)
  have hr : 0 ≤ r := by unfold r; positivity
  have hr' : r ≤ 1 := Real.rpow_le_one_of_one_le_of_nonpos hn' (by norm_num)
  have hl : |Shape.slope μ p - r| ≤ D+1 := by
    rw [abs_le]; constructor <;> linarith only [abs_le.mp hd, hr, hr']
  have hu : |Shape.slope μ p + r| ≤ D+1 := by
    rw [abs_le]; constructor <;> linarith only [abs_le.mp hd, hr, hr']
  obtain ⟨lo⟩ := hf _ (abs_le.mp hl)
  obtain ⟨up⟩ := hf _ (abs_le.mp hu)
  let G := jointGood p lo up n
  let Y := lo.gap up i
  let Z := roughGradient μ p n
  let E := G.piecewise (fun σ => |Y σ|) Z
  have hG : MeasurableSet G := measurableSet_jointGood p lo up n
  have hm : Measurable E := (continuous_abs.measurable.comp (lo.measurable_gap up i)).piecewise hG
    (measurable_roughGradient μ p n)
  have hz : ∀ σ, 0 ≤ Z σ := roughGradient_nonneg μ p n
  have hE : ∀ σ, 0 ≤ E σ := by
    intro σ
    by_cases hg : σ ∈ G
    · simp only [E, Set.piecewise, ite_eq_left hg]
      exact abs_nonneg _
    simp only [E, Set.piecewise, ite_eq_right hg]
    exact hz σ
  have hgood := hs hp hd hν lo up
  refine ⟨E,hm,hE,?_,?_⟩

  · obtain ⟨hyi,hye,hy,hy'⟩ := lo.gap_moments up hμ hν hC'.le hl hu i
    have he : (∫ σ, Y σ ∂(ν : Measure State)) = 2 * (n:ℝ)^(-1/12:ℝ) := by
      rw [show Y = lo.gap up i from rfl, hye]
      unfold r
      ring
    obtain ⟨hz₁,hz₂⟩ := hb hmax hd n hn
    have hc : ∀ᵐ σ ∂(ν : Measure State),
        (σ ∈ G → |E σ| ≤ Y σ) ∧ (σ ∉ G → |E σ| ≤ Z σ) := by
      filter_upwards [hgood] with σ hσ
      rw [abs_of_nonneg (hE σ)]
      constructor
      · intro hg
        have h : 0 ≤ Y σ := (hσ hg).nonneg hi
        simp only [E, Set.piecewise, ite_eq_left hg, abs_of_nonneg h, le_refl]
      · intro hg
        simp only [E, Set.piecewise, ite_eq_right hg, le_refl]
    obtain ⟨h₁,h₂⟩ := gradient_interpolation hn' hB.le hK.le hG
      (hk hν hmax lo up n hn) hm hyi he hy hy' hz₁ hz₂ hc
    exact eLpNorm_le_of_sq hm h₁ (by positivity) (by positivity) h₂
  · filter_upwards [hgood] with σ hσ a ha m hmem
    by_cases hg : σ ∈ G
    · simp only [E, Set.piecewise, ite_eq_left hg]
      exact ((hσ hg).abs_sub_pinned_le hi ha hmem).trans (le_abs_self (Y σ))
    simp only [E, Set.piecewise, ite_eq_right hg]
    exact hmem.abs_sub_pinned_le_rough hi ha

end LPP.Profile
