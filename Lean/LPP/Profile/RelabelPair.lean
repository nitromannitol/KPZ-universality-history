module

public import LPP.Profile.RelabelMiddle

/-!
# Independent endpoint sampling on a row, p. 55

At the final motion at x and the initial motion at x+1 the directly
translated noises coincide. The two relabelings of all other coordinates
agree. The replacement motion uses the original, independent noise pair.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Profile

/-- A test of a background row and two explicit endpoint values. -/
def OffPair (x : ℤ) (T : Row → ℝ × ℝ → ℝ) : Prop :=
  ∀ w w', (∀ k, k ≠ x → k ≠ x+1 → w k = w' k) → T w = T w'

variable {x : ℤ} {T : Row → ℝ × ℝ → ℝ} {μ : Measure ℝ} [IsProbabilityMeasure μ]

theorem OffPair.adjacent (h : OffPair x T) (w : Row) :
    T (relabel x w) = T (relabel (x+1) w) :=
  h _ _ fun _ hk _ => relabel_adjacent x w hk

theorem OffPair.resampled (h : OffPair x T) (z : Row × ℝ × ℝ) :
    T (resamplePair x z) = T z.1 :=
  h _ _ fun _ hk hk' => resamplePair_other x z hk hk'

theorem OffPair.shared (h : OffPair x T) :
    OffSite (x+1) (fun w => T w (w x,w x)) := by
  intro w w' he
  dsimp only
  rw [h w w' (fun k _ hk => he k hk), he x (by omega)]

/-- Sampling the endpoint pair after fixing the background row. -/
theorem integral_resamplePair {f : Row → ℝ} (hf : Integrable f (rowLaw μ)) (x : ℤ) :
    (∫ w, f w ∂rowLaw μ) =
      ∫ w, ∫ p, f (resamplePair x (w,p)) ∂μ.prod μ ∂rowLaw μ := by
  have hp := resamplePair_preserving μ x
  have hm : AEStronglyMeasurable f (((rowLaw μ).prod (μ.prod μ)).map (resamplePair x)) := by
    rw [hp.map_eq]
    exact hf.aestronglyMeasurable
  have he := integral_map hp.measurable.aemeasurable hm
  rw [hp.map_eq] at he
  exact he.trans (integral_prod _ (hp.integrable_comp_of_integrable hf))

theorem OffPair.integrable_shared_iff (h : OffPair x T) :
    Integrable (fun w => T (relabel x w) (w (x+1),w (x+1))) (rowLaw μ) ↔
      Integrable (fun w => T w (w x,w x)) (rowLaw μ) := by
  have he := integrable_relabel_iff μ h.shared
  simp only [relabel_left,← h.adjacent] at he
  exact he

theorem OffPair.integral_shared (h : OffPair x T) (μ : Measure ℝ) [IsProbabilityMeasure μ] :
    (∫ w, T (relabel x w) (w (x+1),w (x+1)) ∂rowLaw μ) =
      ∫ w, T w (w x,w x) ∂rowLaw μ := by
  have he := integral_relabel μ h.shared
  simp only [relabel_left,← h.adjacent] at he
  exact he

/-- Once the other sites have been fixed, the two free coordinates have
their original product law. -/
theorem OffPair.integrable_pair (h : OffPair x T)
    (hi : Integrable (fun w => T w (w x,w (x+1))) (rowLaw μ)) :
    Integrable (fun z : Row × ℝ × ℝ => T z.1 z.2) ((rowLaw μ).prod (μ.prod μ)) := by
  have hp := (resamplePair_preserving μ x).integrable_comp_of_integrable hi
  simpa only [Function.comp_def,h.resampled,resamplePair_left,resamplePair_right] using hp

theorem OffPair.integrable_diagonal (h : OffPair x T)
    (hd : Integrable (fun w => T (relabel x w) (w (x+1),w (x+1))) (rowLaw μ)) :
    Integrable (fun z : Row × ℝ × ℝ => T z.1 (z.2.1,z.2.1)) ((rowLaw μ).prod (μ.prod μ)) := by
  have hp := (resamplePair_preserving μ x).integrable_comp_of_integrable
    (h.integrable_shared_iff.mp hd)
  simpa only [Function.comp_def,h.resampled,resamplePair_left] using hp

theorem OffPair.integrable_gap (h : OffPair x T)
    (hd : Integrable (fun w => T (relabel x w) (w (x+1),w (x+1))) (rowLaw μ))
    (hi : Integrable (fun w => T w (w x,w (x+1))) (rowLaw μ)) :
    Integrable (fun z : Row × ℝ × ℝ => T z.1 (z.2.1,z.2.1) - T z.1 z.2)
      ((rowLaw μ).prod (μ.prod μ)) :=
  (h.integrable_diagonal hd).sub (h.integrable_pair hi)

/-- The direct minus replacement endpoint integrals equal the conditional
expectation of a shared-noise test minus an independent-noise test. -/
theorem OffPair.integral_gap (h : OffPair x T)
    (hd : Integrable (fun w => T (relabel x w) (w (x+1),w (x+1))) (rowLaw μ))
    (hi : Integrable (fun w => T w (w x,w (x+1))) (rowLaw μ)) :
    (∫ w, T (relabel x w) (w (x+1),w (x+1)) - T w (w x,w (x+1)) ∂rowLaw μ) =
      ∫ w, ∫ p : ℝ × ℝ, T w (p.1,p.1) - T w p ∂μ.prod μ ∂rowLaw μ := by
  have hs := h.integrable_shared_iff.mp hd
  rw [integral_sub hd hi, h.integral_shared, ← integral_sub hs hi]
  have he := integral_resamplePair (hs.sub hi) x
  simpa only [Pi.sub_apply, h.resampled, resamplePair_left, resamplePair_right] using he

end LPP.Profile
