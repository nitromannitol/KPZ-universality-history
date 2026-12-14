module

public import LPP.OrderedTests.Upper
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Eligibility for a coupling trial at an ordered level -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal

namespace LPP.OrderedTests
open ReportGrid ReportRadius Reports ReportAges ReportRatio Frequency Stationary
open Passing
open SeparationLaw (Sample)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {x x' : Model μ}
    {P : Finset ℕ} {G : ℕ → Grid} {V : ℕ → Set Report}
    {i k : ℕ} {ε M d U B : ℝ}

/-- The input test V and the grids G are both indexed by exponents.
We specify eligibility on the whole report space, including the
exceptional cell coordinates where the refinement formula is unavailable. -/
def eligible (x : Model μ) (G : ℕ → Grid) (P : Finset ℕ)
    (V : ℕ → Set Report) (U : ℝ) (i : ℕ) : Set Report :=
  reindex P V i ∩ upper x (reindex P G) P U i ∩
    {y | Inside x.t₀ (reindex P G i) y.1.2.1}

theorem measurable_eligible (h : Most x G P V ε M d) (U : ℝ) (hi : i < P.card) :
    MeasurableSet (eligible x G P V U i) := by
  refine ((measurable_reindex h hi).inter (measurable_upper ..)).inter ?_
  exact (Set.to_countable {c | Inside x.t₀ (reindex P G i) c}).measurableSet.preimage
    measurable_fst.snd.fst

theorem inside_obs {g : Grid} (hg : x.Ready g) {s : State}
    (hf : (x.obs g s).1.1 = false) : Inside x.t₀ g (x.obs g s).1.2.1 := by
  have h : ReportMartingale.seen x.root g x.n x.k x.K x.ℓ s ∈
      {y : Report | y.1.1 = false} := hf
  obtain ⟨c,hc,j,he⟩ := ReportMartingale.seen_kept x.hp hg.1 hg.2
    (fun _ he => he) h
  change Inside x.t₀ g (ReportMartingale.seen x.root g x.n x.k x.K x.ℓ s).1.2.1
  rw [he]
  exact retained_inside x.hn x.hK x.hp hg.1 hg.2 x.ht c hc

private theorem many_inter {Ω : Type*} {n : ℕ} {H : ℕ → Ω → Report}
    {E F V : ℕ → Set Report}
    (he : ∀ i < n, ∀ s, H i s ∈ E i → H i s ∈ F i → H i s ∈ V i) :
    many n H V (2*ε) ⊆ many n H E ε ∪ many n H F ε := by
  intro s hs
  let bad (W : ℕ → Set Report) := (Finset.range n).filter fun i => H i s ∉ W i
  have hsub : bad V ⊆ bad E ∪ bad F := by
    intro i hi
    obtain ⟨h,h'⟩ := Finset.mem_filter.mp hi
    by_cases hx : H i s ∈ E i
    · exact Finset.mem_union_right _ (Finset.mem_filter.mpr
        ⟨h,fun hy => h' (he i (Finset.mem_range.mp h) s hx hy)⟩)
    exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨h,hx⟩)
  have hcard : ((bad V).card:ℝ) ≤ (bad E).card + (bad F).card := by
    exact_mod_cast ((Finset.card_le_card hsub).trans (Finset.card_union_le ..))
  change 2*ε*n < ((bad V).card:ℝ) at hs
  change ε*n < ((bad E).card:ℝ) ∨ ε*n < ((bad F).card:ℝ)
  by_contra! h
  linarith only [hs,h.1,h.2,hcard]

theorem many_eligible_subset (hr : ∀ i < P.card, x.Ready (reindex P G i)) :
    many P.card (fun i => x.obs (reindex P G i)) (eligible x G P V U) (2*ε) ⊆
      many P.card (fun i => x.obs (reindex P G i)) (reindex P V) ε ∪
      many P.card (fun i => x.obs (reindex P G i)) (upper x (reindex P G) P U) ε :=
  many_inter (fun i hi _ he hf => ⟨⟨he,hf⟩,inside_obs (hr i hi) hf.1⟩)

/-- Count the flag only once, as both tests use the same root. -/
theorem eligible_probability {a b : ℝ} (h : Most x G P V ε M d)
    (hU : 0 ≤ U) (he : x.root = reindex P G 0)
    (hr : ∀ i < P.card, x.Ready (reindex P G i))
    (hf : (x.r.ν : Measure State).real (flag x.root x.n x.k x.K) ≤ a)
    (hd : (x.r.ν : Measure State).real
      (ReportMartingale.highDensity μ x.r.p P (reindex P G) x.n x.k x.K x.ℓ U ε) ≤ b) :
    (x.r.ν : Measure State).real
      (many P.card (fun i => x.obs (reindex P G i)) (eligible x G P V (2*U)) (2*ε)) ≤
      (a+M*(x.n:ℝ)^(-(10:ℝ)))+b := by
  refine le_trans ?_ ((measureReal_union_le ..).trans (add_le_add
    ((measureReal_union_le ..).trans (add_le_add hf h.loss.1)) hd))
  refine measureReal_mono ?_ (measure_ne_top _ _)
  intro s hs
  by_cases hh : s ∈ flag x.root x.n x.k x.K
  · exact Or.inl (Or.inl hh)
  rcases many_eligible_subset hr hs with h₁|h₂
  · rw [many_obs] at h₁
    exact Or.inl (Or.inr ⟨hh,h₁⟩)
  exact Or.inr ((many_upper_subset hU he P ε h₂).resolve_left hh)

theorem eligible_positive (h : Most x G P V ε M d) (hd : 0 < d) (hi : i < P.card)
    {y : Report} (hy : y ∈ eligible x G P V U i) :
    0 < (x.view y).a μ (reindex P G i) := by
  have hp := density_reindex h hi hy.1.1
  rw [Model.pair,ite_eq_right (by simp only [hy.1.2.1,Bool.false_eq_true,not_false_eq_true])] at hp
  exact lt_of_lt_of_le (ENNReal.mul_pos
    (ENNReal.ofReal_pos.mpr hd).ne'
    (ENNReal.ofReal_pos.mpr (div_pos x.hℓ (F_pos x.hμ x.r.label_gt _))).ne') hp

end LPP.OrderedTests

