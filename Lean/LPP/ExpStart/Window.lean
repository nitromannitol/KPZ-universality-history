module

public import LPP.ExpStart.Basic
public import LPP.Drift.Maximum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Localizing the leftmost starts on all compact windows, p. 157 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.ExpStart
open Landscape Layer TightGrid Burke ExpTight
open Evolution (Curve)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h x y a b ε : ℝ} {n : ℕ} {i j : ℤ} {k : ℕ → ℕ}


def station (n : ℕ) (h y : ℝ) : ℤ := ⌊space n 1*y⌋ + level n h

theorem station_limit (h y : ℝ) :
    Tendsto (fun n => coord n h (station n h y)) atTop (𝓝 y) := by
  simpa only [coord,station,Int.cast_add,Int.cast_natCast,add_sub_cancel_right,id_eq] using
    Drift.snapped (k:=id) tendsto_id zero_lt_one y

theorem coord_strict (hn : 0 < n) (h : ℝ) : StrictMono (coord n h) := by
  intro a b hab
  exact div_lt_div_of_pos_right (sub_lt_sub_right (Int.cast_lt.mpr hab) _) (space_pos hn zero_lt_one)

def Tight (h : ℝ) : Prop :=
  ∀ y ε : ℝ, 0 < ε → ∃ R : ℝ, ∀ᶠ n in atTop,
    (sample : Measure Space).real {z | R < |loc n h z (station n h y)|} ≤ ε

/-- The thresholds may depend on the window. Each fixed window is
controlled eventually, and the exceptional probabilities are summable. -/
def Good (h : ℝ) (R : ℤ → ℝ) (N : ℤ → ℕ) (n : ℕ) (z : Space) :=
  ∀ i : ℤ, N i ≤ n → |loc n h z (station n h i)| ≤ R i

theorem Tight.uniform (ht : Tight h) (hε : 0 < ε) :
    ∃ R N, ∀ n : ℕ, (sample : Measure Space).real {z | ¬ Good h R N n z} ≤ ε := by
  obtain ⟨δ,hδ₀,hδ⟩ := ENNReal.exists_pos_sum_of_countable (ENNReal.ofReal_pos.mpr hε).ne' ℤ
  choose R hr using fun i : ℤ => ht i (δ i) (by exact_mod_cast hδ₀ i)
  choose N hN using fun i => eventually_atTop.mp (hr i)
  refine ⟨R,N,fun n => ?_⟩
  let E (i : ℤ) := {z : Space | N i ≤ n ∧ R i < |loc n h z (station n h i)|}
  have hs : {z | ¬ Good h R N n z} ⊆ ⋃ i, E i := by
    intro z hz
    refine mem_iUnion.mpr ?_
    simpa [Good,E] using hz
  rw [Measure.real,← ENNReal.ofReal_le_ofReal_iff hε.le,ENNReal.ofReal_toReal
    (measure_ne_top _ _)]
  refine (measure_mono hs).trans ((measure_iUnion_le _).trans ((tsum_le_tsum ?_).trans hδ.le))
  intro i
  by_cases hi : N i ≤ n
  · exact (ENNReal.toReal_le_toReal (measure_ne_top _ _) ENNReal.coe_ne_top).mp
      (by rw [ENNReal.coe_toReal]; simpa [Measure.real,E,hi] using hN i n hi)
  simp [E,hi]

theorem bounded {z : ℕ → Space} {j : ℕ → ℤ} {R : ℤ → ℝ} {N : ℤ → ℕ}
    (hk : Tendsto k atTop atTop) (hg : ∀ n, Good h R N (k n) (z n))
    (hj : Tendsto (fun n => coord (k n) h (j n)) atTop (𝓝 y)) :
    ∃ C : ℝ, ∀ᶠ n in atTop, loc (k n) h (z n) (j n) ∈ Icc (-C) C := by
  obtain ⟨a,ha⟩ := exists_int_lt y
  obtain ⟨b,hb⟩ := exists_int_gt y
  refine ⟨max (R a) (R b),?_⟩
  filter_upwards [hk.eventually (eventually_ge_atTop (N a)),
    hk.eventually (eventually_ge_atTop (N b)),hk.eventually (eventually_gt_atTop 0),
    ((station_limit h a).comp hk).eventually_lt hj ha,
    hj.eventually_lt ((station_limit h b).comp hk) hb] with n h₁ h₂ hn hu hv
  have h₃ := (abs_le.mp (hg n a h₁)).1
  have h₄ := (abs_le.mp (hg n b h₂)).2
  have h₅ := loc_mono (k n) h (z n) ((coord_strict hn h).lt_iff_lt.mp hu).le
  have h₆ := loc_mono (k n) h (z n) ((coord_strict hn h).lt_iff_lt.mp hv).le
  exact ⟨(neg_le_neg (le_max_left ..)).trans (h₃.trans h₅),
    (h₆.trans h₄).trans (le_max_right ..)⟩

end LPP.ExpStart
