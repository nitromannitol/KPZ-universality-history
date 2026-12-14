module

public import LPP.ReportRadius.Bridge

/-! # Indexing the reports from coarse to fine -/

@[expose] public section
noncomputable section
open Set

namespace LPP.ReportRadius

def rank (P : Finset ℕ) (r : ℕ) : ℕ := (P.filter fun s => r < s).card

variable {P : Finset ℕ} {r s i j M : ℕ}

theorem rank_lt (hr : r ∈ P) : rank P r < P.card := by
  apply Finset.card_lt_card
  refine ⟨Finset.filter_subset ..,fun h => ?_⟩
  exact lt_irrefl _ (Finset.mem_filter.mp (h hr)).2

theorem rank_anti (hs : s ∈ P) (hrs : r < s) : rank P s < rank P r := by
  apply Finset.card_lt_card
  constructor
  · intro u hu
    obtain ⟨ha,hb⟩ := Finset.mem_filter.mp hu
    exact Finset.mem_filter.mpr ⟨ha,hrs.trans hb⟩
  · exact fun h => lt_irrefl _ (Finset.mem_filter.mp (h (Finset.mem_filter.mpr ⟨hs,hrs⟩))).2

theorem rank_inj (P : Finset ℕ) : Set.InjOn (rank P) P := by
  intro r hr s hs h
  rcases lt_trichotomy r s with h'|h'|h'
  · exact ((rank_anti hs h').ne h.symm).elim
  · exact h'
  exact ((rank_anti hr h').ne h).elim

theorem rank_image (P : Finset ℕ) : P.image (rank P) = Finset.range P.card := by
  refine Finset.eq_of_subset_of_card_le ?_ ?_
  · intro i hi
    obtain ⟨r,hr,rfl⟩ := Finset.mem_image.mp hi
    exact Finset.mem_range.mpr (rank_lt hr)
  rw [Finset.card_range,Finset.card_image_of_injOn (rank_inj P)]

theorem exponent_exists (hi : i < P.card) : ∃ r ∈ P, rank P r = i := by
  have h := Finset.mem_range.mpr hi
  rw [← rank_image] at h
  exact Finset.mem_image.mp h

/-- Dyadic exponent of the i-th report in the given finite set. -/
def level (P : Finset ℕ) (i : ℕ) : ℕ :=
  if h : i < P.card then (exponent_exists h).choose else 0

theorem level_mem (hi : i < P.card) : level P i ∈ P := by
  rw [level,dite_eq_left hi]
  exact (exponent_exists hi).choose_spec.1

theorem rank_level (hi : i < P.card) : rank P (level P i) = i := by
  rw [level,dite_eq_left hi]
  exact (exponent_exists hi).choose_spec.2

theorem level_rank (hr : r ∈ P) : level P (rank P r) = r :=
  rank_inj P (level_mem (rank_lt hr)) hr (rank_level (rank_lt hr))

theorem level_anti (hj : j < P.card) (hij : i < j) : level P j < level P i := by
  have hi := hij.trans hj
  rcases lt_trichotomy (level P j) (level P i) with h|h|h
  · exact h
  · have hh := congrArg (rank P) h
    rw [rank_level hi,rank_level hj] at hh
    omega
  have hh := rank_anti (level_mem hj) h
  rw [rank_level hi,rank_level hj] at hh
  omega

theorem level_inj (P : Finset ℕ) : Set.InjOn (level P) (Finset.range P.card) := by
  intro i hi j hj he
  rw [← rank_level (Finset.mem_range.mp hi),← rank_level (Finset.mem_range.mp hj),he]

/-- Each failed earlier test can be charged at most once under the shift j. -/
theorem shifted_count (P S : Finset ℕ) (j : ℕ) :
    ((Finset.range P.card).filter fun i => j ≤ i ∧ level P (i-j) ∈ S).card ≤ S.card := by
  apply Finset.card_le_card_of_injOn (fun i => level P (i-j))
  · exact fun _ hi => (Finset.mem_filter.mp hi).2.2
  intro i hi k hk he
  obtain ⟨hi,hj,_⟩ := Finset.mem_filter.mp hi
  obtain ⟨hk,hl,_⟩ := Finset.mem_filter.mp hk
  have h := level_inj P (Finset.mem_range.mpr ((Nat.sub_le ..).trans_lt (Finset.mem_range.mp hi)))
    (Finset.mem_range.mpr ((Nat.sub_le ..).trans_lt (Finset.mem_range.mp hk))) he
  omega

end LPP.ReportRadius
