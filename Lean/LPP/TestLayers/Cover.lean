module

public import LPP.TestLayers.Pieces
public import LPP.ReportGrid.Truncate
import Mathlib.Tactic.Linarith

/-! # Partition of the testing interval by counted layers -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.TestLayers
open ReportGrid Priced

def bounds (u : ℤ) (m : ℕ) : Fin 3 → ℤ × ℤ
  | 0 => (u-2^(m+1),u-2^m)
  | 1 => (u+2^m,u+2^(m+1))
  | 2 => if m = 0 then (u-1,u+1) else (u,u)

theorem part_eq (u : ℤ) (m : ℕ) (b : Fin 3) :
    part u m b = layers (bounds u m b).1 (bounds u m b).2 := by
  fin_cases b
  · rfl
  · rfl
  change part u m 2 = layers (bounds u m 2).1 (bounds u m 2).2
  by_cases hm : m = 0 <;> simp [part,bounds,hm,layers]

theorem pieces_disjoint (u : ℤ) {m j : ℕ} {b d : Fin 3} (hne : (m,b) ≠ (j,d)) :
    Disjoint (part u m b) (part u j d) := by
  rcases lt_trichotomy m j with h|h|h
  · exact (disjoint_group u h).mono (part_subset ..) (part_subset ..)
  · subst j
    have hu : 1 ≤ (2:ℤ)^m := one_le_pow₀ (by norm_num)
    refine disjoint_left.mpr fun z hz hw => ?_
    have hbd : b ≠ d := fun e => hne (by rw [e])
    fin_cases b <;> fin_cases d <;> try exact hbd rfl
    all_goals
      simp only [part,layers,mem_ofPred_eq,mem_Ioc] at hz hw
      omega
  exact (disjoint_group u h).symm.mono (part_subset ..) (part_subset ..)

theorem cover (u : ℤ) (j : ℕ) :
    layers (u-2^(j+1)) (u+2^(j+1)) ⊆ ⋃ m ∈ Finset.range (j+1), group u m := by
  induction j with
  | zero =>
    intro z hz
    refine mem_iUnion₂.mpr ⟨0,Finset.mem_range.mpr (Nat.zero_lt_succ _),?_⟩
    simp [group,layers] at hz ⊢
    omega
  | succ j ih =>
    intro z hz
    by_cases hc : z ∈ layers (u-2^(j+1)) (u+2^(j+1))
    · obtain ⟨m,hm,he⟩ := mem_iUnion₂.mp (ih hc)
      exact mem_iUnion₂.mpr ⟨m,Finset.mem_range.mpr (Nat.lt_succ_of_lt (Finset.mem_range.mp hm)),he⟩
    refine mem_iUnion₂.mpr ⟨j+1,Finset.mem_range.mpr (Nat.lt_succ_self _),?_⟩
    simp only [group,mem_union,layers,mem_ofPred_eq,mem_Ioc] at hc hz ⊢
    omega

theorem cell_cover {g : Grid} (hg : g.Valid) {i : ℕ} (ht : g.T = 2^i) (z : Site) :
    layers (g.tc (g.locate z)-8*g.T) (g.tc (g.locate z)+8*g.T) ⊆
      ⋃ m ∈ pieces i, ⋃ b, part (layer z) m b := by
  simp_rw [← group_eq]
  apply le_trans _ (cover (layer z) (i+4))
  intro a ha
  have hs := abs_le.mp (hg.s_le_T (g.mem_locate z))
  have hh : (2:ℤ)^(i+4+1) = 32*g.T := by
    rw [ht,show i+4+1 = i+5 by omega,pow_add,mul_comm]
    norm_num
  have hw := hg.time
  unfold Grid.s at hs
  simp only [layers,mem_ofPred_eq,mem_Ioc,hh] at ha ⊢
  omega

end LPP.TestLayers
