module

public import LPP.SeparationLaw.Edge
public import LPP.SeparationLaw.Segments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Simultaneous control for both children in every experiment of bounded age -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary
open Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {p p₀ p₁ C B K D n : ℝ}

def Controlled (k : ℕ) (Y B : ℝ) (σ : State) : Prop :=
  ∀ s : ℕ, (s:ℝ) ≤ Y → RowControl s 0 B σ ∧ RowControl s k B σ

theorem measurableSet_controlled (k : ℕ) (Y B : ℝ) :
    MeasurableSet {σ | Controlled k Y B σ} := by
  have hc (s : ℕ) (i : ℤ) : MeasurableSet {σ | RowControl s i B σ} := by
    simp only [RowControl,ofPred_forall]
    refine MeasurableSet.iInter fun j => MeasurableSet.iInter fun _ => ?_
    exact measurableSet_le (continuous_abs.measurable.comp
      (((measurable_pi_apply (j+1)).comp (measurable_H (-(s:ℤ)-1))).sub
        ((measurable_pi_apply j).comp (measurable_H (-(s:ℤ)-1))))) measurable_const
  simp only [Controlled,ofPred_forall]
  exact MeasurableSet.iInter fun s => MeasurableSet.iInter fun _ => (hc s 0).inter (hc s k)

theorem controlled_tail (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hK : 0 ≤ K) (hD : 0 < D) :
    ∃ L : ℝ, 0 < L ∧ ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State},
      MaxBound μ p ν C → ∀ {n : ℝ}, 1 ≤ n → ∀ k : ℕ,
        (ν : Measure State).real {σ | ¬ Controlled k (n^K) (L*(1+Real.log n)) σ} ≤
          12*n^(-D) := by
  let A := max |Shape.slope μ p₀| |Shape.slope μ p₁|
  have ha := (abs_nonneg _).trans (le_max_left |Shape.slope μ p₀| |Shape.slope μ p₁|)
  let d := D+2*K
  have hd : 0 < d := add_pos_of_pos_of_nonneg hD (by positivity)
  let L := Real.exp 1*C*(1+d)+A
  refine ⟨L,add_pos_of_pos_of_nonneg (by positivity) ha,?_⟩
  intro p hp ν hm n hn k
  have hs : Shape.slope μ p ∈ Icc (Shape.slope μ p₀) (Shape.slope μ p₁) := by
    rw [← slope_image_Icc hμ hp₀ (hp₀.trans_le hI)]
    exact mem_image_of_mem _ hp
  have hp' : |Shape.slope μ p| ≤ A := abs_le.mpr
    ⟨(neg_le.mpr ((neg_le_abs _).trans (le_max_left ..))).trans hs.1,
      hs.2.trans ((le_abs_self _).trans (le_max_right ..))⟩
  let B := L*(1+Real.log n)
  let E (i : ℤ) := {σ | ¬ ∀ s ≤ ⌊n^K⌋₊, RowControl s i B σ}
  have hn' := zero_lt_one.trans_le hn
  have hk := Real.one_le_rpow hn hK
  have hkn := zero_le_one.trans hk
  have hu (i : ℤ) : (ν : Measure State).real (E i) ≤ 6*n^(-D) := by
    refine (row_control_bound i (edge_tail hm hC hp' hn hd)).trans ?_
    have hf := Nat.floor_le hkn
    have h₁ : (⌊n^K⌋₊:ℝ)+1 ≤ 2*n^K := by linarith only [hf,hk]
    have h₂ : (⌊n^K⌋₊:ℝ)+2 ≤ 3*n^K := by linarith only [hf,hk]
    refine (mul_le_mul_of_nonneg_right (mul_le_mul h₁ h₂ (by positivity) (by positivity))
      (by positivity : 0 ≤ n^(-d))).trans_eq ?_
    calc
      _ = 6*(n^K*n^K*n^(-d)) := by ring
      _ = _ := by rw [← Real.rpow_add hn',← Real.rpow_add hn',
        show K+K+ -d = -D by unfold d; ring]
  have he : {σ | ¬ Controlled k (n^K) B σ} ⊆ E 0 ∪ E k := by
    intro σ hσ
    by_contra h
    have hh := not_or.mp h
    apply hσ
    intro s hs
    have hl := (Nat.le_floor_iff hkn).mpr hs
    exact ⟨(not_not.mp hh.1) s hl,(not_not.mp hh.2) s hl⟩
  exact ((measureReal_mono he (measure_ne_top _ _)).trans (measureReal_union_le ..)).trans
    ((add_le_add (hu 0) (hu k)).trans_eq (by ring))

end LPP.SeparationLaw
