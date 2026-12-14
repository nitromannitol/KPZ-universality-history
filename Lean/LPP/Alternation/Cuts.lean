module

public import LPP.Alternation.Exchange
import Mathlib.Tactic.Linarith

/-! # Alternation at prescribed cuts and meetings in the intervening gaps -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Alternation
open Layer LocalKernel BlockDensity

/-- The first and last cuts witness the two outside reversals. Thus there
are P interior cuts with indices 1,...,P. -/
def Alternates (v c W r : ℝ) (cuts : ℕ → ℤ) (P : ℕ)
    {a b a' b' : Site} (π : Path a b) (τ : Path a' b') : Prop :=
  let Δ := fun j => pos v c W π (cuts j) - pos v c W τ (cuts j)
  (∀ j, j ≤ P+1 → r ≤ |Δ j|) ∧ ∀ j, j ≤ P → Δ j * Δ (j+1) < 0

variable {a b a' b' : Site} {π : Path a b} {τ : Path a' b'}
    {v c W r : ℝ} {cuts : ℕ → ℤ} {P : ℕ} {n T : ℤ}

theorem station_le_of_pos_le (hW : 0 < W) {t : ℤ}
    (h : pos v c W π t ≤ pos v c W τ t) : station π t ≤ station τ t := by
  rw [pos,pos,x,x,layer_site,layer_site,div_le_div_iff_of_pos_right hW] at h
  simpa only [site,sub_le_sub_iff_right,Int.cast_le] using h

theorem Alternates.meeting (h : Alternates v c W r cuts P π τ)
    (hW : 0 < W) (hr : 0 < r) (ha : layer a = 0) (hb : layer b = T)
    (ha' : layer a' = 0) (hb' : layer b' = T)
    (hc : ∀ i, i ≤ P+1 → cuts i ∈ Icc 0 T)
    {j : ℕ} (hj : j ≤ P) (hlt : cuts j ≤ cuts (j+1)) :
    ∃ z : Site, π.Visits z ∧ τ.Visits z ∧ cuts j < layer z ∧ layer z < cuts (j+1) := by
  have hu := (hc j (by omega)).1
  have hw := (hc (j+1) (by omega)).2
  obtain ⟨z,hz,hz',hl,hr'⟩ :
      ∃ z : Site, π.Visits z ∧ τ.Visits z ∧ cuts j ≤ layer z ∧ layer z ≤ cuts (j+1) := by
    rcases mul_neg_iff.mp (h.2 j hj) with ⟨hp,hn⟩ | ⟨hn,hp⟩
    · obtain ⟨z,hz',hz,hz₁,hz₂⟩ := meet_between τ π (ha' ▸ hu) (ha ▸ hu)
        hlt (hb' ▸ hw) (hb ▸ hw)
        (station_le_of_pos_le hW (sub_pos.mp hp).le)
        (station_le_of_pos_le hW (sub_neg.mp hn).le)
      exact ⟨z,hz,hz',hz₁,hz₂⟩
    exact meet_between π τ (ha ▸ hu) (ha' ▸ hu) hlt (hb ▸ hw) (hb' ▸ hw)
      (station_le_of_pos_le hW (sub_neg.mp hn).le)
      (station_le_of_pos_le hW (sub_pos.mp hp).le)
  have hne (i : ℕ) (hi : i ≤ P+1) (he : cuts i = layer z) : False := by
    have hpos := hr.trans_le (h.1 i hi)
    simp only [he,pos_visit v c W hz,pos_visit v c W hz',sub_self,abs_zero] at hpos
    exact (lt_irrefl 0 hpos)
  exact ⟨z,hz,hz',hl.lt_of_ne (hne j (by omega)),hr'.lt_of_ne (Ne.symm (hne _ (by omega)))⟩

end LPP.Alternation
