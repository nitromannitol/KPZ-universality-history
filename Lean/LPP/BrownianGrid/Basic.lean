module

public import LPP.SelectedCoordinates.Basic
public import LPP.GaussianMax.Basic
public import Mathlib.Probability.Independence.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A two-sided Gaussian walk on the integer window, pp. 135–136 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.BrownianGrid

open SelectedCoordinates (ψ)
open GaussianMax (normal)

variable {n : ℕ} {a b : ℤ}

abbrev Edge (n : ℕ) := ↥(Finset.Ico (-(n:ℤ)) n)

def W (n : ℕ) (i : ℤ) (x : Edge n → ℝ) : ℝ := ∑ j, ψ i j.val * x j

@[fun_prop] theorem measurable_W (n : ℕ) (i : ℤ) : Measurable (W n i) := by
  unfold W
  fun_prop

@[simp] theorem W_zero (n : ℕ) (x : Edge n → ℝ) : W n 0 x = 0 := by
  simp [W,ψ]

theorem integrable_W (n : ℕ) (i : ℤ) : Integrable (W n i) (normal (Edge n)) :=
  integrable_finsetSum _ (fun j _ => (GaussianMax.integrable_eval j).const_mul (ψ i j.val))

def edges (n : ℕ) (a b : ℤ) : Finset (Edge n) :=
  Finset.univ.filter (fun j => a ≤ j.val ∧ j.val < b)

@[simp] theorem mem_edges {j : Edge n} :
    j ∈ edges n a b ↔ a ≤ j.val ∧ j.val < b := by
  simp [edges]

theorem card_edge (n : ℕ) : Fintype.card (Edge n) = 2*n := by
  rw [Fintype.card_coe,Int.card_Ico]
  omega

theorem card_edges_le (n : ℕ) (a b : ℤ) : (edges n a b).card ≤ (b-a).toNat := by
  rw [← Int.card_Ico]
  exact Finset.card_le_card_of_injOn Subtype.val
    (fun _ hj => Finset.mem_Ico.mpr (mem_edges.mp hj)) Subtype.val_injective.injOn

theorem card_edges (ha : -(n:ℤ) ≤ a) (hb : b ≤ (n:ℤ)) :
    (edges n a b).card = (b-a).toNat := by
  rw [← Int.card_Ico]
  refine Finset.card_bij (fun j _ => j.val) (fun j hj => Finset.mem_Ico.mpr (mem_edges.mp hj))
    (fun _ _ _ _ h => Subtype.ext h) ?_
  intro i hi
  obtain ⟨h₁,h₂⟩ := Finset.mem_Ico.mp hi
  exact ⟨⟨i,Finset.mem_Ico.mpr ⟨ha.trans h₁,h₂.trans_le hb⟩⟩,
    mem_edges.mpr ⟨h₁,h₂⟩,rfl⟩

theorem W_sub (n : ℕ) (hab : a ≤ b) (x : Edge n → ℝ) :
    W n b x - W n a x = ∑ j ∈ edges n a b, x j := by
  unfold W edges
  rw [← Finset.sum_sub_distrib,Finset.sum_filter]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← sub_mul,ψ,ψ,sub_sub_sub_cancel_right]
  split_ifs <;> first | omega | ring

theorem W_step (j : Edge n) (x : Edge n → ℝ) :
    W n (j.val+1) x - W n j.val x = x j := by
  rw [W_sub n (by omega)]
  have he : edges n j.val (j.val+1) = {j} := by
    ext k
    rw [mem_edges,Finset.mem_singleton,Subtype.ext_iff]
    omega
  rw [he,Finset.sum_singleton]

def increment (n : ℕ) (j : Edge n) := W n (j.val+1) - W n j.val

theorem increment_eq (n : ℕ) (j : Edge n) :
    increment n j = fun x => x j := funext (W_step j)

end LPP.BrownianGrid
