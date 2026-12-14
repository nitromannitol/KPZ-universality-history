module

public import LPP.Deficit.Independent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The gain from choosing one of two chains, p. 97 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Deficit
open Layer Priced Shape LowerTail Directional Contact Slab
open scoped Classical


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a b z : Site}
    {d q A c : ℝ} {h : a ≤ b}

theorem first_gap (hμ : ConditionB μ)
    (he : c ≤ (iid μ).real {ω | 1 < score d q A h ω ∧
      score d q A (add_le_add_left h z) ω < -1}) :
    2*c ≤ ∫ ω, |score d q A h ω - score d q A (add_le_add_left h z) ω| ∂iid μ := by
  have hi := ((integrable_score d q A hμ h).sub (integrable_score d q A hμ
    (add_le_add_left h z))).abs
  refine le_trans ?_ (mul_meas_ge_le_integral_of_nonneg (ae_of_all _ (fun _ => abs_nonneg _)) hi 2)
  refine mul_le_mul_of_nonneg_left (he.trans (measureReal_mono ?_)) (by norm_num)
  rintro ω ⟨h₁,h₂⟩
  exact le_trans (show 2 ≤ score d q A h ω - score d q A (add_le_add_left h z) ω by
    linarith only [h₁,h₂]) (le_abs_self _)

theorem next_gap (hμ : ConditionB μ)
    (he : c ≤ (iid μ).real {ω | 1 < score d q A h ω ∧
      score d q A (add_le_add_left h z) ω < -1}) (n : ℕ) :
    2*c ≤ ∫ ω, |oneScore d q A h 0 n ω - oneScore d q A h z n ω| ∂iid μ := by
  let g := fun ω => |score d q A h ω - score d q A (add_le_add_left h z) ω|
  have hg : Measurable g :=
    continuous_abs.measurable.comp ((measurable_score d q A h).sub (measurable_score d q A (add_le_add_left h z)))
  have ht := iid_translate μ (n • (b-a))
  have hr := integral_map_of_stronglyMeasurable (μ:=iid μ) ht.measurable hg.stronglyMeasurable
  rw [ht.map_eq] at hr
  refine (first_gap hμ he).trans_eq (hr.trans ?_)
  refine integral_congr_ae (ae_of_all _ fun ω => ?_)
  dsimp only
  rw [oneScore_as,oneScore_as,translate_score d q A (add_le_add h (le_refl (0:Site))) (n • (b-a)) ω,
    translate_score d q A (add_le_add h (le_refl z)) (n • (b-a)) ω,
    score_congr d q A (add_le_add h (le_refl (0:Site))) h (add_zero _) (add_zero _)]

theorem chains_gap (hμ : ConditionB μ) (hc : 0 ≤ c)
    (hz : layer z = 0) (he : c ≤ (iid μ).real {ω | 1 < score d q A h ω ∧
      score d q A (add_le_add_left h z) ω < -1}) {m : ℕ} (hm : 0 < m) :
    m*c/2 ≤ ∫ ω, |total d q A h 0 (m^2) ω - total d q A h z (m^2) ω| ∂iid μ := by
  have ht (u n) := integrable_total d q A h u hμ n
  have hi (u n) : Integrable (oneScore d q A h u n) (iid μ) :=
    integrable_score d q A hμ _
  refine walk_gain hc hm (fun n ω => total d q A h 0 n ω - total d q A h z n ω)
    (fun n ω => oneScore d q A h 0 n ω - oneScore d q A h z n ω)
    (fun n ω => ?_) (fun n => (ht 0 n).sub (ht z n)) (fun n => (hi 0 n).sub (hi z n))
    (fun n => (measurable_total ..).sub (measurable_total ..))
    (fun n => (measurable_score d q A (step_le h 0 n)).sub (measurable_score ..))
    (indep_next d q A h μ hz) (fun n => ?_) (fun n => ?_) (next_gap hμ he)
  · rw [total_succ,total_succ]; ring
  · rw [integral_sub (ht 0 n) (ht z n),mean_total _ _ _ _ _ hμ,mean_total _ _ _ _ _ hμ,sub_self]
  · rw [integral_sub (hi 0 n) (hi z n),mean_one,mean_one,sub_self]

end LPP.Deficit
