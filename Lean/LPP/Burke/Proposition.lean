module

public import LPP.Burke.Lift
public import LPP.Burke.Stationary
public import LPP.ProfileMeasure.Adjoint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Symmetry of the rescaled exponential input and output, pp. 155–156 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile TightGrid Landscape
open ProfileMeasure (Pair spread lintegral_spread' continuous_reverse)

theorem spread_pairLaw (n : ℕ) (h : ℝ) (hn : 0 < n) {G : Pair → ℝ≥0∞}
    (hG : Measurable G) :
    (∫⁻ q, G q ∂spread (pairLaw n h (1/2))) =
      ENNReal.ofReal |(scale n 2)⁻¹| *
        ∫⁻ f, ∫⁻ w, G (pair n ⌊(n:ℝ)*h/2⌋₊ f w) ∂stack ∂prior := by
  let m := ⌊(n:ℝ)*h/2⌋₊
  let I (f : Row) := ∫⁻ w, G (pair n m f w) ∂stack
  let J (b : ℝ) := ∫⁻ x, I (anchored b x) ∂symmetric
  have hI : Measurable I := (hG.comp (measurable_pair n m)).lintegral_prod_right'
  have hJ : Measurable J := (hI.comp measurable_anchored).lintegral_prod_right'
  have hs : 0 < scale n 2 := by unfold scale; positivity
  rw [lintegral_spread' _ hG]
  simp_rw [spread_at n h hn hG]
  change (∫⁻ a : ℝ, J (scale n 2 * a)) = _ * ∫⁻ f, I f ∂prior
  rw [← lintegral_map hJ (measurable_const_mul _),
    Real.map_volume_mul_left hs.ne',lintegral_smul_measure,
    prior,integrated,lintegral_map hI measurable_anchored]
  exact congrArg (ENNReal.ofReal |(scale n 2)⁻¹| * ·)
    (lintegral_prod _ (hI.comp measurable_anchored).aemeasurable).symm

theorem symmetric_spread (n : ℕ) (h : ℝ) (hn : 0 < n) :
    MeasurePreserving ProfileMeasure.reverse (spread (pairLaw n h (1/2)))
      (spread (pairLaw n h (1/2))) := by
  refine ⟨continuous_reverse.measurable,Measure.ext_of_lintegral _ fun G hG => ?_⟩
  rw [lintegral_map hG continuous_reverse.measurable,
    spread_pairLaw n h hn (G:=fun q => G (ProfileMeasure.reverse q))
      (hG.comp continuous_reverse.measurable),spread_pairLaw n h hn hG]
  have hF : Measurable (Function.uncurry (fun f g => G (profile n f,profile n g))) :=
    hG.comp ((measurable_profile n).prodMap (measurable_profile n))
  have he := reversal ⌊(n:ℝ)*h/2⌋₊ hF
  simp_rw [profile_neg] at he
  exact congrArg (ENNReal.ofReal |(scale n 2)⁻¹| * ·) he.symm

end LPP.Burke
