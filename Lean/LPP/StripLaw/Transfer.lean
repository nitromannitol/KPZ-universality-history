module

public import LPP.StripLaw.Basic
public import LPP.LimitCut.Transfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Fixed-error transfer from lattice couplings to joint limits, p. 149 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.StripLaw

open Landscape TightGrid LimitCut

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b h r y : ℝ}
  {N : ℕ} {S : Finset ℝ}

/-- Once every deterministic limit of good samples has property F, the
upper bound on the error transfers unchanged to the limiting measure. -/
theorem transfer_le {Ω Y : Type*} [MeasurableSpace Ω] [TopologicalSpace Y]
    [FirstCountableTopology Y] [MeasurableSpace Y] [BorelSpace Y]
    [HasOuterApproxClosed Y] {P : ProbabilityMeasure Ω}
    {Q : ProbabilityMeasure Y} {f : ℕ → Ω → Y}
    (hf : ∀ n, Measurable (f n)) (hq : Tendsto (fun n => P.map (f n)) atTop (𝓝 Q))
    (F : Y → Prop) (G : ℕ → Ω → Prop) {ε : ℝ} (he : 0 ≤ ε)
    (hp : ∀ᶠ n in atTop, (P : Measure Ω).real {ω | ¬ G n ω} ≤ ε)
    (hg : ∀ (j : ℕ → ℕ) (w : ℕ → Ω) (y : Y),
      Tendsto j atTop atTop → (∀ n, G (j n) (w n)) →
      Tendsto (fun n => f (j n) (w n)) atTop (𝓝 y) → F y) :
    (Q : Measure Y).real {y | ¬ F y} ≤ ε := by
  let U (n : ℕ) := (closure {y | ∃ m ≥ n, ∃ w, G m w ∧ f m w = y})ᶜ
  have ho (n) : IsOpen (U n) := isClosed_closure.isOpen_compl
  have hm : Monotone U := by
    intro n m hnm
    exact compl_subset_compl.mpr (closure_mono (fun _ ⟨j,hj,h⟩ => ⟨j,hnm.trans hj,h⟩))
  have hs : {y | ¬ F y} ⊆ ⋃ n, U n := by
    intro y hy
    by_contra hn
    have hc : ∀ n, y ∈ (U n)ᶜ := fun n => fun hh => hn (mem_iUnion.mpr ⟨n,hh⟩)
    simp only [U,compl_compl] at hc
    obtain ⟨j,w,hj,hw,ht⟩ := sequence_of_closures hc
    exact hy (hg j w y hj hw ht)
  have hb (n) : (Q : Measure Y) (U n) ≤ ENNReal.ofReal ε := by
    refine (ProbabilityMeasure.le_liminf_measure_open_of_tendsto hq (ho n)).trans
      (liminf_le_of_frequently_le (Eventually.frequently ?_))
    filter_upwards [eventually_ge_atTop n,hp] with j hj h₁
    rw [ProbabilityMeasure.toMeasure_map,Measure.map_apply (hf j) (ho n).measurableSet]
    refine le_trans (measure_mono (t:={ω | ¬ G j ω}) ?_)
      ((ENNReal.ofReal_toReal (measure_ne_top _ _)).symm.le.trans (ENNReal.ofReal_le_ofReal h₁))
    intro ω hw hω
    exact hw (subset_closure ⟨j,hj,ω,hω,rfl⟩)
  have hu := le_of_tendsto (tendsto_measure_iUnion_atTop (μ:=(Q : Measure Y)) hm)
    (Eventually.of_forall hb)
  exact (measureReal_mono hs).trans
    ((ENNReal.toReal_mono ENNReal.ofReal_ne_top hu).trans_eq (ENNReal.toReal_ofReal he))

end LPP.StripLaw
