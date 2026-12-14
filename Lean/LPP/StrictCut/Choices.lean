module

public import LPP.StrictCut.Split
public import LPP.SeparationLaw.Bounds
import Mathlib.Tactic.Ring

/-! # A common event over all cut ages, station pairs and options -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.StrictCut
open Profile Stationary SeparationLaw


def options (H : ℕ) : Finset (Option Source) :=
  insert none ((candidates H).image some)

def stations (H : ℕ) := Finset.Icc (-(H:ℤ)) (H:ℤ)

abbrev Choice := ℕ × Option Source × ℤ × ℤ × ℤ

def choices (k H : ℕ) : Finset Choice :=
  Finset.range (H+1) ×ˢ options H ×ˢ stations H ×ˢ stations H ×ˢ ({0,(k:ℤ)} : Finset ℤ)

def Bad (μ : Measure ℝ) (ℓ : ℝ) (x : Choice) : Set State :=
  {σ | After x.1 x.2.1 ∧ x.2.2.1 ≠ x.2.2.2.1 ∧
    |score μ x.1 x.2.1 x.2.2.1 x.2.2.2.2 σ -
      score μ x.1 x.2.1 x.2.2.2.1 x.2.2.2.2 σ| ≤ ℓ}

def Separated (μ : Measure ℝ) (k H : ℕ) (ℓ : ℝ) (σ : State) : Prop :=
  ∀ x ∈ choices k H, σ ∉ Bad μ ℓ x

theorem card_choices (k H : ℕ) : (choices k H).card ≤ 16 * (H+1)^5 := by
  have ho : (options H).card ≤ 2*(H+1)^2 := by
    refine (Finset.card_insert_le ..).trans ?_
    have he : ((candidates H).image some).card ≤ (H+1)^2 :=
      Finset.card_image_le.trans_eq (card_candidates H)
    have hn : 1 ≤ (H+1)^2 := Nat.one_le_pow _ _ (by omega)
    omega
  have hs : (stations H).card ≤ 2*(H+1) := by
    rw [stations,Int.card_Icc]
    omega
  have ht : ({0,(k:ℤ)} : Finset ℤ).card ≤ 2 :=
    (Finset.card_insert_le ..).trans_eq (by rw [Finset.card_singleton])
  simp only [choices,Finset.card_product,Finset.card_range]
  exact (Nat.mul_le_mul_left _ (Nat.mul_le_mul ho
    (Nat.mul_le_mul hs (Nat.mul_le_mul hs ht)))).trans_eq (by ring)

variable {μ : Measure ℝ} {k H s : ℕ} {o : Option Source} {σ : State} {ℓ : ℝ}

theorem measurableSet_bad (μ : Measure ℝ) (ℓ : ℝ) (x : Choice) : MeasurableSet (Bad μ ℓ x) := by
    by_cases h : After x.1 x.2.1 ∧ x.2.2.1 ≠ x.2.2.2.1
    · have he : Bad μ ℓ x = {σ | |score μ x.1 x.2.1 x.2.2.1 x.2.2.2.2 σ -
          score μ x.1 x.2.1 x.2.2.2.1 x.2.2.2.2 σ| ≤ ℓ} :=
        Set.ext fun _ => ⟨fun he => he.2.2,fun he => ⟨h.1,h.2,he⟩⟩
      rw [he]
      exact measurableSet_le (by fun_prop) measurable_const
    have he : Bad μ ℓ x = ∅ := eq_empty_of_forall_notMem fun _ h' => h ⟨h'.1,h'.2.1⟩
    rw [he]
    exact MeasurableSet.empty

theorem not_separated (μ : Measure ℝ) (k H : ℕ) (ℓ : ℝ) :
    {σ | ¬ Separated μ k H ℓ σ} = ⋃ x ∈ choices k H, Bad μ ℓ x := by
  ext σ
  simp [Separated]

theorem measurableSet_not_separated (μ : Measure ℝ) (k H : ℕ) (ℓ : ℝ) :
    MeasurableSet {σ | ¬ Separated μ k H ℓ σ} := by
  rw [not_separated]
  exact MeasurableSet.biUnion (Finset.countable_toSet _) fun x _ => measurableSet_bad ..

theorem Separated.strict (h : Separated μ k H ℓ σ) (hs : ∀ x, Update x σ)
    (hk : k ≤ H) (ht : s ≤ H) (ho : o ∈ options H) (ha : After s o)
    (hd : pick μ s o 0 σ < pick μ s o k σ)
    (hf : Feasible s k (pick μ s o 0 σ) (pick μ s o k σ)) :
    difference μ k o σ + ℓ < Δ s k (pick μ s o 0 σ) σ ∧
      Δ s k (pick μ s o k σ) σ + ℓ < difference μ k o σ := by
  have hl : pick μ s o 0 σ ∈ stations H := by
    obtain ⟨hl,hr⟩ := pick_mem μ s o 0 σ
    rw [stations,Finset.mem_Icc]
    omega
  have hr : pick μ s o k σ ∈ stations H := by
    obtain ⟨hl,hr⟩ := pick_mem μ s o k σ
    rw [stations,Finset.mem_Icc]
    omega
  have h' (i : ℤ) (hi : i ∈ ({0,(k:ℤ)} : Finset ℤ)) :
      ℓ < |score μ s o (pick μ s o 0 σ) i σ - score μ s o (pick μ s o k σ) i σ| := by
    refine lt_of_not_ge fun he =>
      h (s,o,pick μ s o 0 σ,pick μ s o k σ,i) ?_ ⟨ha,hd.ne,he⟩
    simp only [choices,Finset.mem_product,Finset.mem_range]
    exact ⟨Nat.lt_succ_of_le ht,ho,hl,hr,hi⟩
  exact strict_scores hs ha rfl rfl hf (h' 0 (by simp)) (h' k (by simp))

end LPP.StrictCut
