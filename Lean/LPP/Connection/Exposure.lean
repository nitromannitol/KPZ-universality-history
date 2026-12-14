module

public import LPP.Connection.Force
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Two-stage exposure for a connection, pp. 107–108 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Connection
open Layer Priced Shape Slab LowerTail Directional Contact BlockDensity LocalKernel RewardTubes RewardTrial

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {S U : Set Site}
  {G G₀ G₁ Z : Set ArrayEnv} {r b : ℝ} {s t : ℤ}

/-- The first full sample also supplies all remaining fresh weights.
Expose the second tube only after the first sample has been chosen. -/
theorem splice_lower (S : Set Site) (hG : MeasurableSet G) (hZ : MeasurableSet Z)
    (hb : 0 ≤ b) (hh : ∀ ω ∈ G, b ≤ (iid μ).real (test S ω Z)) :
    (iid μ).real G * b ≤ (iid μ).real Z := by
  have hp := splice_preserving μ S
  have h : ENNReal.ofReal b * iid μ G ≤ iid μ Z := by
    calc
      _ = ∫⁻ ω, G.indicator (fun _ => ENNReal.ofReal b) ω ∂iid μ := by
        rw [lintegral_indicator hG,setLIntegral_const]
      _ ≤ ∫⁻ ω, iid μ (test S ω Z) ∂iid μ := by
        apply lintegral_mono
        intro ω
        by_cases hω : ω ∈ G
        · rw [indicator_of_mem hω]
          exact (ENNReal.ofReal_le_ofReal (hh ω hω)).trans_eq
            (ofReal_measureReal (measure_ne_top _ _))
        rw [indicator_of_notMem hω]
        exact bot_le
      _ = (iid μ).prod (iid μ) (splice S ⁻¹' Z) :=
        (Measure.prod_apply (hZ.preimage hp.measurable)).symm
      _ = iid μ Z := hp.measure_preimage hZ.nullMeasurableSet
  have hh' := ENNReal.toReal_mono (measure_ne_top _ _) h
  rw [ENNReal.toReal_mul,ENNReal.toReal_ofReal hb,mul_comm] at hh'
  exact hh'

theorem measurable_test (U : Set Site) (ω : ArrayEnv) (h : MeasurableSet Z) :
    MeasurableSet (test U ω Z) := by
  have h' : Reads univ Z := ⟨h,fun _ _ he => by
    have hh := funext fun a => he a (mem_univ _)
    rw [hh]⟩
  exact (reads_test U ω h').1

def exterior (μ : Measure ℝ) [IsProbabilityMeasure μ] (U : Set Site)
    (r : ℝ) (G₀ G₁ : Set ArrayEnv) :=
  tolerable μ U (r^2) G₀ ∩ tolerable μ U (r^2) G₁

theorem exterior_good (h : s ≤ t) (hr : 0 < r) (U : Set Site)
    (h₀ : Reads (layers s (midpoint s t)) G₀) (h₁ : Reads (layers (midpoint s t) t) G₁)
    (hf₀ : (iid μ).real G₀ᶜ ≤ r^4) (hf₁ : (iid μ).real G₁ᶜ ≤ r^4) :
    Reads (layers s t \ U) (exterior μ U r G₀ G₁) ∧
    (iid μ).real (exterior μ U r G₀ G₁)ᶜ ≤ 2*r^2 := by
  have hm := midpoint_bounds h
  have hh : (r^2)^2 = r^4 := (pow_mul r 2 2).symm
  refine ⟨(reads_tolerable μ U (r^2) h₀ |>.mono ?_).inter
    ((reads_tolerable μ U (r^2) h₁).mono ?_),inter_failure
    (exterior_failure (sq_pos_of_pos hr) U h₀ (hf₀.trans_eq hh.symm))
    (exterior_failure (sq_pos_of_pos hr) U h₁ (hf₁.trans_eq hh.symm))⟩
  · exact fun _ ha => ⟨⟨ha.1.1,ha.1.2.trans hm.2⟩,ha.2⟩
  · exact fun _ ha => ⟨⟨hm.1.trans_lt ha.1.1,ha.1.2⟩,ha.2⟩


end LPP.Connection
