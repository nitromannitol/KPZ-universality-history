module

public import LPP.Priced.StripValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Passing the optimal prices through the middle cut, p. 93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced.Prices
open Layer BlockDensity

variable {D : Prices} {s m t : ℤ} {S : Finset ℤ} {ω η ξ : ArrayEnv}

def toLeft (d q : ℝ) (ω : ArrayEnv) (h : (D.eligible s m t S).Nonempty) : Prices where
  input := D.input
  output := D.eligible s m t S
  input_ne := D.input_ne
  output_ne := h
  P := D.P
  Q := D.rightValue m t d q ω

def toRight (d q : ℝ) (ω : ArrayEnv) (h : (D.eligible s m t S).Nonempty) : Prices where
  input := D.eligible s m t S
  output := D.output
  input_ne := h
  output_ne := D.output_ne
  P := D.leftValue s m d q ω
  Q := D.Q

variable (d q A : ℝ) (h : (D.eligible s m t S).Nonempty)

theorem feasible_toLeft (ω : ArrayEnv) : (toLeft d q ω h).Feasible s m := by
  obtain ⟨y,hy⟩ := h
  obtain ⟨i,hi⟩ := (mem_eligible.mp hy).2.1
  obtain ⟨hi,hi'⟩ := Finset.mem_filter.mp hi
  exact feasible_iff.mpr ⟨i,hi,y,hy,hi'⟩

theorem feasible_toRight (ω : ArrayEnv) : (toRight d q ω h).Feasible m t := by
  obtain ⟨y,hy⟩ := h
  obtain ⟨j,hj⟩ := (mem_eligible.mp hy).2.2
  obtain ⟨hj,hj'⟩ := Finset.mem_filter.mp hj
  exact feasible_iff.mpr ⟨y,hy,j,hj,hj'⟩

theorem Vreal_toLeft (hs : ∀ v ∈ layers s m, η v = ω v)
    (ht : ∀ v ∈ layers m t, η v = ξ v) :
    (toLeft d q ξ h).Vreal s m d q ω = D.stripV s m t S d q η := by
  apply le_antisymm
  · apply Vreal_le d q ω (feasible_toLeft d q h ξ)
    intro i hi y hy hij
    change D.P i + K ω d q hij + D.rightValue m t d q ξ y ≤ _
    rw [← K_of_layers d q hij hs,← right_congr d q ht]
    exact (add_le_add (left_le d q η hi hij) le_rfl).trans (middle_le d q η hy)
  obtain ⟨y,hy,he⟩ := strip_attained d q η h
  obtain ⟨i,hi,hi',hf⟩ := left_attained d q η (mem_eligible.mp hy).2.1
  rw [he,hf,K_of_layers d q hi' hs,right_congr d q ht]
  exact entry_le_Vreal d q ω (D := toLeft d q ξ h) hi hy hi'

theorem Vreal_toRight (hs : ∀ v ∈ layers s m, η v = ξ v)
    (ht : ∀ v ∈ layers m t, η v = ω v) :
    (toRight d q ξ h).Vreal m t d q ω = D.stripV s m t S d q η := by
  apply le_antisymm
  · apply Vreal_le d q ω (feasible_toRight d q h ξ)
    intro y hy j hj hij
    change D.leftValue s m d q ξ y + K ω d q hij + D.Q j ≤ _
    rw [← K_of_layers d q hij ht,← left_congr d q hs,add_assoc]
    exact (add_le_add le_rfl (right_le d q η hj hij)).trans (middle_le d q η hy)
  obtain ⟨y,hy,he⟩ := strip_attained d q η h
  obtain ⟨j,hj,hj',hf⟩ := right_attained d q η (mem_eligible.mp hy).2.2
  rw [he,hf,K_of_layers d q hj' ht,left_congr d q hs,← add_assoc]
  exact entry_le_Vreal d q ω (D := toRight d q ξ h) hy hj hj'

include h in
/-- A new centering only translates the tested set. -/
theorem stripHit_iff {Y : Prices} {u v : ℤ} (hy : Y.Feasible u v)
    (he : Y.Vreal u v d q ω = D.stripV s m t S d q η) (E : Set ℝ) :
    η ∈ D.stripHit s m t S d q A E ↔
      ω ∈ Y.hit u v d q A ((fun r => r + (Y.m-D.m)/A) ⁻¹' E) := by
  have hz : Y.Yreal u v d q A ω + (Y.m-D.m)/A = D.stripYreal s m t S d q A η := by
    rw [Yreal,stripYreal,he]
    ring
  simp only [stripHit,hit,mem_ofPred_eq,mem_preimage,h,hy,true_and,hz]

theorem stripHit_splice_left (E : Set ℝ) :
    splice (layers s m) (ξ,ω) ∈ D.stripHit s m t S d q A E ↔
      ω ∈ (toLeft d q ξ h).hit s m d q A
        ((fun r => r + ((toLeft d q ξ h).m-D.m)/A) ⁻¹' E) := by
  apply stripHit_iff d q A h (feasible_toLeft d q h ξ)
  apply Vreal_toLeft d q h
  · exact fun v hv => by simp [splice,hv]
  · intro v hv
    have h' : v ∉ layers s m := fun hx => hx.2.not_gt hv.1
    simp [splice,h']

theorem stripHit_splice_right (E : Set ℝ) :
    splice (layers m t) (ξ,ω) ∈ D.stripHit s m t S d q A E ↔
      ω ∈ (toRight d q ξ h).hit m t d q A
        ((fun r => r + ((toRight d q ξ h).m-D.m)/A) ⁻¹' E) := by
  apply stripHit_iff d q A h (feasible_toRight d q h ξ)
  apply Vreal_toRight d q h
  · intro v hv
    have h' : v ∉ layers m t := fun hx => hv.2.not_gt hx.1
    simp [splice,h']
  · exact fun v hv => by simp [splice,hv]

end LPP.Priced.Prices
