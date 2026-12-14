module

public import LPP.ThreeBrownian.Pair
public import LPP.ThreeBrownian.Moment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Two independent endpoints and the sixth power for weak ordering -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ThreeBrownian

open Evolution TwoSided BrownianSupport

variable {W : ProbabilityMeasure Curve} {a b x t d ε : ℝ}

open scoped NNReal

def ends (x : ℝ) (w : Curve) := (increment x (x+1) w,increment x (x-1) w)

theorem ends_preserving (hW : IsBrownian W) (x : ℝ) :
    MeasurePreserving (ends x) (W : Measure Curve) (normal.prod normal) := by
  let f := increment x (x+1)
  let g := increment x (x-1)
  have hf : Measurable f := (continuous_increment ..).measurable
  have hg : Measurable g := (continuous_increment ..).measurable
  have he : g ∘ residual x (x+1) = g := by
    funext w
    change (w (x-1)-ramp x (x+1) (x-1) / (x+1-x) * f w) -
      (w x-ramp x (x+1) x / (x+1-x) * f w) = w (x-1)-w x
    simp only [ramp_apply,clip,max_self,max_eq_left (show x-1 ≤ x by linarith)]
    ring
  have hi : IndepFun f g (W : Measure Curve) := by
    have hh := (independent hW (show x < x+1 by linarith)).comp measurable_id hg
    rw [he] at hh
    exact hh
  have h₁ : (W : Measure Curve).map f = normal := by
    simpa [normal] using! (hW.increments x (x+1)).map_eq
  have h₂ : (W : Measure Curve).map g = normal := by
    simpa [normal,show x-1-x = -1 by ring] using! (hW.increments x (x-1)).map_eq
  refine ⟨hf.prodMk hg,?_⟩
  exact (hi.map_prod_eq_prod_map_map hf.aemeasurable hg.aemeasurable).trans
    (congrArg₂ Measure.prod h₁ h₂)

theorem signProduct_mean (hW : IsBrownian W) (x d : ℝ) :
    (∫ z, signProduct x d z ∂law W) =
      (∫ y, test d (-(2*d)) (2*d) y ∂triple normal)^2 := by
  have hh := split_preserving.comp (triple_preserving (ends_preserving hW x))
  let f := test d (-(2*d)) (2*d)
  have hm := test_m d (-(2*d)) (2*d)
  have hi : Integrable (fun y : Trio ℝ × Trio ℝ => f y.1 * f y.2)
      ((triple normal).prod (triple normal)) :=
    bounded_int ((hm.comp measurable_fst).mul (hm.comp measurable_snd))
      (fun _ => abs_prod (abs_alt ..) (abs_alt ..))
  have ht := mean_preserved hh hi
  rw [integral_prod_mul] at ht
  rw [sq]
  exact ht

theorem orderedEvent_bound (hW : IsBrownian W) :
    ∃ C : ℝ, 0 < C ∧ ∀ x d : ℝ, 0 < d → (law W).real (orderedEvent x d) ≤ C*d^6 := by
  refine ⟨1+(16*variation)^2,by positivity,?_⟩
  intro x d hd
  rcases le_total d 1 with hh|hh
  · refine (ordered_le_mean hW x hd).trans ?_
    rw [signProduct_mean hW x d,← sq_abs]
    have hq : |2*d| ≤ 2 := by rw [abs_of_pos (by positivity)]; linarith
    refine (pow_le_pow_left₀ (abs_nonneg _) (cubic hq d) 2).trans ?_
    rw [abs_of_pos (show 0 < 2*d by positivity)]
    linarith only [show 0 ≤ d^6 by positivity]
  exact (measureReal_le_one).trans (one_le_mul_of_one_le_of_one_le
    (le_add_of_nonneg_right (sq_nonneg _)) (one_le_pow₀ hh))

end LPP.ThreeBrownian

