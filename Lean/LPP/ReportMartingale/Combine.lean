module

public import LPP.ReportMartingale.ActualProbability
import Mathlib.Tactic.Linarith

/-! # Charging the shifted old tests and the current tests, §10.4 -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open ReportGrid Stationary ReportAges ReportRadius Frequency
open Reports ReportLaw ReportMarks

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {v K ℓ a ξ p D R u θ ε : ℝ} {n k m l j J : ℕ} {P Q : Finset ℕ}
  {C : ℕ → ℝ} {X Y : ℕ → Set State} {g : Grid} {σ : State}

/-- The unprojected test at index i reads the old boundary at i-j and
the new controls at i. The initial j indices are discarded separately. -/
def eligible (g : Grid) (n k : ℕ) (K : ℝ) (P : Finset ℕ) (j : ℕ)
    (X Y : ℕ → Set State) (i : ℕ) : Set State :=
  {σ | σ ∉ flag g n k K ∧ (j ≤ i → σ ∈ X (level P (i-j))) ∧ σ ∈ Y (level P i)}

theorem measurable_eligible (hX : ∀ i ∈ P, MeasurableSet (X i))
    (hY : ∀ i ∈ P, MeasurableSet (Y i)) {i : ℕ} (hi : i < P.card) :
    MeasurableSet (eligible g n k K P j X Y i) := by
  have hb : MeasurableSet {σ | j ≤ i → σ ∈ X (level P (i-j))} := by
    by_cases hj : j ≤ i
    · simpa [hj] using hX _ (level_mem ((Nat.sub_le i j).trans_lt hi))
    simp [hj]
  exact (measurableSet_flag ..).compl.inter (hb.inter (hY _ (level_mem hi)))

theorem count_eligible (hf : σ ∉ flag g n k K) :
    count P.card (fun i => (eligible g n k K P j X Y i)ᶜ) σ ≤
      (failures X P σ).card + ((failures Y P σ).card:ℝ) := by
  let A (j : ℕ) (T : ℕ → Set State) :=
    (Finset.range P.card).filter fun i => j ≤ i ∧ level P (i-j) ∈ failures T P σ
  let bad (E : ℕ → Set State) := (Finset.range P.card).filter fun i => σ ∈ E i
  let B := bad (fun i => (eligible g n k K P j X Y i)ᶜ)
  have hs : B ⊆ A j X ∪ A 0 Y := by
    intro i hi
    simp only [B,bad,Finset.mem_filter,mem_compl_iff] at hi
    obtain ⟨hr,he⟩ := hi
    have hr' := Finset.mem_range.mp hr
    rw [Finset.mem_union]
    by_contra! hh
    apply he
    refine ⟨hf,fun hj => ?_,?_⟩
    · by_contra hx
      exact hh.1 (Finset.mem_filter.mpr ⟨hr,hj,Finset.mem_filter.mpr
        ⟨level_mem ((Nat.sub_le i j).trans_lt hr'),hx⟩⟩)
    by_contra hy
    exact hh.2 (Finset.mem_filter.mpr ⟨hr,Nat.zero_le _,Finset.mem_filter.mpr
      ⟨level_mem hr',hy⟩⟩)
  have h := (Finset.card_le_card hs).trans ((Finset.card_union_le ..).trans
    (Nat.add_le_add (shifted_count P (failures X P σ) j)
      (shifted_count P (failures Y P σ) 0)))
  change (B.card:ℝ) ≤ _
  exact_mod_cast h

theorem eligible_failure (ν : ProbabilityMeasure State) :
    (ν : Measure State).real {σ | ε*P.card < count P.card
      (fun i => (eligible g n k K P j X Y i)ᶜ) σ} ≤
    (ν : Measure State).real (flag g n k K) +
      ((ν : Measure State).real (exceptional g n k K (ε/2) P X) +
        (ν : Measure State).real (exceptional g n k K (ε/2) P Y)) := by
  refine le_trans ?_ ((measureReal_union_le ..).trans (add_le_add le_rfl (measureReal_union_le ..)))
  apply measureReal_mono _ (measure_ne_top _ _)
  intro σ hs
  rw [mem_union,or_iff_not_imp_left,mem_union]
  intro hf
  change ε*P.card < count P.card (fun i => (eligible g n k K P j X Y i)ᶜ) σ at hs
  by_contra! hh
  have hx := le_of_not_gt (fun h => hh.1 ⟨hf,h⟩)
  have hy := le_of_not_gt (fun h => hh.2 ⟨hf,h⟩)
  linarith only [hx,hy,hs.trans_le (count_eligible hf)]

end LPP.ReportMartingale
