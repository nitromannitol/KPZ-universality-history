module

public import LPP.Slab.HighScore
public import LPP.Slab.Middle
public import LPP.Slab.TreePair
public import LPP.Slab.PairCover
public import LPP.Slab.HighTubeBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # High connections for all admissible pairs, p. 79 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open LowerTail Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ} {H s : ℤ}

variable {D F : ℝ}

/-- Cover the start and end intervals by finitely many pairs of blocks.
For each pair, join two trees with one high middle path. Positive
association gives a lower bound independent of the number of stations. -/
theorem high_connections (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 1 ≤ D) (hF : 1 ≤ F) :
    ∃ (c : ℝ) (H₀ : ℤ), 0 < c ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ z : ℤ, c ≤ (iid μ).real (highConnections μ p hH D F z) := by
  obtain ⟨K,H₁,hK,hH₁,hparam⟩ := middle_parameters hμ hp₀ hI hα hB hD
  obtain ⟨M,hcov⟩ := pair_cover hμ hp₀ hI hD hK
  obtain ⟨τ,H₂,hτ,_,hh⟩ := high_score hμ hp₀ hI hα hB
    (show 1 ≤ D+1 by linarith) (show 1 ≤ F+2*K by linarith)
  let a := min 1 (τ/4)
  have ha : 0 < a := lt_min zero_lt_one (by positivity)
  refine ⟨a^M,max H₁ H₂,by positivity,hH₁.trans_le (le_max_left ..),?_⟩
  intro p hp H hH hl hr z
  have hp' := hp₀.trans_le hp.1
  obtain ⟨ρ,hρ⟩ := contacts_nonempty hμ hp'
  obtain ⟨J,hJ,hW,_,hs,hhf,hbudget,hg⟩ :=
    hparam p hp hH ((le_max_left ..).trans hl) hr ρ hρ
  obtain ⟨S,hM,hcover,hadm⟩ := hcov p hp hH J hW z
  have hm : 0 < H - 2*treeRows μ p J := by omega
  let E (w : ℤ × ℤ) := pairConnections p (price μ p) w.1 w.2 H J (F*costScale μ p hH)
  have hprob (w) (hw : w ∈ S) : a ≤ (iid μ).real (E w) := by
    obtain ⟨y,hy,hclose⟩ := hadm w hw
    obtain ⟨hw',hd⟩ := hg y hy w.1 w.2 hclose
    have hmid := hh p hp hH ((le_max_right ..).trans hl) hr hm hhf (by omega) hw' hd
    exact (min_le_right ..).trans (tree_pair hμ hp' hJ hm hw' hτ.le
      (by linarith only [hbudget]) hmid)
  have h := harris_upper_finset μ E ha.le S fun w hw =>
    ⟨measurableSet_pairConnections ..,isUpperSet_pairConnections ..,hprob w hw⟩
  refine (pow_le_pow_of_le_one ha.le (min_le_left ..) hM).trans (h.trans (measureReal_mono ?_))
  intro ω hω i hi y hy
  obtain ⟨w,hw,hi',hj⟩ := hcover i hi y hy
  exact hω w hw i hi' _ hj

end LPP.Slab
