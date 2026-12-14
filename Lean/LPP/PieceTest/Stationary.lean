module

public import LPP.PieceTest.Fiber
public import LPP.Layer.StationaryWindowVariable
public import LPP.Slab.LocalizationUnion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Short-interval input events under a recovering law -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PieceTest
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

/-- Before the restrictions on the duration are set, the two path bounds
are controlled by one threshold y. -/
def Input (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {U : ℤ} (hU : 0 < U)
    (l : ℤ) (c R θ d η y : ℝ) (σ : State) :=
  (∀ a, Update a σ) ∧ Upper μ p hU l c θ d y (environment σ) ∧
    Modulus μ p hU l c (R+3) η (y*(R+3)^(2+η)) σ

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p C α B : ℝ}
    {ν : ProbabilityMeasure State}

theorem identical (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) {U : ℤ} (hU : 0 < U) :
    ComparableScales μ p p hU hU 1 := by
  have ha := costScale_pos hμ hp hU
  have hw : 0 < (width μ p hU:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp le_rfl)
  have hu : 0 < (U:ℝ) := Int.cast_pos.mpr hU
  exact ⟨le_rfl,(div_self hu.ne').le,(div_self hw.ne').le,(div_self ha.ne').le,by simp⟩

theorem environment_law (hν : RecoveringLaw (iidLaw μ) ν) :
    MeasurePreserving environment (ν : Measure State) (iid μ) :=
  (iid_halfTurn μ 0).comp (hν.weights_preserving rfl)

theorem input_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ d η D e χ : ℝ, 0 < θ ∧ 0 < d ∧ 0 < η ∧ 0 < D ∧ 0 < e ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ ν : ProbabilityMeasure State,
      RecoveringLaw (iidLaw μ) ν → (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) →
      Profile.MaxBound μ p ν C → ∀ {U : ℤ} (hU : 0 < U), IsRecord μ p hU α B →
      ∀ (l : ℤ) (c R y : ℝ), 0 ≤ R → 1 ≤ y →
        (ν : Measure State).real {σ | ¬Input μ p hU l c R θ d η y σ} ≤ D*Real.exp (-e*y^χ) := by
  obtain ⟨θ,d,D₁,e₁,hθ,hd,hD₁,he₁,hup⟩ := upper_variable hμ hp₀ hI hα hB
  obtain ⟨η,D₂,e₂,χ,hη,hD₂,he₂,hχ,hmod⟩ := stationary_window_variable hμ hp₀ hI hC hα hB
  have he := lt_min he₁ he₂
  refine ⟨θ,d,η,D₁+D₂,min e₁ e₂,min 1 χ,hθ,hd,hη,add_pos hD₁ hD₂,he,
    lt_min zero_lt_one hχ,?_⟩
  intro p hp ν hν hdir hm U hU hr l c R y hR hy
  obtain ⟨X,hX,_,hx,hx'⟩ := hup p hp hU hr l c
  obtain ⟨Y,_,_,hY,hY'⟩ := hmod p hp p hp hν hdir hm hU hU
    (identical hμ (hp₀.trans_le hp.1) hU) hr c l (by linarith : 1 ≤ R+3)
  let E := {ω | y < X ω}
  let F := {σ | y < Y σ}
  have hw := environment_law hν
  have hh : {σ | ¬Input μ p hU l c R θ d η y σ} ≤ᵐ[(ν : Measure State)]
      (environment ⁻¹' E ∪ F) := by
    filter_upwards [hν.localRule,hw.quasiMeasurePreserving.ae hx,hY] with σ hs hu ho
    intro hf
    by_contra hn
    have hu' : X (environment σ) ≤ y := le_of_not_gt fun ha => hn (Or.inl ha)
    have ho' : Y σ ≤ y := le_of_not_gt fun ha => hn (Or.inr ha)
    refine hf ⟨hs,Upper.mono hu hu',?_⟩
    intro a ha z hz
    have hh := ho a ha z hz
    simp only [one_pow,mul_one] at hh
    have ht : 0 < (U:ℝ) := Int.cast_pos.mpr hU
    have hδ : 0 ≤ delta (velocity μ p) c (width μ p hU) U a z := by unfold delta; positivity
    exact hh.trans (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right ho' (by positivity)) (Real.rpow_nonneg hδ _))
  refine (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae hh)).trans
    ((measureReal_union_le _ _).trans ?_)
  rw [hw.measureReal_preimage (show MeasurableSet E from
    measurableSet_lt measurable_const hX).nullMeasurableSet,add_mul]
  have hh₁ : Real.exp (-e₁*y) ≤ Real.exp (-min e₁ e₂*y^(min 1 χ)) := by
    simpa only [Real.rpow_one] using exp_power_mono he.le (min_le_left ..) (min_le_left 1 χ) hy
  exact add_le_add ((hx' y (zero_le_one.trans hy)).trans (mul_le_mul_of_nonneg_left hh₁ hD₁.le))
    ((hY' y (zero_le_one.trans hy)).trans (mul_le_mul_of_nonneg_left
      (exp_power_mono he.le (min_le_right ..) (min_le_right 1 χ) hy) hD₂.le))

end LPP.PieceTest
