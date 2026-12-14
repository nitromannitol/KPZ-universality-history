module

public import LPP.Layer.SpatialBoth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Four signed comparisons for simultaneous control of the two ends -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open LowerTail Shape Directional Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {d q v W p θ α B R c₀ M L : ℝ}
  {s T : ℤ} {hT : 0 < T}

theorem outputPair_probability (h : ∀ σ : ℝ, |σ| = 1 →
    (iid μ).real {ω | ¬ OutputControl ω d q v c₀ W R s T σ M θ} ≤ L) :
    (iid μ).real {ω | ¬ OutputPair ω d q v c₀ W R s T M θ} ≤ 2*L := by
  let E (σ : ℝ) := {ω | ¬ OutputControl ω d q v c₀ W R s T σ M θ}
  have hh : {ω | ¬ OutputPair ω d q v c₀ W R s T M θ} ⊆ E 1 ∪ E (-1) := by
    intro ω hω
    by_cases he : ω ∈ E 1
    · exact Or.inl he
    · exact Or.inr fun hf => hω ⟨not_not.mp he,hf⟩
  rw [two_mul]
  exact ((measureReal_mono hh (measure_ne_top _ _)).trans (measureReal_union_le _ _)).trans
    (add_le_add (h 1 (by norm_num)) (h (-1) (by norm_num)))

theorem spatial_probability (hμ : ConditionB μ) (hp : (∫ t,t ∂μ) < p)
    (hrec : IsRecord μ p hT α B) (hB : 1 ≤ B) (hθ : θ ∈ Ioc (0:ℝ) α)
    (hM : 0 ≤ M)
    (hcom : ∀ i j : Site, inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s T i →
      inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s T j →
      (T:ℝ)/R ≤ (layer j:ℝ)-layer i → i ≤ j)
    (ho : ∀ σ : ℝ, |σ| = 1 → ∀ (t : ℤ) (c : ℝ),
      (iid μ).real {ω | ¬ OutputControl ω (Shape.slope μ p) (price μ p)
        (fraction (ρ μ p)) c (width μ p hT) R t T σ (M*costScale μ p hT) θ} ≤ L) :
    (iid μ).real {ω | ¬ Spatial μ p hT s c₀ R θ (2*M+B/weightSpread μ) ω} ≤ 4*L := by
  let E (t : ℤ) (c : ℝ) := {ω | ¬ OutputPair ω (Shape.slope μ p) (price μ p)
    (fraction (ρ μ p)) c (width μ p hT) R t T (M*costScale μ p hT) θ}
  have hm (t : ℤ) (c : ℝ) : MeasurableSet (E t c) := (measurableSet_outputPair ..).compl
  have he (t : ℤ) (c : ℝ) : (iid μ).real (E t c) ≤ 2*L :=
    outputPair_probability fun σ hσ => ho σ hσ t c
  refine le_trans (b := (iid μ).real (E s c₀ ∪ halfTurn 0 ⁻¹' E (-(s+T)) (-c₀))) ?_ ?_
  · apply ENNReal.toReal_mono (measure_ne_top _ _)
    apply measure_mono_ae
    filter_upwards [hμ.ae_weights] with ω hω
    intro hh
    by_cases h : ω ∈ E s c₀
    · exact Or.inl h
    · exact Or.inr fun hf => hh (spatial_of_pairs hμ hp hrec hB hθ hM hω hcom (not_not.mp h) hf)
  · refine (measureReal_union_le _ _).trans ?_
    rw [(iid_halfTurn μ 0).measureReal_preimage (hm _ _).nullMeasurableSet]
    exact (add_le_add (he _ _) (he _ _)).trans_eq (by ring)

end LPP.Layer
