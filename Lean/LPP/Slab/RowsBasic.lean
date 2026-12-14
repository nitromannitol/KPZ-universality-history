module

public import LPP.Directional.Entrance
public import LPP.Directional.BracketFilter
public import LPP.Paths.Crossing
import Mathlib.Tactic.Linarith

/-! # Two-row comparison in Lemma 6.2, p. 72

The recovery field is held fixed, but the centering used for the scores
and the comparisons is the auxiliary label. -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Stationary Directional

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p b q z : ℝ} {s : State}
  {m x y i j : ℤ} {hm : 0 < m} {a d : ℕ}

/-- Moving the target to the right decreases the difference of scores. -/
theorem endpoint_diff_antitone (ω : Site → ℝ) (b q : ℝ) (hm : 0 < m)
    (hxy : x ≤ y) (hyi : y ≤ i) (hij : i ≤ j) :
    endpointValue ω b q hm (hxy.trans (hyi.trans hij)) -
        endpointValue ω b q hm (hyi.trans hij) ≤
      endpointValue ω b q hm (hxy.trans hyi) - endpointValue ω b q hm hyi := by
  have hn : Northwest (x,0) (y,0) := ⟨hxy,le_rfl⟩
  have ht : Northwest (i,m-1) (j,m-1) := ⟨hij,le_rfl⟩
  have h := passage_four_point ω hn ht
    ⟨hxy.trans (hyi.trans hij),by dsimp; omega⟩ ⟨hyi,by dsimp; omega⟩
  simp only [endpointValue,rowValue]
  linarith only [h]

/-- A lower bound at a prescribed displacement from the fixed endpoint. -/
def lowScore (b q : ℝ) (hm : 0 < m) (x : ℤ) (a : ℕ) (z : ℝ) (s : State) : Prop :=
  -z ≤ endpointValue (weights s) b q hm
    (show x ≤ x + (a:ℤ) from le_add_of_nonneg_right (Int.natCast_nonneg a))

/-- The upper bound at the moving endpoint, simultaneous over all targets. -/
def upperScore (b q : ℝ) (hm : 0 < m) (x : ℤ) (z : ℝ) (s : State) : Prop :=
  ∀ (y : ℤ) (hy : x ≤ y), endpointValue (weights s) b q hm hy ≤ z

/-- Positive deviation. The right endpoint of the new interval is deterministic. -/
theorem rows_pos (hs : DirectedState μ p s) (hxy : x ≤ y)
    (hu : upperScore b q hm x z s) (ha : lowScore b q hm y a z s)
    (hd : lowScore b q hm y d z s) (hg : 2*z < centered b q (x,0) (y,0) s) :
    entryColumn m x s < y + (a:ℤ) ∧
    0 < centered b q (entryColumn m x s,m) (y+(d:ℤ),m) s := by
  have he := endpoint_entry_eq hs.1 b q hm
    (recovering_reaches_row hs.1 (fun γ hγ v hv => (hs.2 γ hγ v hv).1) m x)
  have hya : y ≤ y + (a:ℤ) := by omega
  have hyd : y ≤ y + (d:ℤ) := by omega
  constructor
  · by_contra! h
    have hc := endpoint_diff_antitone (weights s) b q hm hxy hya h
    have hl := endpoint_le_centered hs.1 b q hm (hya.trans h)
    have ht := centered_add b q s (x,0) (y,0) (entryColumn m x s,m)
    unfold lowScore at ha
    linarith only [he,hc,hl,ht,hg,ha,hu _ (hxy.trans hya)]
  · have hl := endpoint_le_centered hs.1 b q hm hyd
    have ht := centered_add b q s (x,0) (y,0) (y+(d:ℤ),m)
    have hv := centered_add b q s (x,0) (entryColumn m x s,m) (y+(d:ℤ),m)
    unfold lowScore at hd
    linarith only [he,hl,ht,hv,hg,hd,hu _ (entryColumn_ge m x s)]

/-- Negative deviation. The left endpoint of the new interval is deterministic.
The final increment is written in the direction toward that endpoint. -/
theorem rows_neg (hs : DirectedState μ p s) (hxy : x ≤ y)
    (hu : upperScore b q hm y z s) (ha : lowScore b q hm x a z s)
    (hd : lowScore b q hm x d z s) (hg : 2*z < centered b q (y,0) (x,0) s) :
    x + (d:ℤ) < entryColumn m y s ∧
    0 < centered b q (entryColumn m y s,m) (x+(a:ℤ),m) s := by
  have he := endpoint_entry_eq hs.1 b q hm
    (recovering_reaches_row hs.1 (fun γ hγ v hv => (hs.2 γ hγ v hv).1) m y)
  have hxa : x ≤ x + (a:ℤ) := by omega
  have hy := entryColumn_ge m y s
  constructor
  · by_contra! h
    have hc := endpoint_diff_antitone (weights s) b q hm hxy hy h
    have hl := endpoint_le_centered hs.1 b q hm (hxy.trans hy)
    have ht := centered_add b q s (y,0) (x,0) (entryColumn m y s,m)
    unfold lowScore at hd
    linarith only [he,hc,hl,ht,hg,hd,hu _ (hy.trans h)]
  · have hl := endpoint_le_centered hs.1 b q hm hxa
    have ht := centered_add b q s (y,0) (x,0) (x+(a:ℤ),m)
    have hv := centered_add b q s (y,0) (entryColumn m y s,m) (x+(a:ℤ),m)
    unfold lowScore at ha
    linarith only [he,hl,ht,hv,hg,ha,hu _ hy]

end LPP.Slab
