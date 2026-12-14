module

public import LPP.Layer.TailCover
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Either endpoint in the layer window, (7.3), p. 88 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Tube Directional LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {s T : ℤ} {ρ c₀ p q A c z K C L : ℝ} {w : ℕ}

/-- The exceptional event in (7.3). All hypotheses on the path are
deterministic, except for the score using the counted layers. -/
def layerAlarm (s T : ℤ) (v c₀ : ℝ) (w : ℕ) (d q A c z : ℝ) : Set (Site → ℝ) :=
  {ω | ∃ a b : Site, ∃ π : Path a b, s ≤ layer a ∧ layer b ≤ s+T ∧
    (|x v c₀ w a| ≤ 1 ∨ |x v c₀ w b| ≤ 1) ∧
    z < π.centeredArrival ω d q / A + c*diam v w π}

theorem measurableSet_layerAlarm (s T : ℤ) (v c₀ : ℝ) (w : ℕ) (d q A c z : ℝ) :
    MeasurableSet (layerAlarm s T v c₀ w d q A c z) := by
  have hc (P : Prop) : MeasurableSet {_ω : Site → ℝ | P} := by
    by_cases h : P <;> simp [h]
  simp only [layerAlarm, ofPred_exists, ofPred_and]
  refine MeasurableSet.iUnion fun a => MeasurableSet.iUnion fun b =>
    MeasurableSet.iUnion fun π => (hc _).inter ((hc _).inter ((hc _).inter ?_))
  have hm : Measurable fun ω => π.centeredArrival ω d q :=
    (π.measurable_arrival.sub measurable_const).sub measurable_const
  exact measurableSet_lt measurable_const ((hm.div_const _).add measurable_const)

theorem rowAlarm_probability (hT : 0 < T) (hρ : 0 < ρ) (hw : 0 < w) (hc : 0 < c)
    (hk : 1+ρ ≤ K) (hW : (T:ℝ)+w ≤ K*T)
    (h : ∀ γ, (iid μ).real (deviation T ρ γ w p q A c z) ≤ C) :
    (iid μ).real (rowAlarm s T ρ c₀ w p q A c z) ≤ ((rowGrid K).card:ℝ)^2*C := by
  refine (measureReal_mono (rowAlarm_cover hT hρ hw hc hk hW) (measure_ne_top _ _)).trans ?_
  refine (measureReal_biUnion_finset_le _ _).trans ?_
  have hh (ij : ℤ × ℤ) : (iid μ).real (gridAlarm s T ρ c₀ w p q A c z ij) ≤ C := by
    unfold gridAlarm slabAlarm
    rw [(iid_translate μ _).measureReal_preimage (measurableSet_deviation ..).nullMeasurableSet]
    exact h _
  refine (Finset.sum_le_sum (fun i _ => hh i)).trans_eq ?_
  rw [Finset.sum_const,nsmul_eq_mul,Finset.card_product,Nat.cast_mul,sq]

theorem layerAlarm_cover {ω : Site → ℝ} (hω : ∀ u, 0 ≤ ω u)
    (hA : 0 < A) (hc : 0 < c) (hL : q/A ≤ L) (hz : 2*L ≤ z)
    (h : ω ∈ layerAlarm s T (fraction ρ) c₀ w (p-q) q A (c/2) z) :
    ω ∈ rowAlarm s T ρ c₀ w p q A c (z/2) ∪
      halfTurn 0 ⁻¹' rowAlarm (-(s+T)) T ρ (-c₀) w p q A c (z/2) := by
  obtain ⟨a,b,π,ha,hb,hx,hu⟩ := h
  have he : z/2 < π.rowScore ω p q / A + c/2*diam (fraction ρ) w π := by
    rw [Path.rowScore_eq_centeredArrival,sub_div,add_div]
    linarith only [hu,hz,hL,div_nonneg (hω a) hA.le]
  rcases hx with hx | hx
  · exact Or.inl ⟨a,b,π,ha,hb,hx,he⟩
  · right
    refine ⟨-b,-a,turn π,by rw [layer_neg]; omega,by rw [layer_neg]; omega,?_,?_⟩
    · rwa [x_neg,abs_neg]
    · rw [turn_rowScore]
      exact he.trans_le (add_le_add le_rfl (mul_le_mul_of_nonneg_left
        (diam_le_turn ..) (by positivity)))

/-- Union bound for the row grid and its half-turn. Using half the
threshold absorbs the bounded correction between row and arrival scores. -/
theorem layerAlarm_probability (hμ : ConditionB μ)
    (hT : 0 < T) (hρ : 0 < ρ) (hw : 0 < w) (hc : 0 < c) (hC : 0 < C)
    (hA : 0 < A) (hk : 1+ρ ≤ K) (hW : (T:ℝ)+w ≤ K*T) (hL : q/A ≤ L)
    (h : ∀ γ y : ℝ, 0 ≤ y → (iid μ).real (deviation T ρ γ w p q A c y) ≤
      C * Real.exp (-c*y)) (hz : 0 ≤ z) :
    (iid μ).real (layerAlarm s T (fraction ρ) c₀ w (p-q) q A (c/2) z) ≤
      (Real.exp (c*L) + 2*((rowGrid K).card:ℝ)^2*C) * Real.exp (-(c/2)*z) := by
  rw [add_mul]
  rcases le_total (2*L) z with hl | hl
  · refine le_add_of_nonneg_of_le (by positivity) ?_
    let E := rowAlarm s T ρ c₀ w p q A c (z/2)
    let F := rowAlarm (-(s+T)) T ρ (-c₀) w p q A c (z/2)
    have ha : (iid μ).real (layerAlarm s T (fraction ρ) c₀ w (p-q) q A (c/2) z) ≤
        (iid μ).real (E ∪ halfTurn 0 ⁻¹' F) := by
      apply ENNReal.toReal_mono (measure_ne_top _ _)
      apply measure_mono_ae
      filter_upwards [hμ.ae_weights] with ω hω
      exact layerAlarm_cover (fun u => (hω u).1) hA hc hL hl
    refine (ha.trans (measureReal_union_le _ _)).trans ?_
    rw [(iid_halfTurn μ 0).measureReal_preimage (measurableSet_rowAlarm ..).nullMeasurableSet]
    have hu (t : ℤ) (b : ℝ) := rowAlarm_probability (s := t) (c₀ := b) hT hρ hw hc hk hW
      (fun γ => h γ (z/2) (by positivity))
    refine (add_le_add (hu s c₀) (hu (-(s+T)) (-c₀))).trans_eq ?_
    rw [show -c*(z/2) = -(c/2)*z by ring]
    ring
  · refine measureReal_le_one.trans (le_add_of_le_of_nonneg ?_ (by positivity))
    rw [← Real.exp_add]
    exact Real.one_le_exp (by linarith only [mul_le_mul_of_nonneg_left hl hc.le])

end LPP.Layer
