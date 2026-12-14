module

public import LPP.ShortSegments.Loss
import Mathlib.Tactic.Linarith

/-! # Telescoping the deficits between short cuts, p. 101 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ShortSegments
open Layer BlockDensity Alternation Deficit

variable {a z : Site} {π : Path a z} {ω : ArrayEnv} {d q A C F ε : ℝ} {T H : ℤ} {M : ℕ}

def gain (ω : ArrayEnv) (d q : ℝ) (π : Path a z) (H : ℤ) (i : ℕ) :=
  running ω d q π (cutTime 0 H (i+1)) - running ω d q π (cutTime 0 H i)

theorem cut_bounds (hH : 0 < H) (hM : (M:ℤ)*H ≤ T) (i : Fin M) :
    0 ≤ cutTime 0 H i.val ∧ cutTime 0 H i.val + H ≤ T := by
  have h := cutTime_mono 0 hH
  rw [← cutTime_succ]
  exact ⟨by simpa only [cutTime_zero] using h (Nat.zero_le i.val),
    (h (Nat.succ_le_of_lt i.isLt)).trans (by simpa [cutTime] using hM)⟩

theorem gain_nonneg (hH : 0 < H) (hM : (M:ℤ)*H ≤ T)
    (ha : layer a = 0) (hz : layer z = T)
    (ω : ArrayEnv) (d q : ℝ) (π : Path a z) (i : Fin M) :
    0 ≤ gain ω d q π H i.val := by
  obtain ⟨h₁,h₂⟩ := cut_bounds hH hM i
  rw [gain,cutTime_succ]
  exact sub_nonneg.mpr (running_mono ω d q π (ha.le.trans h₁)
    (le_add_of_nonneg_right hH.le) (h₂.trans hz.ge))

theorem sum_gain (hH : 0 < H) (hM : (M:ℤ)*H ≤ T)
    (ha : layer a = 0) (hz : layer z = T) (hπ : Near ω d q A C π) :
    ∑ i : Fin M, gain ω d q π H i.val ≤ C*A := by
  rw [Fin.sum_univ_eq_sum_range]
  have ha' : layer a ≤ cutTime 0 H M :=
    ha.le.trans (by simpa only [cutTime_zero] using cutTime_mono 0 hH (Nat.zero_le M))
  have hz' : cutTime 0 H M ≤ layer z := by simpa [cutTime,hz] using hM
  have h := running_mono ω d q π ha' hz' le_rfl
  have he := running_first ω d q π
  rw [ha] at he
  rw [running_last] at h
  unfold gain
  rw [Finset.sum_range_sub (fun i => running ω d q π (cutTime 0 H i)),cutTime_zero,he,sub_zero]
  exact h.trans (by unfold loss; unfold Near at hπ; linarith only [hπ])

theorem near_segment (ha : layer a = 0) (hz : layer z = T) {i : ℕ}
    (hs : 0 ≤ cutTime 0 H i) (hH : 0 < H) (ht : cutTime 0 H i + H ≤ T)
    (hg : gain ω d q π H i ≤ ε*F) :
    let s := cutTime 0 H i
    ∃ γ : Path (site (station π s) s) (site (station π (s+H)) (s+H)),
      Near ω d q F ε γ ∧ ∀ j ∈ Icc s (s+H), station γ j = station π j := by
  obtain ⟨γ,hγ,he⟩ := segment ω d q π (ha.le.trans hs)
    (le_add_of_nonneg_right hH.le) (ht.trans hz.ge)
  rw [gain,cutTime_succ] at hg
  refine ⟨γ,?_,he⟩
  have hh := hγ.trans hg
  unfold loss at hh
  unfold Near
  linarith only [hh]

end LPP.ShortSegments
