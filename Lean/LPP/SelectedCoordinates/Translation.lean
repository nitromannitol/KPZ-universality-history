module

public import LPP.SelectedCoordinates.Project
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # The translation identity in selected coordinates, (11.5) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal NNReal

namespace LPP.SelectedCoordinates
open Stationary Profile

variable {ι : Type*} {n : ℕ} {d : ℝ} {r : ι → ℤ} {j l : ℤ}
variable [Fintype ι] [DecidableEq ι] {F G : (ι → ℝ) → ℝ}
    {μ : Measure ℝ} [IsProbabilityMeasure μ] {v C K B : ℝ}

def gradientRow (n : ℕ) (d : ℝ) (r : ι → ℤ) (G : (ι → ℝ) → ℝ) (b : ι) : Row → ℝ :=
  testPartial G b ∘ Y n d r

def displaced (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (n : ℕ) (d : ℝ) (r : ι → ℤ) (G : (ι → ℝ) → ℝ) (j : ℤ) : ℝ :=
  ∑ b, (action μ ν j (r b) (gradientRow n d r G b) -
    action μ ν j 0 (gradientRow n d r G b))

omit [Fintype ι] [DecidableEq ι] in
theorem action_mul (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (j l : ℤ) (T : Row → ℝ) (c : ℝ) :
    action μ ν j l (fun h => c * T h) = c * action μ ν j l T := by
  simp only [action,signedD,integral_const_mul,mul_sub]

theorem action_partial (ν : ProbabilityMeasure State) (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hg : ContDiff ℝ 1 G) (n : ℕ) (d : ℝ) (r : ι → ℤ) (j : ℤ) (b : ι) (t : Bool) :
    action μ ν j (locations r (b,t)) (rowPartial (locations r) (G ∘ project n d r) (b,t)) =
      polarity t / Real.sqrt n *
        action μ ν j (locations r (b,t)) (gradientRow n d r G b) := by
  rw [← action_mul]
  congr 1
  funext h
  rw [rowPartial,partial_project hg,project_row]
  rfl

/-- The two oriented endpoints replace the finitely supported sum over l. -/
theorem translation (R : Realization μ v) (hμ : ConditionB μ)
    (hd : deriv (Shape.simplex μ) v = d) (n : ℕ) (r : ι → ℤ) (j : ℤ)
    (hg : ContDiff ℝ 1 G) (hb : ∀ b y, |testPartial G b y| ≤ K) :
    (∫ s, ∫ q in (0:ℝ)..1, J j s *
        G (Y n d r (H 0 s) + changeY n r j q s) ∂volume ∂(R.ν : Measure State)) -
      d * (∫ s, G (Y n d r (H 0 s)) ∂(R.ν : Measure State)) =
        displaced μ R.ν n d r G j / Real.sqrt n := by
  let T := G ∘ project n d r
  let L := fun _ : ι × Bool => ((Real.sqrt n)⁻¹ * K).toNNReal
  have ht := hg.comp (smooth_project n d r)
  have hbound (x : ι × Bool → ℝ) (i : ι × Bool) : |testPartial T i x| ≤ L i := by
    rcases i with ⟨b,t⟩
    have hp : |polarity t| = 1 := by cases t <;> simp [polarity]
    unfold T
    rw [partial_project hg,abs_mul,abs_div,hp,abs_of_nonneg (Real.sqrt_nonneg _),one_div]
    exact le_trans (mul_le_mul_of_nonneg_left (hb b _) (by positivity)) (Real.le_coe_toNNReal _)
  have hs (u : ι × Bool → ℝ) (c : ℝ) : T (fun k => u k + c) = T u :=
    congrArg G (project_shift ..)
  have h := R.translation_identity hμ j (locations r) ht L hbound hs
  rw [hd,Finset.sum_filter,Finset.sum_filter,← Finset.sum_sub_distrib] at h
  simp only [← translate_Y]
  refine h.trans ?_
  rw [Fintype.sum_prod_type,displaced,Finset.sum_div]
  refine Finset.sum_congr rfl fun b _ => ?_
  have he (l : ℤ) (T : Row → ℝ) :
      (if j < l then signedD μ R.ν j l T else 0) -
      (if l < j then signedD μ R.ν l j T else 0) = action μ R.ν j l T := by
    unfold action
    congr 1
    · split
      · rfl
      exact (signedD_reverse μ R.ν (le_of_not_gt ‹_›) T).symm
    split
    · rfl
    exact (signedD_reverse μ R.ν (le_of_not_gt ‹_›) T).symm
  rw [Fintype.sum_bool,he,he,action_partial _ _ hg,action_partial _ _ hg]
  simp only [locations,polarity,ite_true,Bool.false_eq_true,ite_false]
  ring

end LPP.SelectedCoordinates
