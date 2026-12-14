module

public import LPP.DVStrip.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # A countable bad event that covers a failure of agreement -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.DVStrip
open Landscape Layer TightGrid FieldLimit StripLaw StripGrid LimitCut

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h r y x z t : ℝ} {N : ℕ} {a b w i : Site} {ω η : Site → ℝ}

def finish (N : ℕ) (h y : ℝ) := stop N (1/2) 1 h y

def candidate (N : ℕ) (h r y : ℝ) (a w : Site) : Prop :=
  (∃ x : ℝ, |x| ≤ r/2 ∧ a = start N (1/2) 1 h y x) ∧
  a ≤ w ∧ layer a < layer w ∧ w ≤ finish N h y ∧ layer w < layer (finish N h y) ∧
  r < |coord N h y w| ∧ |coord N h y w| ≤ r + mesh N h

def bad (N : ℕ) (h r y : ℝ) : Set (Site → ℝ) :=
  {ω | ∃ a w : Site, candidate N h r y a w ∧
    value N 2 0 2 ω a (finish N h y) =
      value N 2 0 2 ω a w + value N 2 0 2 ω w (finish N h y)}

theorem measurableSet_bad (N : ℕ) (h r y : ℝ) : MeasurableSet (bad N h r y) := by
  simp only [bad,ofPred_exists,ofPred_and]
  refine MeasurableSet.iUnion fun a => MeasurableSet.iUnion fun w =>
    MeasurableSet.inter isClosed_const.measurableSet ?_
  exact (isClosed_eq (continuous_value ..) ((continuous_value ..).add
    (continuous_value ..))).measurableSet

private theorem strict_layer (h : a ≤ b) (hne : a ≠ b) : layer a < layer b := by
  have hs := h.1
  have ht := h.2
  unfold layer
  by_contra! hb
  exact hne (Prod.ext (by omega) (by omega))

theorem stays_of_not_bad (hN : 0 < N) (hh : 0 < h) (hω : ω ∉ bad N h r y)
    (hx : |x| ≤ r/2) (ha : a = start N (1/2) 1 h y x)
    (hi : a ∈ strip N (1/2) 1 h r y)
    (hj : finish N h y ∈ strip N (1/2) 1 h r y) :
    Stays (strip N (1/2) 1 h r y) ω a (finish N h y) := by
  intro p hp w hw
  by_contra hbad
  obtain ⟨j,hj',hl,hr⟩ := first_exit hN hh p hi hbad hw
  have he : j ∉ strip N (1/2) 1 h r y := hl.not_ge
  have hc := hj'
  obtain ⟨l,q,_⟩ := hc
  have h₁ := strict_layer l.le (fun h => he (h ▸ hi))
  have h₂ := strict_layer q.le (fun h => he (h.symm ▸ hj))
  exact hω ⟨a,j,⟨⟨x,hx,ha⟩,l.le,h₁,q.le,h₂,hl,hr⟩,split_value p hp hj' h₁ h₂ N⟩

theorem endpoints_in_strip (hh : 0 < h) (hr : 1 ≤ r) (y : ℝ) :
    ∀ᶠ N : ℕ in atTop, finish N h y ∈ strip N (1/2) 1 h r y ∧
      ∀ x : ℝ, |x| ≤ r/2 → start N (1/2) 1 h y x ∈ strip N (1/2) 1 h r y := by
  have hr' := zero_lt_one.trans_le hr
  have hl : Tendsto (fun N : ℕ => (1+|(1:ℝ)/2|) / space N 1) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop
      (((tendsto_rpow_atTop (by norm_num : (0:ℝ) < 2/3)).comp tendsto_natCast_atTop_atTop).const_mul_atTop zero_lt_one)
  have hp : 0 < h^(2/3:ℝ) := by positivity
  filter_upwards [eventually_gt_atTop 0,
    hl.eventually (gt_mem_nhds (show 0 < r/2*h^(2/3:ℝ) by positivity))] with N hN hB
  have he (s x : ℝ) (hx : |x| ≤ r/2) :
      snap N (1/2) 1 s (h^(2/3:ℝ)*(y+x)) ∈ strip N (1/2) 1 h r y := by
    let a := snap N (1/2) 1 s (h^(2/3:ℝ)*(y+x))
    have ha : |pos N (1/2) 1 a - h^(2/3:ℝ)*(y+x)| ≤ r/2*h^(2/3:ℝ) :=
      ((snap_near N (1/2) 1 s (h^(2/3:ℝ)*(y+x))).error hN zero_lt_one).trans hB.le
    change |pos N (1/2) 1 a / h^(2/3:ℝ) - y| ≤ r
    rw [div_sub' hp.ne',abs_div,abs_of_pos hp,div_le_iff₀ hp]
    rw [abs_le] at ha hx ⊢
    constructor <;> linarith only [ha,mul_le_mul_of_nonneg_left hx.1 hp.le,
      mul_le_mul_of_nonneg_left hx.2 hp.le]
  have hz := he h 0 (by rw [abs_zero]; positivity)
  rw [add_zero] at hz
  exact ⟨hz,he 0⟩

end LPP.DVStrip
