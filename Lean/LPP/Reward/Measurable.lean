module

public import LPP.Reward.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Locality and measurability of the reward event, pp. 103–105 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reward
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation Deficit LocalKernel
open scoped Classical


open RewardTubes

def noExit (s t : ℤ) (d q A v W y r β R : ℝ) : Set ArrayEnv :=
  {ω | ∀ (a b : Site) (π : Path a b), s ≤ layer a → layer b ≤ t →
    (∃ w, π.Visits w ∧ w ∈ tube v y W β) → ¬ Stays (tube v y W r) π →
    π.centeredArrival ω d q/A ≤ -R*(1+diam v W π)}

theorem reads_noExit (s t : ℤ) (d q A v W y r β R : ℝ) :
    Reads (layers s t) (noExit s t d q A v W y r β R) := by
  have he : ScoreEvent s t (noExit s t d q A v W y r β R) := by
    constructor
    · simp only [noExit,ofPred_forall]
      repeat' (apply MeasurableSet.iInter; intro)
      exact measurableSet_le (((Path.measurable_arrival _).sub measurable_const).sub
        measurable_const |>.div_const _) measurable_const
    intro ω η h
    simp only [noExit,mem_ofPred]
    refine forall_congr' fun a => forall_congr' fun b => forall_congr' fun π =>
      forall_congr' fun ha => forall_congr' fun hb => ?_
    rw [h _ _ ha hb π d q]
  exact ⟨he.1,he.congr⟩

theorem reads_success (s t : ℤ) (d q A v c W y y' r β γ R F₀ Y κ : ℝ) :
    Reads (layers s t) (success s t d q A v c W y y' r β γ R F₀ Y κ) := by
  have h (z : ℝ) : Reads (layers s t)
      {ω | freeMax s t d q A v z W r ω ∈ Icc F₀ Y} :=
    (reads_freeMax s t d q A v z W r measurableSet_Icc).mono inter_subset_right
  have hi : Reads (layers s t) {ω |
      |freeMax s t d q A v y W r ω - freeMax s t d q A v y' W r ω| ≤ κ} := by
    constructor
    · exact measurableSet_le (continuous_abs.measurable.comp
        ((measurable_freeMax ..).sub (measurable_freeMax ..))) measurable_const
    intro ω η he
    have he' (z : ℝ) : freeMax s t d q A v z W r ω = freeMax s t d q A v z W r η :=
      freeMax_congr d q A fun _ hu => he _ hu.2
    simp only [mem_ofPred,he']
  have ha := (reads_limited s t d q A v c W γ R γ (region v W β {y,y'})ᶜ).mono
    inter_subset_right
  have hb (z : ℝ) := reads_noExit s t d q A v W z r β R
  have hc := (ha.inter ((hb y).inter (hb y'))).inter (((h y).inter (h y')).inter hi)
  convert hc using 1
  ext ω
  simp only [noExit,success,Safe,Finset.forall_mem_insert,Finset.mem_singleton,
    forall_eq,mem_inter_iff,mem_ofPred]

end LPP.Reward
