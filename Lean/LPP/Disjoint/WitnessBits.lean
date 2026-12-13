module

public import LPP.Disjoint.Witness
public import Mathlib.Data.Bool.Basic

/-!
# Bit witnesses and the two conditional events of (3.14)

Proved, pp. 42–43. Prescriptions of zeros can be dropped from a
witness of an increasing event. Conditional on the common bits, a
pair of disjoint witnesses yields an all-ones subcube for the first
word and a subcube with the second prescription reversed for the two
words. Both descriptions use the same compatible witness pairs.
-/

@[expose] public section

open Set

namespace LPP.Disjoint

variable {ι κ : Type*} {E F : Set (ι → Bool)} {x : ι → Bool} {S T : Finset ι}

/-- On an increasing event a zero in the witness is redundant. -/
theorem Witness.filter_ones (h : Witness E x S) (hE : IsUpperSet E) :
    Witness E x (S.filter fun i ↦ x i = true) := by
  intro y hy
  refine h.of_le_on hE fun i hi ↦ Bool.le_iff_imp.mpr fun hx ↦ ?_
  exact (hy i (Finset.mem_filter.mpr ⟨hi, hx⟩)).trans hx

def forcesOnes (E : Set (ι → Bool)) (S : Finset ι) : Prop :=
  Witness E (fun _ ↦ true) S

theorem mem_box_iff_ones (hE : IsUpperSet E) (hF : IsUpperSet F) :
    x ∈ box E F ↔ ∃ S T : Finset ι, Disjoint S T ∧ forcesOnes E S ∧ forcesOnes F T ∧
      (∀ i ∈ S, x i = true) ∧ (∀ i ∈ T, x i = true) := by
  constructor
  · rintro ⟨S, T, hd, he, hf⟩
    have hs (i : ι) (hi : i ∈ S.filter fun j ↦ x j = true) := (Finset.mem_filter.mp hi).2
    have ht (i : ι) (hi : i ∈ T.filter fun j ↦ x j = true) := (Finset.mem_filter.mp hi).2
    exact ⟨_, _, hd.mono (Finset.filter_subset _ _) (Finset.filter_subset _ _),
      (he.filter_ones hE).congr hs, (hf.filter_ones hF).congr ht, hs, ht⟩
  · rintro ⟨S, T, hd, he, hf, hs, ht⟩
    exact ⟨S, T, hd, Witness.congr he (fun i hi ↦ (hs i hi).symm),
      Witness.congr hf (fun i hi ↦ (ht i hi).symm)⟩

/-- A mask of free coordinates. All remaining bits take their common
values in both words. -/
def fillBits (free fixed x : ι → Bool) (i : ι) : Bool :=
  if free i then x i else fixed i

def compatibleBits (free fixed : ι → Bool) (S : Finset ι) : Prop :=
  ∀ i ∈ S, free i = false → fixed i = true

def bitCube (S T : Finset ι) : Set (ι → Bool) :=
  {x | (∀ i ∈ S, x i = true) ∧ ∀ i ∈ T, x i = false}

def freeBits (free : ι → Bool) (S : Finset ι) : Finset ι :=
  S.filter fun i ↦ free i = true

theorem fillBits_eq_true_iff (free fixed : ι → Bool) :
    (∀ i ∈ S, fillBits free fixed x i = true) ↔
      compatibleBits free fixed S ∧ ∀ i ∈ freeBits free S, x i = true := by
  constructor
  · intro h
    constructor
    · intro i hi hf
      simpa [fillBits, hf] using h i hi
    · intro i hi
      obtain ⟨hi, hf⟩ := Finset.mem_filter.mp hi
      simpa [fillBits, hf] using h i hi
  · rintro ⟨hc, hx⟩ i hi
    cases hf : free i with
    | false => simpa [fillBits, hf] using hc i hi hf
    | true => simpa [fillBits, hf] using hx i (Finset.mem_filter.mpr ⟨hi, hf⟩)

def bitPair (free fixed : ι → Bool) (E F : Set (ι → Bool)) (S T : Finset ι) : Prop :=
  Disjoint S T ∧ forcesOnes E S ∧ forcesOnes F T ∧
    compatibleBits free fixed S ∧ compatibleBits free fixed T

variable (free fixed : ι → Bool) (A B : κ → Set (ι → Bool))

/-- The conditional disjoint event is a union of subcubes requiring only
ones, with compatible witness pairs as indices. -/
theorem bit_box_event [DecidableEq ι] (ha : ∀ k, IsUpperSet (A k)) (hb : ∀ k, IsUpperSet (B k)) :
    {x | ∃ k, fillBits free fixed x ∈ box (A k) (B k)} =
      {x | ∃ k S T, bitPair free fixed (A k) (B k) S T ∧
        x ∈ bitCube (freeBits free S ∪ freeBits free T) ∅} := by
  ext x
  constructor
  · rintro ⟨k, hk⟩
    obtain ⟨S, T, hd, he, hf, hs, ht⟩ := (mem_box_iff_ones (ha k) (hb k)).mp hk
    obtain ⟨h₁, h₂⟩ := (fillBits_eq_true_iff free fixed).mp hs
    obtain ⟨h₃, h₄⟩ := (fillBits_eq_true_iff free fixed).mp ht
    refine ⟨k, S, T, ⟨hd, he, hf, h₁, h₃⟩, ?_, by simp⟩
    intro i hi
    exact (Finset.mem_union.mp hi).elim (h₂ i) (h₄ i)
  · rintro ⟨k, S, T, ⟨hd, he, hf, h₁, h₃⟩, hx, -⟩
    exact ⟨k, (mem_box_iff_ones (ha k) (hb k)).mpr ⟨S, T, hd, he, hf,
      (fillBits_eq_true_iff _ _).mpr ⟨h₁, fun i hi ↦ hx i (Finset.mem_union_left _ hi)⟩,
      (fillBits_eq_true_iff _ _).mpr ⟨h₃, fun i hi ↦ hx i (Finset.mem_union_right _ hi)⟩⟩⟩

/-- The same pairs, with zeros prescribed on the second free witness,
produce a subset of the conditional two-word event. -/
theorem bit_pair_event_subset :
    {x | ∃ k S T, bitPair free fixed (A k) (B k) S T ∧
        x ∈ bitCube (freeBits free S) (freeBits free T)} ⊆
      {x | ∃ k, fillBits free fixed x ∈ A k ∧
        fillBits free fixed (fun i ↦ !(x i)) ∈ B k} := by
  rintro x ⟨k, S, T, ⟨-, he, hf, h₁, h₃⟩, hx, hy⟩
  refine ⟨k, he _ ((fillBits_eq_true_iff _ _).mpr ⟨h₁, hx⟩),
    hf _ ((fillBits_eq_true_iff _ _).mpr ⟨h₃, ?_⟩)⟩
  intro i hi
  simp [hy i hi]

end LPP.Disjoint
