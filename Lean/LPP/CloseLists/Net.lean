module

public import LPP.CloseLists.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Finite lists of nearby first paths at the prescribed cuts, pp. 99–100 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.CloseLists
open Layer BlockDensity Alternation Deficit
open scoped Classical

def cutStations (u : ℤ) (v c W D : ℝ) : Finset ℤ :=
  Finset.Icc ⌈v*u+c-D*W⌉ ⌊v*u+c+D*W⌋

/-- The recorded positions of every permitted path in the first array.
Repeated lists are counted only once. -/
def lists (T H : ℤ) (M : ℕ) (d q A v c W D ε : ℝ) (ω : ArrayEnv) :
    Finset (Fin (M+1) → ℝ) :=
  (cutStations 0 v c W D).biUnion fun i =>
    (cutStations T v c W D).biUnion fun j =>
      let _ := Fintype.ofFinite (Path (site i 0) (site j T))
      (Finset.univ.filter fun π : Path (site i 0) (site j T) => Near ω d q A ε π).image
        fun π (n : Fin (M+1)) => pos v c W π (cutTime 0 H n.val)

variable {T H : ℤ} {M : ℕ} {d q A v c W D ε δ r : ℝ} {ω : ArrayEnv}

theorem mem_cutStations {u i : ℤ} (hW : 0 < W) :
    i ∈ cutStations u v c W D ↔ |x v c W (site i u)| ≤ D := by
  rw [cutStations,Finset.mem_Icc,Int.ceil_le,Int.le_floor,x,layer_site,
    abs_div,abs_of_pos hW,div_le_iff₀ hW,abs_le]
  simp only [site]
  constructor <;> intro h <;> constructor <;> linarith only [h.1,h.2]

theorem mem_lists_iff (hW : 0 < W) {g : Fin (M+1) → ℝ} :
    g ∈ lists T H M d q A v c W D ε ω ↔
      ∃ i j : ℤ, ∃ π : Path (site i 0) (site j T), |x v c W (site i 0)| ≤ D ∧
        |x v c W (site j T)| ≤ D ∧ Near ω d q A ε π ∧
        ∀ n : Fin (M+1), g n = pos v c W π (cutTime 0 H n.val) := by
  simp only [lists,Finset.mem_biUnion,Finset.mem_image,Finset.mem_filter,
    Finset.mem_univ,true_and,mem_cutStations hW]
  constructor
  · rintro ⟨i,hi,j,hj,π,hπ,rfl⟩
    exact ⟨i,j,π,hi,hj,hπ,fun _ => rfl⟩
  · rintro ⟨i,j,π,hi,hj,hπ,hg⟩
    exact ⟨i,hi,j,hj,π,hπ,(funext hg).symm⟩

theorem section_subset (hW : 0 < W) (hH : 0 < H) (hM : (M:ℤ)*H ≤ T) (hδ : δ ≤ r)
    {S : Finset (Fin (M+1) → ℝ)}
    (hnet : ∀ g ∈ lists T H M d q A v c W D ε ω, ∃ f ∈ S, ∀ n, |g n-f n| ≤ r) :
    {η | (ω,η) ∈ closeHit T d q A v c W D ε δ} ⊆
      ⋃ f ∈ S, movingListHit 0 T H M d q (D*A) v c W (2*r) f := by
  rintro η ⟨i,j,k,l,π,τ,hi,hj,_,_,hnear,hs,hclose⟩
  let g (n : Fin (M+1)) := pos v c W π (cutTime 0 H n.val)
  have hg : g ∈ lists T H M d q A v c W D ε ω :=
    (mem_lists_iff hW).mpr ⟨i,j,π,hi,hj,hnear,fun n => rfl⟩
  obtain ⟨f,hf,hg'⟩ := hnet g hg
  refine Set.mem_iUnion₂.mpr ⟨f,hf,_,_,τ,layer_site ..,by simp,?_,?_⟩
  · intro n
    have hn : cutTime 0 H n.val ∈ Icc (0:ℤ) T := by
      have hn' := cutTime_mono 0 hH (show n.val ≤ M from Nat.le_of_lt_succ n.isLt)
      rw [cutTime,cutTime,zero_add,zero_add] at hn'
      rw [cutTime,zero_add]
      exact ⟨by positivity,hn'.trans hM⟩
    have he := hclose _ hn
    rw [abs_sub_comm] at he
    change |pos v c W τ (cutTime 0 H n.val) - f n| ≤ 2*r
    refine (abs_sub_le _ (g n) _).trans ?_
    rw [two_mul]
    exact add_le_add (he.trans hδ) (hg' n)
  · rw [← neg_mul]
    exact hs

end LPP.CloseLists
