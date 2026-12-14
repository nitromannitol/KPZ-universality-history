module

public import LPP.ExpTight.Basic
public import LPP.LowerTail.Passage
public import LPP.LowerTail.Secant
public import LPP.Burke.Moment
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Integrability and log-concavity of normalized exponential passage scores -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ExpTight
open Landscape Layer TightGrid FieldLimit Burke

variable {ν : ProbabilityMeasure Landscape.Field} {h m y ε : ℝ} {n : ℕ} {j : ℕ → ℤ}

open LowerTail ProbabilityTheory

variable {a b : Site} {i : ℤ}

private theorem integrable_site (v : Site) :
    Integrable (fun ω => ω v) (iid DV.weights) := by
  have hi : Integrable (fun x => x) DV.weights := by
    simpa only [pow_one,DV.weights] using integrable_unit_moment 1
  exact (measurePreserving_eval_infinitePi (fun _ : Site => DV.weights) v).integrable_comp_of_integrable hi

private theorem integrable_path (π : Path a b) :
    Integrable (fun ω => π.departure ω) (iid DV.weights) := by
  induction π with
  | nil => exact integrable_const _
  | cons e π ih =>
    simp only [Path.departure_cons]
    exact (integrable_site _).add ih

theorem integrable_arrival (ha : a ≤ b) :
    Integrable (fun ω => arrival ω ha) (iid DV.weights) := by
  have hi : Integrable (fun ω => passage ω ha) (iid DV.weights) := by
    let := Fintype.ofFinite (Path a b)
    refine Integrable.mono' (g := fun ω => ∑ π : Path a b, |π.departure ω|) ?_
      (continuous_passage ha).measurable.aestronglyMeasurable ?_
    · exact integrable_finsetSum _ fun π _ => (integrable_path π).abs
    refine .of_forall fun ω => ?_
    obtain ⟨π,hπ⟩ := exists_geodesic ω ha
    rw [Real.norm_eq_abs, ← hπ]
    exact Finset.single_le_sum (f := fun π : Path a b => |π.departure ω|)
      (fun _ _ => abs_nonneg _) (Finset.mem_univ π)
  simp only [arrival_eq_passage]
  exact (hi.add (integrable_site b)).sub (integrable_site a)

theorem arrival_cdf (ha : a ≤ b) :
    CDFLogConcave (iid DV.weights) (fun ω => arrival ω ha) := by
  have he (r : ℝ) : (iid DV.weights).real {ω | arrival ω ha ≤ r} =
      (iid DV.weights).real {ω | passage ω (neg_le_neg ha) ≤ r} := by
    have hm : MeasurableSet {ω | arrival ω ha ≤ r} :=
      measurableSet_le (continuous_arrival ha).measurable measurable_const
    rw [← (iid_halfTurn DV.weights 0).measureReal_preimage hm.nullMeasurableSet]
    congr 1
    ext ω
    simp only [Set.mem_preimage,Set.mem_ofPred_eq,arrival_halfTurn]
  intro r s t ht ht'
  rw [he,he,he]
  exact passage_cdf_logConcave_of_exponential zero_lt_one (neg_le_neg ha) r s t ht ht'

private theorem score_eq (ha : site 0 0 ≤ target n h i)
    (ht : layer (site 0 0) < layer (target n h i)) (ω : Site → ℝ) :
    score n h i ω = (arrival ω ha - 2*(layer (target n h i):ℝ)) / scale n 2 := by
  rw [score,value_eq _ _ _ _ _ ht ha,K]
  simp only [layer_site,Int.cast_zero,sub_zero,zero_mul]

theorem integrable_score (ha : site 0 0 ≤ target n h i)
    (ht : layer (site 0 0) < layer (target n h i)) :
    Integrable (score n h i) (iid DV.weights) := by
  rw [funext (score_eq ha ht)]
  exact ((integrable_arrival ha).sub (integrable_const _)).div_const _

theorem score_cdf (hn : 0 < n) (ha : site 0 0 ≤ target n h i)
    (ht : layer (site 0 0) < layer (target n h i)) :
    CDFLogConcave (iid DV.weights) (score n h i) := by
  let d := 2*(layer (target n h i):ℝ)
  have he (r : ℝ) : {ω | score n h i ω ≤ r} = {ω | arrival ω ha ≤ r * scale n 2 + d} := by
    ext ω
    simp only [Set.mem_ofPred_eq,score_eq ha ht,div_le_iff₀ (scale_pos hn (by norm_num : (0:ℝ)<2)),
      sub_le_iff_le_add,d]
  intro r s t ht₀ ht₁
  rw [he,he,he,show (t*r+(1-t)*s)*scale n 2+d =
    t*(r*scale n 2+d)+(1-t)*(s*scale n 2+d) by ring]
  exact arrival_cdf ha _ _ t ht₀ ht₁

end LPP.ExpTight
