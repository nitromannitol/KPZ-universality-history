module

public import LPP.Density.CutoffPath
import Mathlib.Tactic.Linarith

/-!
# Truncated distances from the marked sites, p. 61

Maximizing 1 minus the path length, with zero as an additional candidate,
implements the truncation and the convention for unreachable vertices.
The maximum preserves the common perturbation bound on the path lengths.
-/

@[expose] public section
noncomputable section
open Set

namespace LPP.Density

variable {ι : Type*}

def cutoffScores (A : ι → ι → Prop) (M : Set ι) (R : ℕ) (len : ι → ι → ℝ) (v : ι) :
    Set ℝ :=
  insert 0 ((fun p => 1 - p.cost len) '' {p : CutoffPath A M v | p.length ≤ R})

def χ (A : ι → ι → Prop) (M : Set ι) (R : ℕ) (len : ι → ι → ℝ) (v : ι) : ℝ :=
  sSup (cutoffScores A M R len v)

variable [Finite ι] {A : ι → ι → Prop} {M : Set ι} {R : ℕ}
  {len len' : ι → ι → ℝ} {v : ι} {δ : ℝ}

theorem finite_cutoffScores (A : ι → ι → Prop) (M : Set ι) (R : ℕ) (len : ι → ι → ℝ)
    (v : ι) : (cutoffScores A M R len v).Finite :=
  ((CutoffPath.finite_le A M R v).image (fun p => 1 - p.cost len)).insert 0

theorem χ_nonneg (A : ι → ι → Prop) (M : Set ι) (R : ℕ) (len : ι → ι → ℝ)
    (v : ι) : 0 ≤ χ A M R len v :=
  le_csSup (finite_cutoffScores A M R len v).bddAbove (mem_insert _ _)

theorem CutoffPath.score_le_χ (p : CutoffPath A M v) (hR : p.length ≤ R) (len : ι → ι → ℝ) :
    1 - p.cost len ≤ χ A M R len v :=
  le_csSup (finite_cutoffScores A M R len v).bddAbove (Or.inr ⟨p,hR,rfl⟩)

omit [Finite ι] in
theorem χ_le {b : ℝ} (hb : 0 ≤ b)
    (h : ∀ p : CutoffPath A M v, p.length ≤ R → 1 - p.cost len ≤ b) :
    χ A M R len v ≤ b := by
  apply csSup_le (show (cutoffScores A M R len v).Nonempty from ⟨0,mem_insert _ _⟩)
  rintro _ (rfl | ⟨p,hp,rfl⟩)
  · exact hb
  · exact h p hp

omit [Finite ι] in
theorem χ_le_one (hn : ∀ ⦃x y⦄, A x y → 0 ≤ len x y) (M : Set ι) (R : ℕ) (v : ι) :
    χ A M R len v ≤ 1 :=
  χ_le zero_le_one fun p _ => sub_le_self _ (p.cost_nonneg hn)

theorem χ_mark (hn : ∀ ⦃x y⦄, A x y → 0 ≤ len x y) (R : ℕ) (hv : v ∈ M) :
    χ A M R len v = 1 := by
  refine le_antisymm (χ_le_one hn M R v) ?_
  simpa only [CutoffPath.cost,sub_zero] using
    (CutoffPath.mark (A := A) hv).score_le_χ (R := R) (Nat.zero_le _) len

theorem χ_zero_of_not_mem (hv : ¬InCutoffBall A M R v) (len : ι → ι → ℝ) :
    χ A M R len v = 0 :=
  le_antisymm (χ_le le_rfl fun p hp => (hv ⟨p,hp⟩).elim) (χ_nonneg ..)

theorem exists_path_of_χ_pos (h : 0 < χ A M R len v) :
    ∃ p : CutoffPath A M v, p.length ≤ R ∧ p.cost len < 1 ∧
      χ A M R len v = 1 - p.cost len := by
  have hs : χ A M R len v ∈ cutoffScores A M R len v :=
    Set.Nonempty.csSup_mem ⟨0,mem_insert _ _⟩ (finite_cutoffScores ..)
  rcases hs with he | ⟨p,hp,he⟩
  · exact (h.ne' he).elim
  · exact ⟨p,hp,sub_pos.mp (he.trans_gt h),he.symm⟩

theorem χ_pos_iff :
    0 < χ A M R len v ↔ ∃ p : CutoffPath A M v, p.length ≤ R ∧ p.cost len < 1 := by
  constructor
  · intro h
    obtain ⟨p,hp,hc,_⟩ := exists_path_of_χ_pos h
    exact ⟨p,hp,hc⟩
  · rintro ⟨p,hp,hc⟩
    exact (sub_pos.mpr hc).trans_le (p.score_le_χ hp len)

theorem χ_le_add (hδ : 0 ≤ δ) (h : ∀ ⦃x y⦄, A x y → |len x y - len' x y| ≤ δ)
    (M : Set ι) (R : ℕ) (v : ι) :
    χ A M R len v ≤ χ A M R len' v + R*δ := by
  refine χ_le (add_nonneg (χ_nonneg ..) (mul_nonneg (Nat.cast_nonneg _) hδ)) ?_
  intro p hp
  have he := (p.cost_lipschitz h).trans
    (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hp) hδ)
  linarith only [(abs_le.mp he).1,p.score_le_χ hp len']

theorem χ_lipschitz (hδ : 0 ≤ δ) (h : ∀ ⦃x y⦄, A x y → |len x y - len' x y| ≤ δ)
    (M : Set ι) (R : ℕ) (v : ι) :
    |χ A M R len v - χ A M R len' v| ≤ R*δ := by
  have h' : ∀ ⦃x y⦄, A x y → |len' x y - len x y| ≤ δ := by
    intro x y e
    rw [abs_sub_comm]
    exact h e
  rw [abs_le]
  constructor <;> linarith only [χ_le_add hδ h M R v,χ_le_add hδ h' M R v]

end LPP.Density
