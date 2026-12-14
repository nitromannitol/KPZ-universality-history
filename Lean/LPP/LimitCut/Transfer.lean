module

public import LPP.TightGrid.Basic
public import Mathlib.MeasureTheory.Measure.Portmanteau
import Mathlib.Tactic.Linarith

/-! # Weak limits via the closures of all sufficiently late good fields, p. 147 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.LimitCut
open Landscape Layer Shape Contact TightGrid

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure Landscape.Field}
  {v α β d b R θ ψ c B s t u x y z : ℝ}
  {ω : Site → ℝ} {N : ℕ} {a i w : Site}

/-- A countably generated product filter chooses both the approximating
index and the field. The good sets need not be measurable. -/
theorem sequence_of_closures {Ω Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y]
    {g : ℕ → Ω → Y} {G : ℕ → Ω → Prop} {y : Y}
    (h : ∀ n : ℕ, y ∈ closure {z | ∃ m ≥ n, ∃ w, G m w ∧ g m w = z}) :
    ∃ k : ℕ → ℕ, ∃ w : ℕ → Ω, Tendsto k atTop atTop ∧ (∀ n, G (k n) (w n)) ∧
      Tendsto (fun n => g (k n) (w n)) atTop (𝓝 y) := by
  have hf : ∃ᶠ p : ℕ × Y in atTop ×ˢ 𝓝 y, ∃ w, G p.1 w ∧ g p.1 w = p.2 := by
    rw [frequently_iff]
    intro V hV
    obtain ⟨I,hI,U,hU,hs⟩ := mem_prod_iff.mp hV
    obtain ⟨n,hn⟩ := mem_atTop_sets.mp hI
    obtain ⟨O,ho,hopen,hy⟩ := mem_nhds_iff.mp hU
    obtain ⟨z,hz,m,hm,w,hw,he⟩ := mem_closure_iff.mp (h n) O hopen hy
    exact ⟨(m,z),hs ⟨hn _ hm,ho hz⟩,w,hw,he⟩
  obtain ⟨p,hp,hg⟩ := exists_seq_forall_of_frequently hf
  choose w hw he using hg
  exact ⟨Prod.fst ∘ p,w,tendsto_fst.comp hp,hw,(tendsto_snd.comp hp).congr'
    (Eventually.of_forall fun n => (he n).symm)⟩

/-- A property of every deterministic limit of good arrays holds almost
surely in any weak subsequential limit, provided failure is arbitrarily rare. -/
theorem transfer {k : ℕ → ℕ} (hk : Tendsto k atTop atTop)
    (hν : Tendsto (fun n => fieldLaw μ v α β d b (k n)) atTop (𝓝 ν))
    (P : Landscape.Field → Prop)
    (good : ∀ ε : ℝ, 0 < ε → ∃ G : ℕ → (Site → ℝ) → Prop,
      (∀ᶠ N : ℕ in atTop, (iid μ).real {ω | ¬ G N ω} ≤ ε) ∧
      ∀ (j : ℕ → ℕ) (w : ℕ → Site → ℝ) (M : Landscape.Field),
        Tendsto j atTop atTop → (∀ n, G (j n) (w n)) →
        Tendsto (fun n => interpolant (j n) v α β d b (w n)) atTop (𝓝 M) → P M) :
    ∀ᵐ M ∂(ν : Measure Landscape.Field), P M := by
  rw [ae_iff,← measureReal_eq_zero_iff]
  by_contra h
  let V := {M | ¬ P M}
  have hv : 0 < (ν : Measure Landscape.Field).real V :=
    lt_of_le_of_ne measureReal_nonneg (Ne.symm h)
  obtain ⟨ε,hε,he⟩ := exists_between hv
  obtain ⟨G,hG,hgood⟩ := good ε hε
  let U (n : ℕ) := (closure {M | ∃ m ≥ n, ∃ w, G m w ∧ interpolant m v α β d b w = M})ᶜ
  have ho (n) : IsOpen (U n) := isClosed_closure.isOpen_compl
  have hm : Monotone U := by
    intro n m hnm
    exact compl_subset_compl.mpr (closure_mono (fun _ ⟨j,hj,h⟩ => ⟨j,hnm.trans hj,h⟩))
  have hs : V ⊆ ⋃ n, U n := by
    intro M hM
    by_contra hn
    have hc : ∀ n, M ∈ (U n)ᶜ := fun n => fun hh => hn (mem_iUnion.mpr ⟨n,hh⟩)
    simp only [U,compl_compl] at hc
    obtain ⟨j,w,hj,hw,ht⟩ := sequence_of_closures hc
    exact hM (hgood j w M hj hw ht)
  have hp (n) : (ν : Measure Landscape.Field) (U n) ≤ ENNReal.ofReal ε := by
    refine (ProbabilityMeasure.le_liminf_measure_open_of_tendsto hν (ho n)).trans
      (liminf_le_of_frequently_le (Eventually.frequently ?_))
    filter_upwards [hk.eventually (eventually_ge_atTop n),hk.eventually hG] with j hj hg
    rw [fieldLaw_eq,Measure.map_apply (continuous_interpolant ..).measurable (ho n).measurableSet]
    refine le_trans (measure_mono (t := {ω | ¬ G (k j) ω}) ?_)
      ((ENNReal.ofReal_toReal (measure_ne_top _ _)).symm.le.trans (ENNReal.ofReal_le_ofReal hg))
    intro ω hw hω
    exact hw (subset_closure ⟨k j,hj,ω,hω,rfl⟩)
  have hu := le_of_tendsto (tendsto_measure_iUnion_atTop (μ := (ν : Measure Landscape.Field)) hm)
    (Eventually.of_forall hp)
  exact he.not_ge ((measureReal_mono hs).trans
    ((ENNReal.toReal_mono ENNReal.ofReal_ne_top hu).trans_eq (ENNReal.toReal_ofReal hε.le)))

end LPP.LimitCut
