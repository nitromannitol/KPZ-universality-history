module

public import LPP.Growth.ConnectBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Connecting to a starting column chosen from the future, p. 66

We formulate conditional estimates by testing against every measurable
event determined by rows of nonnegative height.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {h : ℤ} {p q V : ℝ}
  {J : (Site → ℝ) → ℤ} {A : Set (Site → ℝ)}

/-- The choice of column only uses rows at heights at least zero. -/
def FutureChoice (J : (Site → ℝ) → ℤ) : Prop :=
  ∀ ω η, (∀ v : Site, 0 ≤ v.2 → ω v = η v) → J ω = J η

/-- An event determined by the rows at heights at least zero. -/
def FutureEvent (A : Set (Site → ℝ)) : Prop :=
  ∀ ω η, (∀ v : Site, 0 ≤ v.2 → ω v = η v) → (ω ∈ A ↔ η ∈ A)

private theorem measurable_choice {X : ℤ → (Site → ℝ) → ℝ} (hX : ∀ j, Measurable (X j))
    (hJ : Measurable J) : Measurable (fun ω => X (J ω) ω) := by
  have he : Measurable (fun z : ℤ × (Site → ℝ) => X z.1 z.2) :=
    measurable_from_prod_countable_right hX
  exact he.comp (hJ.prodMk measurable_id)

theorem measurable_connection_choice (p q : ℝ) (hh : 0 < h) (a : ℤ) (hJ : Measurable J) :
    Measurable (fun ω => connection p q hh a (J ω) ω) :=
  measurable_choice (measurable_connection p q hh a) hJ

theorem integrable_connection_choice (hμ : ConditionB μ) (p q : ℝ) (hh : 0 < h) (a : ℤ)
    (hJ : Measurable J) {lo hi : ℤ} (hmem : ∀ ω, J ω ∈ Ico lo hi) :
    Integrable (fun ω => connection p q hh a (J ω) ω) (iid μ) := by
  refine (integrable_finsetSum (Finset.Ico lo hi)
    (fun j _ => (integrable_connection hμ p q hh a j).abs)).mono'
      (measurable_connection_choice p q hh a hJ).aestronglyMeasurable ?_
  filter_upwards with ω
  rw [Real.norm_eq_abs]
  exact Finset.single_le_sum (f := fun j => |connection p q hh a j ω|)
    (fun _ _ => abs_nonneg _) (Finset.mem_Ico.mpr (hmem ω))

theorem setIntegral_future_choice_le (hrows : FutureChoice J) (ha : MeasurableSet A)
    (hA : FutureEvent A) (X : ℤ → (Site → ℝ) → ℝ)
    (hm : Measurable (fun ω => X (J ω) ω))
    (hi : Integrable (fun ω => X (J ω) ω) (iid μ))
    (hX : ∀ j ω η, X j (joinRows 0 (ω,η)) = X j ω)
    {C : ℝ} (hub : ∀ η, (∫ ω, X (J η) ω ∂iid μ) ≤ C) :
    (∫ ω in A, X (J ω) ω ∂iid μ) ≤ (iid μ).real A * C := by
  let F := joinRows 0 ∘ Prod.swap
  have hj : MeasurePreserving F ((iid μ).prod (iid μ)) (iid μ) :=
    (joinRows_preserving μ 0).comp Measure.measurePreserving_swap
  let Y := A.indicator (fun ω => X (J ω) ω)
  have hY : Measurable Y := hm.indicator ha
  have hI := (hj.integrable_comp hY.aestronglyMeasurable).mpr (hi.indicator ha)
  have he : (∫ ω, Y ω ∂iid μ) = ∫ η, ∫ ω, Y (F (η,ω)) ∂iid μ ∂iid μ := by
    have he := integral_map_of_stronglyMeasurable hj.measurable
      (μ := (iid μ).prod (iid μ)) hY.stronglyMeasurable
    rw [hj.map_eq] at he
    exact he.trans (integral_prod _ hI)
  rw [← integral_indicator ha, he, ← smul_eq_mul, ← integral_indicator_const _ ha]
  apply integral_mono hI.integral_prod_left ((integrable_const _).indicator ha)
  intro η
  have hj' (ω) : J (F (η,ω)) = J η :=
    hrows _ _ (fun _ hv => ite_eq_right (not_lt.mpr hv))
  have ha' (ω) : F (η,ω) ∈ A ↔ η ∈ A :=
    hA _ _ (fun _ hv => ite_eq_right (not_lt.mpr hv))
  by_cases hη : η ∈ A
  · rw [indicator_of_mem hη]
    refine Eq.trans_le ?_ (hub η)
    apply integral_congr_ae
    filter_upwards with ω
    change Y (F (η,ω)) = _
    unfold Y
    rw [indicator_of_mem ((ha' ω).mpr hη), hj']
    exact hX _ _ _
  · rw [indicator_of_notMem hη]
    apply integral_nonpos
    intro ω
    change Y (F (η,ω)) ≤ 0
    unfold Y
    rw [indicator_of_notMem (mt (ha' ω).mp hη)]

variable (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) {hh : 0 < h}
  (hV : costScale μ p hh ≤ V) {d : ℤ} (hJ : Measurable J) (hrows : FutureChoice J)
  (hmem : ∀ ω, J ω ∈ Ico d (d + widthAt μ p hh V))
  (ha : MeasurableSet A) (hA : FutureEvent A)

include hμ hp hV hJ hrows hmem ha hA

theorem connection_choice_bounds_sharp :
    let a := connectionOrigin μ p hh V d;
    -(∫ ω in A, connection p (price μ p) hh a (J ω) ω ∂iid μ) ≤ (iid μ).real A * (2*V) ∧
      (∫ ω in A, |connection p (price μ p) hh a (J ω) ω| ∂iid μ) ≤
        (iid μ).real A * (2*V + freeAbsMean μ p hh) := by
  intro a
  have hm := measurable_connection_choice p (price μ p) hh a hJ
  have hi := integrable_connection_choice hμ p (price μ p) hh a hJ hmem
  constructor
  · rw [← integral_neg]
    exact setIntegral_future_choice_le hrows ha hA
      (fun j ω => -connection p (price μ p) hh a j ω) hm.neg hi.neg
      (fun j ω η => congrArg Neg.neg (connection_joinRows ..)) (fun η => by
        rw [integral_neg]
        exact (connection_bounds hμ hp hV (hmem η)).1)
  · exact setIntegral_future_choice_le hrows ha hA
      (fun j ω => |connection p (price μ p) hh a j ω|)
      (continuous_abs.measurable.comp hm) hi.abs
      (fun j ω η => congrArg abs (connection_joinRows ..))
      (fun η => (connection_bounds_sharp hμ hp hV (hmem η)).2)

theorem connection_choice_negPart :
    let a := connectionOrigin μ p hh V d;
    (∫ ω in A, (connection p (price μ p) hh a (J ω) ω)⁻ ∂iid μ) ≤
      (iid μ).real A * (2*V + freeAbsMean μ p hh) := by
  intro a
  have hi : Integrable (fun ω => connection p (price μ p) hh a (J ω) ω) ((iid μ).restrict A) :=
    (integrable_connection_choice hμ p (price μ p) hh a hJ hmem).integrableOn
  refine le_trans ?_ (connection_choice_bounds_sharp hμ hp hV hJ hrows hmem ha hA).2
  exact integral_mono (hi.neg.sup (integrable_const _)) hi.abs
    (fun _ => sup_le (neg_le_abs _) (abs_nonneg _))

theorem connection_choice_bounds :
    let a := connectionOrigin μ p hh V d;
    -(∫ ω in A, connection p (price μ p) hh a (J ω) ω ∂iid μ) ≤ (iid μ).real A * (2*V) ∧
      (∫ ω in A, |connection p (price μ p) hh a (J ω) ω| ∂iid μ) ≤ (iid μ).real A * (3*V) := by
  have hb := connection_choice_bounds_sharp hμ hp hV hJ hrows hmem ha hA
  refine ⟨hb.1,hb.2.trans (mul_le_mul_of_nonneg_left ?_ measureReal_nonneg)⟩
  linarith only [(freeAbsMean_le_scale hμ hp hh).trans hV]

theorem connection_choice_good :
    (1/2) * (iid μ).real A ≤ (iid μ).real (A ∩ {ω | -(6*V) ≤
      connection p (price μ p) hh (connectionOrigin μ p hh V d) (J ω) ω}) := by
  let a := connectionOrigin μ p hh V d
  let Y := fun ω => connection p (price μ p) hh a (J ω) ω
  let B := A.indicator (fun ω => |Y ω|)
  have hB : Integrable B (iid μ) :=
    (integrable_connection_choice hμ p (price μ p) hh a hJ hmem).abs.indicator ha
  have hm := mul_meas_ge_le_integral_of_nonneg
    (ae_of_all _ fun ω => indicator_nonneg (fun _ _ => abs_nonneg _) ω) hB (6*V)
  have hv := (costScale_pos hμ hp hh).trans_le hV
  have hb : (iid μ).real {ω | 6*V ≤ B ω} ≤ (iid μ).real A / 2 := by
    apply le_of_mul_le_mul_left _ (show 0 < 6*V by positivity)
    refine hm.trans ?_
    rw [integral_indicator ha]
    exact (connection_choice_bounds hμ hp hV hJ hrows hmem ha hA).2.trans_eq (by ring)
  let D := A ∩ {ω | -(6*V) ≤ Y ω}
  have hc : (iid μ).real A ≤ (iid μ).real {ω | 6*V ≤ B ω} + (iid μ).real D := by
    refine le_trans (measureReal_mono ?_) (measureReal_union_le _ _)
    intro ω hω
    by_cases hy : -(6*V) ≤ Y ω
    · exact Or.inr ⟨hω,hy⟩
    · left
      change 6*V ≤ B ω
      unfold B
      rw [indicator_of_mem hω]
      exact le_trans (by linarith only [hy]) (neg_le_abs _)
  change (1/2) * (iid μ).real A ≤ (iid μ).real D
  linarith only [hb,hc]

end LPP.Growth
