module

public import LPP.Slab.RecordBasic

/-! # Dyadic record indices, running widths and gaps, (6.17), p. 82 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical

namespace LPP.Frequency
open Slab LowerTail

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)

/-- Width at height 2^j. -/
def W (j : ℕ) : ℝ := width μ p (dyadic_pos j)

/-- Cost at height 2^j. -/
def F (j : ℕ) : ℝ := costScale μ p (dyadic_pos j)

/-- The largest width at a dyadic height up through 2^j. -/
def Wbar (j : ℕ) : ℝ :=
  (Finset.Iic j).sup' ⟨j,Finset.mem_Iic.mpr le_rfl⟩ (W μ p)

theorem W_le_Wbar_of_le {i j : ℕ} (h : i ≤ j) : W μ p i ≤ Wbar μ p j :=
  Finset.le_sup' (W μ p) (Finset.mem_Iic.mpr h)

theorem W_le_Wbar (j : ℕ) : W μ p j ≤ Wbar μ p j := W_le_Wbar_of_le μ p le_rfl

theorem Wbar_le_of_forall_le {j : ℕ} {x : ℝ} (h : ∀ i ≤ j, W μ p i ≤ x) :
    Wbar μ p j ≤ x :=
  Finset.sup'_le _ _ (fun i hi => h i (Finset.mem_Iic.mp hi))

theorem Wbar_mono : Monotone (Wbar μ p) :=
  fun _ _ h => Wbar_le_of_forall_le μ p fun _ hi => W_le_Wbar_of_le μ p (hi.trans h)

/-- The quantity maximized in (6.17). -/
def entry (a : ℝ) (j : ℕ) : ℝ := F μ p j / (Wbar μ p j)^a

/-- Include ties for the running maximum. -/
def records (a : ℝ) : Set ℕ := {j | ∀ i ≤ j, entry μ p a i ≤ entry μ p a j}

variable (a : ℝ)

@[simp] theorem zero_mem_records : 0 ∈ records μ p a := by
  intro i hi
  exact (congrArg (entry μ p a) (Nat.eq_zero_of_le_zero hi)).le

def through (m : ℕ) : Finset ℕ :=
  (Finset.Iic m).filter fun i => i ∈ records μ p a

theorem mem_through {i m : ℕ} :
    i ∈ through μ p a m ↔ i ≤ m ∧ i ∈ records μ p a := by
  simp only [through,Finset.mem_filter,Finset.mem_Iic]

/-- The most recent record at or before m. -/
def lastIndex (m : ℕ) : ℕ :=
  (through μ p a m).max' ⟨0,(mem_through μ p a).mpr ⟨Nat.zero_le _,zero_mem_records μ p a⟩⟩

/-- Number of indices since the most recent record. -/
def gap (m : ℕ) : ℕ := m - lastIndex μ p a m

theorem lastIndex_le (m : ℕ) : lastIndex μ p a m ≤ m :=
  ((mem_through μ p a).mp (Finset.max'_mem _ _)).1

theorem lastIndex_mem (m : ℕ) : lastIndex μ p a m ∈ records μ p a :=
  ((mem_through μ p a).mp (Finset.max'_mem _ _)).2

theorem le_lastIndex {i m : ℕ} (hi : i ≤ m) (hr : i ∈ records μ p a) :
    i ≤ lastIndex μ p a m :=
  Finset.le_max' _ _ ((mem_through μ p a).mpr ⟨hi,hr⟩)

theorem sub_gap (m : ℕ) : m - gap μ p a m = lastIndex μ p a m :=
  Nat.sub_sub_self (lastIndex_le μ p a m)

theorem gap_le (m : ℕ) : gap μ p a m ≤ m := Nat.sub_le ..

/-- Even an index after the last record cannot exceed its entry. -/
theorem entry_le_lastIndex {i m : ℕ} (hi : i ≤ m) :
    entry μ p a i ≤ entry μ p a (lastIndex μ p a m) := by
  obtain ⟨j,hj,hmax⟩ := Finset.exists_max_image (Finset.Iic m) (entry μ p a)
    ⟨m, Finset.mem_Iic.mpr le_rfl⟩
  have hr : j ∈ records μ p a :=
    fun _ hk => hmax _ (Finset.mem_Iic.mpr (hk.trans (Finset.mem_Iic.mp hj)))
  exact (hmax i (Finset.mem_Iic.mpr hi)).trans
    (lastIndex_mem μ p a m j (le_lastIndex μ p a (Finset.mem_Iic.mp hj) hr))

variable {μ p a} (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
include hμ hp

theorem W_pos (j : ℕ) : 0 < W μ p j := Nat.cast_pos.mpr (widthAt_pos hμ hp le_rfl)

theorem Wbar_pos (j : ℕ) : 0 < Wbar μ p j := (W_pos hμ hp j).trans_le (W_le_Wbar ..)

theorem F_pos (j : ℕ) : 0 < F μ p j := costScale_pos hμ hp _

theorem entry_pos (a : ℝ) (j : ℕ) : 0 < entry μ p a j :=
  div_pos (F_pos hμ hp j) (Real.rpow_pos_of_pos (Wbar_pos hμ hp j) _)

end LPP.Frequency
