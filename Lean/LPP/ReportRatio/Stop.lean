module

public import LPP.ReportRatio.Tail
public import LPP.BoxChecks.Laws
import Mathlib.Tactic.Linarith

/-! # First successful test starting from the coarsest fine level -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportRatio
open ReportGrid ReportLaw ReportAges Reports Refinements Stationary
open SeparationLaw (Sample)
open Profile (Realization)
open ReportMarks (Data)

namespace Model

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (x : Model μ) {g p : Grid}
    {A B : Set Report} {y : Report} {M ε : ℝ}
variable {S : Finset ℕ} {F : ℕ → Set Report} {G : ℕ → Grid}
    {i : ℕ} {w : Raw}

def halt (G : ℕ → Grid) (S : Finset ℕ) (F : ℕ → Set Report) (i : ℕ) : Set Report :=
  F i \ ⋃ j ∈ S.filter (i < ·), forget x.t₀ (G j) (G i) ⁻¹' F j

def atStop (p : Grid) (G : ℕ → Grid) (S : Finset ℕ) (F : ℕ → Set Report)
    (A : Set Report) (i : ℕ) : Set Report :=
  (forget x.t₀ p (G i) ⁻¹' A) ∩ x.halt G S F i

theorem measurable_atStop (hA : MeasurableSet A) (hF : ∀ i ∈ S, MeasurableSet (F i))
    (hi : i ∈ S) : MeasurableSet (x.atStop p G S F A i) := by
  refine (hA.preimage (measurable_forget ..)).inter
    ((hF i hi).diff (MeasurableSet.biUnion (Finset.countable_toSet _) ?_))
  exact fun j hj => (hF j (Finset.mem_filter.mp hj).1).preimage (measurable_forget ..)

theorem atStop_iff (hp : p.Valid) (hg : ∀ i ∈ S, (G i).Valid)
    (hn : ∀ i ∈ S, (G i).Nested p)
    (hl : ∀ i ∈ S, ∀ j ∈ S, i < j → (G i).Nested (G j)) (hi : i ∈ S) :
    observe x.t₀ (G i) w ∈ x.atStop p G S F A i ↔
      observe x.t₀ p w ∈ A ∧ observe x.t₀ (G i) w ∈ F i ∧
        ∀ j ∈ S, i < j → observe x.t₀ (G j) w ∉ F j := by
  simp only [atStop,halt,mem_inter_iff,mem_preimage,forget_observe (hn i hi) (hg i hi) hp,
    Set.mem_sdiff,mem_iUnion,not_exists]
  refine and_congr_right fun _ => and_congr_right fun _ => ?_
  constructor
  · intro h j hj hij
    have hh := h j (Finset.mem_filter.mpr ⟨hj,hij⟩)
    rwa [forget_observe (hl i hi j hj hij) (hg i hi) (hg j hj)] at hh
  intro h j hj
  obtain ⟨hj,hij⟩ := Finset.mem_filter.mp hj
  rw [forget_observe (hl i hi j hj hij) (hg i hi) (hg j hj)]
  exact h j hj hij

theorem stopped_unique (hp : p.Valid) (hg : ∀ i ∈ S, (G i).Valid)
    (hn : ∀ i ∈ S, (G i).Nested p)
    (hl : ∀ i ∈ S, ∀ j ∈ S, i < j → (G i).Nested (G j)) {j : ℕ}
    (hi : i ∈ S) (hj : j ∈ S)
    (h : observe x.t₀ (G i) w ∈ x.atStop p G S F A i)
    (h' : observe x.t₀ (G j) w ∈ x.atStop p G S F A j) : i = j := by
  obtain ⟨_,ha,hb⟩ := (x.atStop_iff hp hg hn hl hi).mp h
  obtain ⟨_,hc,hd⟩ := (x.atStop_iff hp hg hn hl hj).mp h'
  exact le_antisymm (le_of_not_gt fun hh => hd i hi hh ha) (le_of_not_gt fun hh => hb j hj hh hc)

theorem stopped_cover (hp : p.Valid) (hg : ∀ i ∈ S, (G i).Valid)
    (hn : ∀ i ∈ S, (G i).Nested p)
    (hl : ∀ i ∈ S, ∀ j ∈ S, i < j → (G i).Nested (G j))
    (hw : observe x.t₀ p w ∈ A) {ξ : ℝ} (hξ : ξ < 1) (hs : S.Nonempty)
    (hh : w ∉ BoxChecks.adverse G x.t₀ F S ξ) :
    ∃ i ∈ S, observe x.t₀ (G i) w ∈ x.atStop p G S F A i := by
  let T := S.filter fun i => observe x.t₀ (G i) w ∈ F i
  have ht : T.Nonempty := by
    by_contra h
    have he : (S.filter fun i => observe x.t₀ (G i) w ∉ F i) = S :=
      Finset.filter_true_of_mem (fun i hi hf => h ⟨i,Finset.mem_filter.mpr ⟨hi,hf⟩⟩)
    apply hh
    unfold BoxChecks.adverse
    simp only [mem_ofPred_eq,he]
    exact mul_lt_of_lt_one_left (by exact_mod_cast Finset.card_pos.mpr hs) hξ
  obtain ⟨hi,hf⟩ := Finset.mem_filter.mp (T.max'_mem ht)
  refine ⟨_,hi,(x.atStop_iff hp hg hn hl hi).mpr ⟨hw,hf,?_⟩⟩
  exact fun j hj hlt hf' => (T.le_max' j (Finset.mem_filter.mpr ⟨hj,hf'⟩)).not_gt hlt

end Model
end LPP.ReportRatio
