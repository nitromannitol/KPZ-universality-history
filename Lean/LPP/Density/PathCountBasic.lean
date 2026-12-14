module

public import LPP.Density.CutoffPath
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Basic.Finite.Sigma
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Counting paths of prescribed length in the height graph, p. 61

The terminal vertex is included in the path index. Dropping the last
edge leaves at most D extensions of each shorter path, including those
that would revisit a vertex.
-/

@[expose] public section
noncomputable section
open Set

namespace LPP.Density

variable {ι : Type*}

/-- All walks of exactly R edges, from any vertex in M to any endpoint. -/
structure PathAtLength (A : ι → ι → Prop) (M : Set ι) (R : ℕ) where
  terminal : ι
  path : CutoffPath A M terminal
  length_eq : path.length = R

namespace PathAtLength

variable {A : ι → ι → Prop} {M : Set ι} {R D : ℕ}

def start (A : ι → ι → Prop) (x : M) : PathAtLength A M 0 :=
  ⟨x,.mark x.property,rfl⟩

theorem start_surjective (A : ι → ι → Prop) (M : Set ι) :
    Function.Surjective (start (M := M) A) := by
  rintro ⟨v,p,hp⟩
  cases p with
  | mark h => exact ⟨⟨v,h⟩,rfl⟩
  | step p e => simp [CutoffPath.length] at hp

def extend (z : Σ p : PathAtLength A M R, {x // A p.terminal x}) :
    PathAtLength A M (R+1) :=
  ⟨z.2,z.1.path.step z.2.property,by rw [CutoffPath.length,z.1.length_eq]⟩

theorem extend_surjective (A : ι → ι → Prop) (M : Set ι) (R : ℕ) :
    Function.Surjective (extend (A := A) (M := M) (R := R)) := by
  rintro ⟨v,p,hp⟩
  cases p with
  | mark h => simp [CutoffPath.length] at hp
  | @step x _ p e =>
    have h : p.length = R := Nat.succ.inj hp
    exact ⟨⟨⟨x,p,h⟩,⟨v,e⟩⟩,rfl⟩

variable [Finite ι]

instance (A : ι → ι → Prop) (M : Set ι) (R : ℕ) : Finite (PathAtLength A M R) := by
  induction R with
  | zero => exact Finite.of_surjective _ (start_surjective A M)
  | succ R ih => exact Finite.of_surjective _ (extend_surjective A M R)

instance (A : ι → ι → Prop) (M : Set ι) (R : ℕ) : Fintype (PathAtLength A M R) :=
  Fintype.ofFinite _

theorem card_le (hD : ∀ x, Nat.card {z // A x z} ≤ D) (M : Set ι) (R : ℕ) :
    Nat.card (PathAtLength A M R) ≤ Nat.card M * D^R := by
  induction R with
  | zero =>
    rw [pow_zero,mul_one]
    exact Nat.card_le_card_of_surjective _ (start_surjective A M)
  | succ R ih =>
    refine (Nat.card_le_card_of_surjective _ (extend_surjective A M R)).trans ?_
    rw [Nat.card_sigma]
    refine (Finset.sum_le_sum (fun p _ => hD p.terminal)).trans ?_
    rw [Finset.sum_const,Finset.card_univ,smul_eq_mul,← Nat.card_eq_fintype_card,
      pow_succ,← mul_assoc]
    exact Nat.mul_le_mul_right D ih

theorem card_le_two (hM : Nat.card M ≤ 2) (hD : ∀ x, Nat.card {z // A x z} ≤ D)
    (R : ℕ) : Fintype.card (PathAtLength A M R) ≤ 2 * D^R := by
  rw [← Nat.card_eq_fintype_card]
  exact (card_le hD M R).trans (Nat.mul_le_mul_right _ hM)

end PathAtLength

end LPP.Density
