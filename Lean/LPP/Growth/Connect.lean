module

public import LPP.Growth.ConnectStart
import Mathlib.Tactic.Linarith

/-! # The tail comparison (5.5) on p. 66 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {h l : ℤ} {p V : ℝ}
  (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
  (hh : 0 < h) (hl : 0 < l) {N : ℕ}

include hμ hp

/-- Connection estimate at any cost threshold above the height-h scale. -/
theorem freeStartMax_connection_at (hV : costScale μ p hh ≤ V)
    (hN : N < widthAt μ p hh V) (t : ℝ) :
    (iid μ).real {ω | t + 6*V < freeStartMax p (price μ p) hl N ω} ≤
      2 * (iid μ).real {ω | t < freeScore p (price μ p) (add_pos hl hh) ω} := by
  let q := price μ p
  let J := fun ω => (bestStart p q hl N ω : ℤ)
  let A := {ω | t + 6*V < freeStartMax p q hl N ω}
  let a := connectionOrigin μ p hh V 0
  let D := A ∩ {ω | -(6*V) ≤ connection p q hh a (J ω) ω}
  have hJ : ∀ ω, J ω ∈ Ico 0 (0 + widthAt μ p hh V : ℤ) := by
    intro ω
    simp only [J,mem_Ico,zero_add]
    exact ⟨Int.natCast_nonneg _,Int.ofNat_lt.mpr ((bestStart_spec p q hl N ω).1.trans_lt hN)⟩
  have hF := bestStart_future p q hl N
  have ha : MeasurableSet A := measurableSet_lt measurable_const (measurable_freeStartMax ..)
  have hD : (1/2) * (iid μ).real A ≤ (iid μ).real D :=
    connection_choice_good hμ hp hV (measurable_bestStart ..) hF.1 hJ ha (hF.2 _)
  have he : freeScore p q (add_pos hl hh) = freeScore p q (add_pos hh hl) := by
    congr 1
    exact add_comm l h
  have hid := iid_translate μ (a,-h)
  change (iid μ).real A ≤ 2 * (iid μ).real {ω | t < freeScore p q (add_pos hl hh) ω}
  have hb : (iid μ).real D ≤ (iid μ).real (freeHigh p q (add_pos hh hl) t) := by
    rw [← hid.measureReal_preimage (measurableSet_freeHigh p q (add_pos hh hl) t).nullMeasurableSet]
    refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
    filter_upwards [freeScore_connection_le hμ hp hh hl a] with ω hf
    rintro ⟨hω,hg⟩
    have hj : a ≤ J ω := (connection_displacement hμ hp hV (hJ ω)).1
    refine lt_of_lt_of_le ?_ (hf (J ω) hj)
    change t + 6*V < freeStartMax p q hl N ω at hω
    rw [(bestStart_spec p q hl N ω).2] at hω
    change t < connection p q hh a (J ω) ω + freeScore p q hl (translate (J ω,0) ω)
    change t + 6*V < freeScore p q hl (translate (J ω,0) ω) at hω
    change -(6*V) ≤ connection p q hh a (J ω) ω at hg
    linarith only [hg,hω]
  rw [he]
  change (iid μ).real A ≤ 2 * (iid μ).real (freeHigh p q (add_pos hh hl) t)
  linarith only [hD,hb]

/-- (5.5). The number of allowed starting points is `N+1`. -/
theorem freeStartMax_connection (hN : N < width μ p hh) (t : ℝ) :
    (iid μ).real {ω | t + 6 * costScale μ p hh < freeStartMax p (price μ p) hl N ω} ≤
      2 * (iid μ).real {ω | t < freeScore p (price μ p) (add_pos hl hh) ω} :=
  freeStartMax_connection_at hμ hp hh hl le_rfl hN t

theorem slabTest_connection (hN : N < width μ p hh) (t : ℝ) (d : Site) :
    (iid μ).real (slabTest p (price μ p) hl N (t + 6 * costScale μ p hh) d) ≤
      2 * (iid μ).real {ω | t < freeScore p (price μ p) (add_pos hl hh) ω} := by
  rw [slabTest_law]
  exact freeStartMax_connection hμ hp hh hl hN t

end LPP.Growth
