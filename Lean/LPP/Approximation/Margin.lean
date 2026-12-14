module

public import LPP.Approximation.Packing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Sliding thresholds off the packed lists, p. 100 -/

@[expose] public section
noncomputable section

namespace LPP.Approximation

variable {I : Type*} {S : Finset (I → ℝ)} {a r D : ℝ} {N C : ℕ}

/-- Among C+1 candidates separated by 2r, at least one misses the
open r-neighborhoods of all C values. -/
theorem slide (hr : 0 < r) (hC : (C:ℝ)*(2*r) ≤ a/2) (hS : S.card ≤ C)
    (i : I) (x : ℝ) :
    ∃ y ∈ Set.Icc x (x+a/2), ∀ f ∈ S, r ≤ |f i - y| := by
  classical
  let t (k : ℕ) : ℝ := x + k*(2*r)
  have ht {k l : ℕ} (h : k < l) : t k + 2*r ≤ t l := by
    have h' : (k:ℝ)+1 ≤ l := by exact_mod_cast h
    unfold t
    linarith only [mul_le_mul_of_nonneg_right h' (by linarith : 0 ≤ 2*r)]
  by_contra! hn
  have hbad (k : Fin (C+1)) : ∃ f ∈ S, |f i - t k.val| < r := by
    refine hn _ ⟨le_add_of_nonneg_right (by positivity : (0:ℝ) ≤ k.val*(2*r)),?_⟩
    have h : (k.val:ℝ) ≤ C := by exact_mod_cast (show k.val ≤ C by omega)
    exact add_le_add_right ((mul_le_mul_of_nonneg_right h (by linarith)).trans hC) _
  choose f hf hv using hbad
  have hcard : S.card < (Finset.univ : Finset (Fin (C+1))).card := by
    simpa only [Finset.card_univ,Fintype.card_fin] using Nat.lt_succ_of_le hS
  obtain ⟨k,_,l,_,hne,he⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to
    (f := f) hcard (fun k _ => hf k)
  obtain ⟨h₁,h₂⟩ := abs_lt.mp (hv k)
  obtain ⟨h₃,h₄⟩ := abs_lt.mp (hv l)
  rw [he] at h₁ h₂
  rcases lt_or_gt_of_ne hne with h|h
  · linarith only [ht (show k.val < l.val from h),h₂,h₃]
  linarith only [ht (show l.val < k.val from h),h₁,h₄]

variable [Fintype I] [DecidableEq I]

/-- First use the unshifted code for a rough cardinality bound. After
shifting each threshold, the code remains injective and has a common
positive margin which does not depend on the family. -/
theorem threshold_margin (ha : 0 < a) (hN : 4*D/a+1 < N) (I : Type*) [Fintype I]
    [DecidableEq I] : ∃ r : ℝ, 0 < r ∧ ∀ S : Finset (I → ℝ), Separated a S →
      (∀ f ∈ S, ∀ i, |f i| ≤ D) →
      ∃ t : I × Fin N → ℝ, Set.InjOn (code t) ↑S ∧ ∀ f ∈ S, ∀ z, r ≤ |f z.1 - t z| := by
  let C := Fintype.card (Finset (I × Fin N))
  let r := a / (4*((C:ℝ)+1))
  have hr : 0 < r := by unfold r; positivity
  have hC : (C:ℝ)*(2*r) ≤ a/2 := by
    have h : r * (4*((C:ℝ)+1)) = a := div_mul_cancel₀ _ (by positivity)
    linarith only [hr,h]
  refine ⟨r,hr,?_⟩
  intro S hsep hD
  let u := fun z : I × Fin N => threshold a D z.2.val
  have hi : Set.InjOn (code u) ↑S :=
    hsep.inj ha hN hD fun _ => ⟨le_rfl,le_add_of_nonneg_right (by positivity)⟩
  have hs : S.card ≤ C := (Finset.card_image_of_injOn hi).symm.le.trans (Finset.card_le_univ _)
  choose t ht ht' using fun z : I × Fin N => slide hr hC hs z.1 (u z)
  exact ⟨t,hsep.inj ha hN hD ht,fun f hf z => ht' z f hf⟩

end LPP.Approximation
