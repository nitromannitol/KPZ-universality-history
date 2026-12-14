module

public import LPP.Growth.ConnectStart
import Mathlib.Tactic.Linarith

/-! # The expected maximum over a cost band of starts, p. 70 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p V : ℝ} {h l : ℤ} {N : ℕ}

theorem integrable_freeStartMax (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hl : 0 < l) (N : ℕ) : Integrable (freeStartMax p (price μ p) hl N) (iid μ) := by
  let q := price μ p
  let F (i : ℕ) (ω : Site → ℝ) := freeScore p q hl (translate (i,0) ω)
  have hi (i) : Integrable (F i) (iid μ) :=
    ((iid_translate μ (i,0)).integrable_comp
      (measurable_freeScore p q hl).aestronglyMeasurable).mpr (freeScore_spec hμ hp hl).2.1
  refine (integrable_finsetSum (Finset.range (N+1)) (fun i _ => (hi i).abs)).mono'
    (measurable_freeStartMax p q hl N).aestronglyMeasurable ?_
  filter_upwards with ω
  obtain ⟨i,hi',he⟩ := freeStartMax_attained p q hl N ω
  rw [Real.norm_eq_abs,he]
  exact Finset.single_le_sum (f := fun j => |F j ω|) (fun _ _ => abs_nonneg _)
    (Finset.mem_range.mpr (Nat.lt_succ_of_le hi'))

/-- The origin in row -h is common to every candidate start. Conditioning
on the upper rows permits selection of the best start at cost ≤ 2V. -/
theorem freeStartMax_mean_le (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hh : 0 < h) (hl : 0 < l) (hV : costScale μ p hh ≤ V)
    (hN : N < widthAt μ p hh V) :
    (∫ ω, freeStartMax p (price μ p) hl N ω ∂iid μ) ≤ 2*V := by
  let q := price μ p
  let J := fun ω => (bestStart p q hl N ω : ℤ)
  let a := connectionOrigin μ p hh V 0
  let Y := fun ω => connection p q hh a (J ω) ω
  have hj : ∀ ω, J ω ∈ Ico 0 (0 + widthAt μ p hh V : ℤ) := by
    intro ω
    simp only [J,mem_Ico,zero_add]
    exact ⟨Int.natCast_nonneg _,Int.ofNat_lt.mpr ((bestStart_spec p q hl N ω).1.trans_lt hN)⟩
  have hm := measurable_bestStart p q hl N
  have hi : Integrable Y (iid μ) := integrable_connection_choice hμ p q hh a hm hj
  have hc : -(∫ ω, Y ω ∂iid μ) ≤ 2*V := by
    have hc := (connection_choice_bounds hμ hp hV hm (bestStart_future p q hl N).1 hj
      MeasurableSet.univ (fun _ _ _ => Iff.rfl)).1
    simpa only [setIntegral_univ, probReal_univ, one_mul] using hc
  let F := freeStartMax p q hl N
  have hF : Integrable F (iid μ) := integrable_freeStartMax hμ hp hl N
  let U := freeScore p q (add_pos hh hl)
  have ht := iid_translate μ (a,-h)
  have hU : Measurable U := measurable_freeScore ..
  have hI := (ht.integrable_comp hU.aestronglyMeasurable).mpr
    (freeScore_spec hμ hp (add_pos hh hl)).2.1
  have hu := integral_map_of_stronglyMeasurable (μ := iid μ) ht.measurable hU.stronglyMeasurable
  rw [ht.map_eq] at hu
  have hle : (∫ ω, Y ω + F ω ∂iid μ) ≤ 0 := by
    refine (integral_mono_ae (hi.add hF) hI ?_).trans (hu.symm.trans_le
      (freeScore_spec hμ hp (add_pos hh hl)).2.2.1)
    filter_upwards [freeScore_connection_le hμ hp hh hl a] with ω hw
    change Y ω + freeStartMax p q hl N ω ≤ _
    rw [(bestStart_spec p q hl N ω).2]
    exact hw (J ω) (connection_displacement hμ hp hV (hj ω)).1
  rw [integral_add hi hF] at hle
  change (∫ ω, F ω ∂iid μ) ≤ 2*V
  linarith only [hc,hle]

end LPP.Growth
