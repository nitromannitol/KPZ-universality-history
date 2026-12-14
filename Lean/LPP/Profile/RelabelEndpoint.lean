module

public import LPP.Profile.RelabelPair
public import LPP.Profile.EndpointAverage

/-!
# From relabeling to the signed endpoint formula, p. 55

The last horizontal motion at x and the first vertical motion at x+1 are
paired with opposite orientations. Both the direct and replacement terms
are expressed in the same coordinates before applying the kernel identity.
-/

@[expose] public section
noncomputable section
open MeasureTheory
open scoped NNReal

namespace LPP.Profile

variable {x : ℤ} {F J : Row → ℝ × ℝ → ℝ} {μ : Measure ℝ} [IsProbabilityMeasure μ]

/-- Any observable of the marked row ignores the two overwritten background
entries once the explicit input coordinates are fixed. -/
theorem offPair_marked (h : Row) (x : ℤ) (a : ℝ) (U V : ℝ × ℝ → ℝ) (T : Row → ℝ) :
    OffPair x (fun w p => T (marked h w x a (U p) (V p))) := by
  intro w w' he
  funext p
  apply congrArg T
  funext k
  by_cases hk : k = x
  · subst k
    simp
  by_cases hk' : k = x+1
  · subst k
    simp
  simp only [marked, he k hk hk']

theorem OffPair.ends (hf : OffPair x F) (hj : OffPair x J) :
    OffPair x (fun w => Profile.ends (F w) (J w)) := by
  intro w w' he
  dsimp only
  rw [hf w w' he, hj w w' he]

theorem integral_relabel_ends (hf : OffPair x F) (hj : OffPair x J)
    (hd : Integrable (fun w => ends (F (relabel x w)) (J (relabel x w))
      (w (x+1),w (x+1))) (rowLaw μ))
    (hi : Integrable (fun w => ends (F w) (J w) (w x,w (x+1))) (rowLaw μ)) :
    (∫ w, ends (F (relabel x w)) (J (relabel x w)) (w (x+1),w (x+1)) -
      ends (F w) (J w) (w x,w (x+1)) ∂rowLaw μ) =
    ∫ w, ∫ p, endGap (F w) (J w) p ∂μ.prod μ ∂rowLaw μ :=
  (hf.ends hj).integral_gap hd hi

theorem integral_relabel_endpoint (hμ : ConditionB μ) (hf : OffPair x F) (hj : OffPair x J)
    (hd : Integrable (fun w => ends (F (relabel x w)) (J (relabel x w))
      (w (x+1),w (x+1))) (rowLaw μ))
    (hi : Integrable (fun w => ends (F w) (J w) (w x,w (x+1))) (rowLaw μ))
    {L : ℝ≥0} (hl : ∀ w, LipschitzWith L (F w)) (hm : ∀ w, MaxOutput (J w)) :
    (∫ w, ends (F (relabel x w)) (J (relabel x w)) (w (x+1),w (x+1)) -
      ends (F w) (J w) (w x,w (x+1)) ∂rowLaw μ) =
    -(∫ w, ∫ z, KF μ z.1 z.2 * curl (F w) (J w) z ∂noiseSquare ∂rowLaw μ) := by
  rw [integral_relabel_ends hf hj hd hi, ← integral_neg]
  exact integral_congr_ae (ae_of_all _ fun w => endpoint_identity hμ (hl w) (hm w))

end LPP.Profile
