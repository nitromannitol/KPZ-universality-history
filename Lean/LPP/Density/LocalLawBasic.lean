module

public import LPP.Density.BoostSum
public import LPP.Density.FiniteLawHeight

/-!
# The two stationary experiments in (5.3), p. 60

Both experiments use the same marked-ancestor event. To turn replacement
into addition we evaluate the replacement formula at the original weights
plus the two lifts. This uses an event of full probability on which the
formula holds simultaneously for all replacement pairs.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Density
open Profile Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ι : Type*} [DecidableEq ι] {i j : ι}

theorem boostedMass_ofReal (ν : ProbabilityMeasure State) (s : ℕ) (x k : ℤ) (B : ℝ) :
    ENNReal.ofReal (boostedMass ν s x k B) =
      ∫⁻ a, (ν : Measure State) {σ | Boost s x 0 k 0 a.1 a.2 σ} ∂liftSquare B := by
  rw [boostedMass, ofReal_integral_eq_lintegral_ofReal
    (boostProb_integrable ν s x k) (ae_of_all _ fun a => (boostProb_range ν s x k a.1 a.2).1)]
  exact lintegral_congr fun _ => ENNReal.ofReal_toReal (measure_ne_top _ _)

theorem piece_lintegral (hμ : ConditionB μ) (ν : ProbabilityMeasure State) (s : ℕ) (x k : ℤ) :
    piece μ ν 0 k s x univ =
      ∫⁻ a, ENNReal.ofReal (KF μ a.1 a.2) *
        (ν : Measure State) {σ | MarkedPair s x 0 k 0 a.1 a.2 σ} ∂noiseSquare := by
  simpa only [lintegral_one, Measure.restrict_apply_univ] using
    piece_integral ν 0 k hμ (T := fun _ => 1) measurable_const s x

theorem additions_eq_replacePair (hij : i ≠ j) (w : ι → ℝ) (a : ℝ × ℝ) :
    w + additions i j a = replacePair i j (w i + a.1,w j + a.2) w := by
  funext l
  by_cases hi : l = i
  · subst l
    simp [additions,hij]
  by_cases hj : l = j
  · subst l
    simp [additions,hij.symm]
  simp [additions,hi,hj,replacePair_other hi hj]

theorem boosted_iff_of_marked {s : ℕ} {x k : ℤ} {σ : State} {pos : ι → ℤ × ℤ}
    {P : (ι → ℝ) → Prop} (hij : i ≠ j) (hi : pos i = (x,-(s:ℤ)))
    (hj : pos j = (x+1,-(s:ℤ)))
    (h : ∀ a : ℝ × ℝ, P (replacePair i j a (finiteWeights pos σ)) ↔
      MarkedPair s x 0 k 0 a.1 a.2 σ) (a : ℝ × ℝ) :
    P (finiteWeights pos σ + additions i j a) ↔ Boost s x 0 k 0 a.1 a.2 σ := by
  have h₁ : finiteWeights pos σ i = W (-(s:ℤ)) σ x := by simp [finiteWeights,hi]
  have h₂ : finiteWeights pos σ j = W (-(s:ℤ)) σ (x+1) := by simp [finiteWeights,hj]
  rw [additions_eq_replacePair hij, h, h₁, h₂]
  rfl

end LPP.Density
