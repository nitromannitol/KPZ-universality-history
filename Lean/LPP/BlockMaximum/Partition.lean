module

public import LPP.BlockMaximum.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Selecting one site of largest offset per block, p. 135 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal NNReal Classical Topology
namespace LPP.BlockMaximum
open Stationary Profile RecoveryBox GaussianMax

variable {ι β Ω : Type*} [Fintype ι] [Fintype β] [Nonempty ι] [Nonempty β]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {n k : ℕ} {s B A D d : ℝ} {X : ℤ → Ω → ℝ}

abbrev Blocks (n k : ℕ) := Fin (2*n/k+1)

def pos (i : Index n) : ℕ := (i.val+n).toNat

theorem pos_eq (i : Index n) : (pos i:ℤ) = i.val+n := by
  have hi := (abs_le.mp (index_le i)).1
  exact Int.toNat_of_nonneg (by omega)

def cell (k : ℕ) (i : Index n) : Blocks n k :=
  ⟨pos i/k,Nat.lt_succ_of_le (Nat.div_le_div_right (by
    have hu := (abs_le.mp (index_le i)).2
    unfold pos
    omega))⟩

theorem near (hk : 0 < k) {i j : Index n} (he : cell k i = cell k j) :
    |i.val-j.val| ≤ (k:ℤ) := by
  have he' : pos i/k = pos j/k := congrArg Fin.val he
  have hi := Nat.mod_add_div (pos i) k
  have hj := Nat.mod_add_div (pos j) k
  rw [he'] at hi
  have ha := Nat.mod_lt (pos i) hk
  have hb := Nat.mod_lt (pos j) hk
  have hx := pos_eq i
  have hy := pos_eq j
  rw [abs_le]
  omega

def Covers (c : Index n → ℝ) (r : β → Index n) (k : ℕ) : Prop :=
  ∀ i : Index n, ∃ a, |i.val-(r a).val| ≤ (k:ℤ) ∧ c i ≤ c (r a)

theorem representatives (hk : 0 < k) (c : Index n → ℝ) :
    ∃ r : Blocks n k → Index n, Covers c r k := by
  have hx (b : Blocks n k) : ∃ j : Index n,
      ∀ i : Index n, cell k i = b → |i.val-j.val| ≤ (k:ℤ) ∧ c i ≤ c j := by
    let S := Finset.univ.filter (fun i : Index n => cell k i = b)
    have hm (i : Index n) : i ∈ S ↔ cell k i = b := by simp [S]
    by_cases hs : S.Nonempty
    · obtain ⟨j,hj,h⟩ := S.exists_max_image c hs
      exact ⟨j,fun i hi => ⟨near hk (hi.trans ((hm j).mp hj).symm),h i ((hm i).mpr hi)⟩⟩
    exact ⟨Classical.arbitrary _,fun i hi => (hs ⟨i,(hm i).mpr hi⟩).elim⟩
  choose r hr using hx
  exact ⟨r,fun i => ⟨cell k i,hr _ _ rfl⟩⟩

theorem sizes (hs : 1 ≤ s) (hn : s ≤ n) :
    ∃ k : ℕ, 0 < k ∧ (k:ℝ) ≤ 2*n/s ∧ (Fintype.card (Blocks n k):ℝ) ≤ 3*s := by
  have hs0 : 0 < s := by linarith
  let k := ⌊(n:ℝ)/s⌋₊+1
  have hk : 0 < k := Nat.succ_pos _
  have hn' : 1 ≤ (n:ℝ)/s := (one_le_div hs0).mpr hn
  have hb : (n:ℝ)/s < k := by simpa [k] using Nat.lt_floor_add_one ((n:ℝ)/s)
  have hv : (k:ℝ) ≤ (n:ℝ)/s+1 := by
    unfold k
    push_cast
    exact add_le_add_left (Nat.floor_le (by positivity)) _
  refine ⟨k,hk,by rw [mul_div_assoc]; linarith,?_⟩
  have hz : ((2*n/k:ℕ):ℝ)*k ≤ 2*n := by exact_mod_cast Nat.div_mul_le_self (2*n) k
  have hl : ((2*n/k:ℕ):ℝ) ≤ 2*s := by
    apply le_of_mul_le_mul_right _ (show (0:ℝ) < k by positivity)
    linarith only [hz,(div_lt_iff₀ hs0).mp hb]
  rw [Fintype.card_fin,Nat.cast_add,Nat.cast_one]
  linarith

end LPP.BlockMaximum
