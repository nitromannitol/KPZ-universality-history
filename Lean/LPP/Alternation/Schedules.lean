module

public import LPP.Alternation.Mark
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Counting prescribed cuts and possible marks, pp. 98–99 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Alternation
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity LocalKernel
open scoped Classical


variable {T n : ℤ} {b : ℝ} {U : Finset ℤ} {P : ℕ}

structure Spaced (U : Finset ℤ) (T : ℤ) (b : ℝ) : Prop where
  inside : ∀ u ∈ U, u ∈ Icc 0 T
  gap : ∀ u ∈ U, ∀ v ∈ U, u < v → b*T ≤ (v:ℝ)-u

theorem Spaced.card_le (h : Spaced U T b) (hT : 0 < T) (hb : 0 < b) :
    U.card ≤ (Finset.Icc (0:ℤ) ⌊1/b⌋).card := by
  have hT' : 0 < (T:ℝ) := by positivity
  have ht : 0 < b*T := by positivity
  let f (u : ℤ) := ⌊(u:ℝ)/(b*T)⌋
  have hf (u : ℤ) (hu : u ∈ U) (v : ℤ) (hv : v ∈ U) (he : f u = f v) : v ≤ u := by
    by_contra! hlt
    have h₁ := Int.lt_floor_add_one ((v:ℝ)/(b*T))
    unfold f at he
    rw [← he] at h₁
    have h₂ := Int.floor_le ((u:ℝ)/(b*T))
    have h₃ : 1 ≤ ((v:ℝ)-u)/(b*T) := (one_le_div ht).mpr (h.gap _ hu _ hv hlt)
    rw [sub_div] at h₃
    linarith only [h₁,h₂,h₃]
  refine Finset.card_le_card_of_injOn f (fun u hu => Finset.mem_Icc.mpr ?_)
    (fun u hu v hv he => le_antisymm (hf v hv u hu he.symm) (hf u hu v hv he))
  obtain ⟨hl,hr⟩ := h.inside _ hu
  refine ⟨Int.floor_nonneg.mpr (by positivity),Int.floor_le_floor ?_⟩
  rw [div_le_div_iff₀ ht hb]
  exact (mul_le_mul_of_nonneg_right (Int.cast_le.mpr hr) hb.le).trans_eq (by ring)

def choices (U : Finset ℤ) (G : Finset ℝ) (n : ℤ) : Finset Mark :=
  (U ×ˢ (G ×ˢ G)).image fun z => ⟨z.1,z.1+n,z.2.1,z.2.2⟩

def schedules (U : Finset ℤ) (G : Finset ℝ) (n : ℤ) (P : ℕ) : Finset (Fin P → Mark) :=
  Fintype.piFinset fun _ => choices U G n

theorem schedules_mem {G : Finset ℝ} {m : Fin P → Mark}
    (h : ∀ i, (m i).start ∈ U ∧ (m i).stop = (m i).start+n ∧
      (m i).first ∈ G ∧ (m i).second ∈ G) : m ∈ schedules U G n P := by
  apply Fintype.mem_piFinset.mpr
  intro i
  obtain ⟨hu,he,hf,hs⟩ := h i
  refine Finset.mem_image.mpr ⟨((m i).start,(m i).first,(m i).second),
    Finset.mem_product.mpr ⟨hu,Finset.mem_product.mpr ⟨hf,hs⟩⟩,?_⟩
  dsimp only
  rw [← he]

def countBound (b : ℝ) (G : Finset ℝ) (P : ℕ) : ℕ :=
  ((Finset.Icc (0:ℤ) ⌊1/b⌋).card * (G.card * G.card))^P

theorem schedules_card (h : Spaced U T b) (hT : 0 < T) (hb : 0 < b)
    (G : Finset ℝ) (n : ℤ) (P : ℕ) :
    (schedules U G n P).card ≤ countBound b G P := by
  rw [schedules,Fintype.card_piFinset_const,countBound]
  apply Nat.pow_le_pow_left
  refine Finset.card_image_le.trans ?_
  rw [Finset.card_product,Finset.card_product]
  exact Nat.mul_le_mul_right _ (h.card_le hT hb)

end LPP.Alternation
