module

public import LPP.Profile.ArrivalBasic
public import LPP.Profile.SeparationOrigin
public import LPP.Shape.Concentration
public import LPP.Shape.UniformStationary
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Upper tail at a fixed input and output, p. 56

The displacement is the number of steps times a point of the unit simplex.
The expected passage is at most the shape there by superadditivity.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Profile
open Stationary Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {n : ℕ} {i l : ℤ}

private theorem shifted_mean_le (hμ : ConditionB μ) {x y : Site} (h : x ≤ y) :
    meanPassage μ h ≤ realShape μ (((y-x).1 : ℝ), ((y-x).2 : ℝ)) := by
  have hu := sub_nonneg.mpr h
  have he : meanPassage μ h = meanPassage μ hu := by
    have ht := meanPassage_translate μ x hu
    unfold meanPassage passage at ht ⊢
    rw [zero_add,sub_add_cancel] at ht
    exact ht
  rw [he,realShape_lattice hμ _ hu]
  simpa only [expected, Nat.cast_one, div_one, one_smul] using
    expected_div_le_shape hμ hu (n := 1) one_ne_zero

theorem arrival_mean_le (hμ : ConditionB μ) (hn : 0 < n) (hl : l ∈ Icc (i-n) i) :
    meanPassage μ (arrival_order hl) ≤ n * simplex μ (startFraction n i l) := by
  have hu := startFraction_mem hn hl
  let u := startFraction n i l
  let y := -(site l (-(n:ℤ))) - -(site i 0)
  have he : (n : ℝ) • ((u, 1-u) : ℝ × ℝ) = ((y.1 : ℝ),(y.2 : ℝ)) := by
    have hh : (n:ℝ) * u = (i:ℝ) - l := (mul_comm _ _).trans (startFraction_mul hn i l)
    apply Prod.ext <;>
      simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, y, site, Prod.fst_neg,
        Prod.snd_neg, Prod.fst_sub, Prod.snd_sub, Int.cast_neg, Int.cast_sub, Int.cast_zero,
        Int.cast_natCast, mul_sub, mul_one, hh] <;> ring
  have hs := realShape_smul hμ n (Nat.cast_nonneg n) (u,1-u)
    ⟨hu.1,sub_nonneg.mpr hu.2⟩
  rw [he] at hs
  exact (shifted_mean_le hμ (arrival_order hl)).trans_eq hs

theorem integral_routeWeight_le (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hn : 0 < n) (hl : l ∈ Icc (i-n) i) :
    (∫ σ, routeWeight (later n σ) n i l ∂(ν : Measure State)) ≤
      n * simplex μ (startFraction n i l) := by
  have hp := hν.weights_preserving (μ := μ) rfl
  have he := integral_map_of_stronglyMeasurable hp.measurable (μ := (ν : Measure State))
    (measurable_passage (arrival_order hl)).stronglyMeasurable
  rw [hp.map_eq] at he
  simp_rw [routeWeight_eq_passage _ hl]
  rw [← he]
  exact arrival_mean_le hμ hn hl

theorem arrival_single (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hn : 0 < n) (hl : l ∈ Icc (i-n) i) {t : ℝ} (ht : 0 ≤ t) :
    (ν : Measure State).real {σ | n * simplex μ (startFraction n i l) + t <
      routeWeight (later n σ) n i l} ≤ 2 * Real.exp (-2 * t^2 / n) := by
  have hlen : layer (-(site l (-(n:ℤ)))) - layer (-(site i 0)) = n := by simp
  have hlt : layer (-(site i 0)) < layer (-(site l (-(n:ℤ)))) :=
    sub_pos.mp (hlen.symm ▸ Int.natCast_pos.mpr hn)
  have hb := passage_tail hμ (arrival_order hl) hlt ht
  rw [hlen,Int.cast_natCast] at hb
  let A : Set (Site → ℝ) := {ω | t < |passage ω (arrival_order hl) -
    meanPassage μ (arrival_order hl)|}
  have hA : MeasurableSet A := measurableSet_lt measurable_const
    (continuous_abs.measurable.comp ((measurable_passage (arrival_order hl)).sub
      (measurable_const (a := meanPassage μ (arrival_order hl)))))
  have hp := hν.weights_preserving (μ := μ) rfl
  refine (measureReal_mono (μ := (ν : Measure State)) (s₂ := weights ⁻¹' A) ?_).trans ?_
  · intro σ h
    change n * simplex μ (startFraction n i l) + t < routeWeight (later n σ) n i l at h
    rw [routeWeight_eq_passage σ hl] at h
    change t < |passage (weights σ) (arrival_order hl) - meanPassage μ (arrival_order hl)|
    refine lt_of_lt_of_le ?_ (le_abs_self _)
    linarith only [h,arrival_mean_le hμ hn hl]
  · rw [hp.measureReal_preimage hA.nullMeasurableSet]
    exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top hb).trans_eq
      (ENNReal.toReal_ofReal (by positivity))

end LPP.Profile
