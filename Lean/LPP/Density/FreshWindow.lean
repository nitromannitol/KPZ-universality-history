module

public import LPP.Density.FreshHeight
public import LPP.Density.EdgeLengthHeights
public import Mathlib.Order.Prod.Lex.Basic

/-! # Applying the uniform short-window estimate to selected edges, p. 61 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.Density

variable {ι : Type*} [Fintype ι]
  (t : ι → ℤ) (base : ι → (ι → ℝ) → ℝ)
  (hm : ∀ i, Measurable (base i))
  (ht : ∀ i (y z : ι → ℝ), (∀ j, t j < t i → y j = z j) → base i y = base i z)
  (boost : ι → ℝ) (index : ι → ℕ)
  (hindex : Function.Injective index) (hord : ∀ i j, t i < t j → index i < index j)

/-- Rank the vertices lexicographically by layer, then by a fixed numbering.
In particular, the order is chosen before observing the random heights. -/
theorem fresh_index_exists :
    ∃ index : ι → ℕ, Function.Injective index ∧ ∀ i j, t i < t j → index i < index j := by
  classical
  obtain ⟨e,he⟩ := Countable.exists_injective_nat ι
  let key := fun i => toLex (t i,e i)
  let pred := fun i => Finset.univ.filter fun j => key j < key i
  have hs (i j : ι) (h : key i < key j) : (pred i).card < (pred j).card := by
    apply Finset.card_lt_card
    constructor
    · intro k hk
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, (Finset.mem_filter.mp hk).2.trans h⟩
    · intro hc
      exact lt_irrefl _ (Finset.mem_filter.mp (hc (Finset.mem_filter.mpr
        ⟨Finset.mem_univ i, h⟩))).2
  refine ⟨fun i => (pred i).card, ?_, ?_⟩
  · intro i j h
    rcases lt_trichotomy (key i) (key j) with hl|heq|hg
    · exact ((hs i j hl).ne h).elim
    · exact he (congrArg Prod.snd (toLex_inj.mp heq))
    · exact ((hs j i hg).ne h.symm).elim
  · intro i j hij
    apply hs
    exact lt_of_not_ge fun h => hij.not_ge (Prod.Lex.toLex_le_toLex'.mp h).1

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p τ : ℝ} {R : ℕ}

include hindex hord in
theorem fresh_short_window_le (S : Finset ι) (nbr : ι → ι)
    (hn : ∀ i ∈ S, index (nbr i) < index i) (hp : 0 ≤ p)
    (hsmall : ∀ z : ℝ, μ {x | z + x ∈ shortWindow μ τ R} < ENNReal.ofReal p) :
    (Measure.pi (fun _ : ι => μ)).real
      {w | ∀ i ∈ S, boostedHeight t base hm ht boost w i -
        boostedHeight t base hm ht boost w (nbr i) ∈ shortWindow μ τ R} ≤ p ^ S.card :=
  fresh_height_edge_le t base hm ht boost index hindex hord μ S nbr
    (fun _ => shortWindow μ τ R) hn (fun _ _ => (isOpen_edgeWindow _ _ _).measurableSet)
    (fun _ _ z => ENNReal.toReal_le_of_le_ofReal hp (hsmall z).le)

include hindex hord in
/-- The two kinds of short edges have a common window. In the vertical case,
the later endpoint is the child, so the difference has the indicated sign. -/
theorem fresh_short_edges_le (S : Finset ι) (nbr : ι → ι)
    (hn : ∀ i ∈ S, index (nbr i) < index i)
    (hτ : 0 < τ) (hR : 0 < R) (hp : 0 ≤ p)
    (hsmall : ∀ z : ℝ, μ {x | z + x ∈ shortWindow μ τ R} < ENNReal.ofReal p)
    (len : (ι → ℝ) → ι → ι → ℝ)
    (hshort : ∀ i ∈ S, ∀ y, len y i (nbr i) < 1 →
      horizontalLen τ (y i - y (nbr i)) < 1 ∨
      parentLen τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R) (y i - y (nbr i)) < 1) :
    (Measure.pi (fun _ : ι => μ)).real
      {w | ∀ i ∈ S, len (boostedHeight t base hm ht boost w) i (nbr i) < 1} ≤ p ^ S.card := by
  apply le_trans _ (fresh_short_window_le t base hm ht boost index hindex hord S nbr hn hp hsmall)
  refine measureReal_mono fun w hw i hi => ?_
  rcases hshort i hi _ (hw i hi) with h|h
  · exact mem_shortWindow_of_abs_lt ((horizontalLen_lt_one_iff hτ).mp h)
  · exact (parentLen_lt_one_iff hτ (by positivity)).mp h

end LPP.Density
