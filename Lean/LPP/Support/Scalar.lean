module

public import LPP.Support.InterpolationTime
public import LPP.Support.Heat
public import LPP.Support.TensorBasic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Gaussian extrapolation on the line

Apply the maximum principle to the logarithms of three heat flows.
Translations preserve the distance penalty. The first-order conditions
absorb the nonlinear terms, uniformly in the additive error.
-/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory

namespace LPP.Support.Interpolation

def logHeat (f : ℝ → ℝ) (b t x : ℝ) := Real.log (heat f t x) + b

variable {ε : ℝ} {f : ℝ → ℝ}

theorem logHeat_flow (hε : 0 < ε) (hf : Continuous f)
    (hb : ∀ x, f x ∈ Icc ε 1) (b : ℝ) : LogFlow (logHeat f b) := by
  have h₀ (x) : f x ∈ Icc (0:ℝ) 1 := ⟨hε.le.trans (hb x).1,(hb x).2⟩
  have hp (t x) : 0 < heat f t x := hε.trans_le (heat_bounds hf hb t x).1
  have hs (t : ℝ) (ht : 0 < t) (x : ℝ) :
      HasDerivAt (logHeat f b t) (deriv (heat f t) x / heat f t x) x := by
    obtain ⟨u,_,hu,_⟩ := heat_derivs hf h₀ ht x
    rw [hu.deriv]
    exact (hu.log (hp t x).ne').add_const b
  refine ⟨((heat_continuous hf h₀).log (fun p => (hp p.1 p.2).ne')).add continuous_const,
    ⟨|Real.log ε|+|b|,by positivity,?_⟩,?_,?_⟩
  · intro t x
    refine (abs_add_le _ _).trans (add_le_add ?_ le_rfl)
    rw [abs_of_nonpos (Real.log_nonpos (hp t x).le (heat_bounds hf hb t x).2)]
    exact (neg_le_neg (Real.log_le_log hε (heat_bounds hf hb t x).1)).trans (neg_le_abs _)
  · intro t ht x
    rw [(hs t ht x).deriv]
    exact hs t ht x
  · intro t ht x
    obtain ⟨u,v,hu,hv,hT⟩ := heat_derivs hf h₀ ht x
    have he : deriv (logHeat f b t) = fun y => deriv (heat f t) y / heat f t y :=
      funext fun y => (hs t ht y).deriv
    rw [he]
    refine ⟨_,hv.div hu (hp t x).ne',?_⟩
    rw [hu.deriv]
    convert! (hT.log (hp t x).ne').add_const b using 1
    have hx := (hp t x).ne'
    field_simp
    rw [hu.deriv]
    ring

theorem at_one (f : ℝ → ℝ) (b : ℝ) :
    logHeat f b 1 0 = Real.log (∫ x, f x ∂gaussianReal 0 1) + b := by
  simp [logHeat,heat]

theorem scalar : ScalarComparison := by
  intro ε hε f g h b hf hg hh hfb hgb hhb h₀
  by_contra! hbad
  let e := 128 * (Real.log (∫ z, g z ∂gaussianReal 0 1) +
    Real.log (∫ y, h y ∂gaussianReal 0 1)) - (Real.log (∫ x, f x ∂gaussianReal 0 1) + b)
  have he : 0 < e := sub_pos.mpr hbad
  let d := min 1 (e/32)
  have hd : d ∈ Ioc (0:ℝ) 1 := ⟨by unfold d; positivity,min_le_left _ _⟩
  have hi : ∀ z y, gap (logHeat f b) (logHeat g 0) (logHeat h 0) d 0 z y ≤ 0 := by
    intro z y
    simp only [gap,logHeat,heat_zero,penalty,add_zero,one_mul]
    linarith only [h₀ z y,mul_nonneg hd.1.le (show 0 ≤ 8+z^2+y^2 by positivity)]
  have hw := comparison (logHeat_flow hε hf hfb b) (logHeat_flow hε hg hgb 0)
    (logHeat_flow hε hh hhb 0) hd hi (show (1:ℝ) ∈ Icc 0 1 by simp) 0 0
  simp only [gap,penalty,mul_zero,sub_zero,at_one,add_zero] at hw
  have hde : d ≤ e/32 := min_le_right _ _
  unfold e at he hde
  linarith only [hde,hw,he]

end LPP.Support.Interpolation
