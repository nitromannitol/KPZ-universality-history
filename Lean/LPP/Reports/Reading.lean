module

public import LPP.Reports.Observation
public import LPP.ReportLaw.Proposition
public import LPP.ReportAges.Truncation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Ordinary and displaced reports on the original sample spaces -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reports
open Profile Stationary ReportGrid ReportLaw ReportAges Ancestors
open ReportMarks (Data)
open SeparationLaw (Source Sample point)
open scoped Classical

def chosen (k : ℕ) (σ : State) : Site :=
  Layer.back σ (site 0 0) (-((τ 0 0 k σ).toNat:ℤ))

def usual (t₀ : ℤ) (p : Grid) (n k : ℕ) (K ℓ : ℝ) (σ : State) : Raw :=
  (((if σ ∈ flag p n k K then true else false),chosen k σ,index ℓ (H 0 σ 0-H 0 σ k)),actual t₀ σ)

def shifted (μ : Measure ℝ) (t₀ : ℤ) (k : ℕ) (ℓ : ℝ) (r : Sample) : Raw :=
  ((false,point r.1,index ℓ (SeparationLaw.observed μ r 0-SeparationLaw.observed μ r k)),
    actual t₀ r.2)

theorem measurable_chosen (k : ℕ) : Measurable (chosen k) := by
  have ht : Measurable (fun x : ℕ∞ => -(x.toNat:ℤ)) := measurable_of_countable _
  have hb : Measurable (fun y : State × ℤ => Layer.back y.1 (site 0 0) y.2) :=
    measurable_from_prod_countable_left (measurable_back _)
  exact hb.comp (measurable_id.prodMk (ht.comp (measurable_τ 0 0 k)))

theorem measurable_usual (t₀ : ℤ) (p : Grid) (n k : ℕ) (K ℓ : ℝ) :
    Measurable (usual t₀ p n k K ℓ) := by
  have hf : Measurable (fun σ => (if σ ∈ flag p n k K then true else false)) :=
    Measurable.ite (measurableSet_flag ..) measurable_const measurable_const
  have hi : Measurable (fun σ => index ℓ (H 0 σ 0-H 0 σ k)) := by fun_prop
  unfold usual
  exact (hf.prodMk ((measurable_chosen k).prodMk hi)).prodMk (measurable_actual t₀)

theorem measurable_shifted (μ : Measure ℝ) (t₀ : ℤ) (k : ℕ) (ℓ : ℝ) :
    Measurable (shifted μ t₀ k ℓ) := by
  have hp : Measurable point := measurable_of_countable _
  have hm (i : ℤ) := (measurable_pi_apply i).comp (SeparationLaw.measurable_observed μ)
  exact (measurable_const.prodMk ((hp.comp measurable_fst).prodMk
    ((measurable_index ℓ).comp ((hm 0).sub (hm k))))).prodMk
      ((measurable_actual t₀).comp measurable_snd)

variable {p g : Grid} {n k : ℕ} {K : ℝ} {σ : State} {o : Source}

theorem observe_kept (hm : SeparationLaw.meeting k o σ) (hk : kept p n K o)
    (t₀ : ℤ) (g : Grid) (ℓ : ℝ) :
    observe t₀ g (usual t₀ p n k K ℓ σ) =
      ((false,g.locate (point o),index ℓ (H 0 σ 0-H 0 σ k)),report t₀ g (g.locate (point o)) σ) := by
  have hf : σ ∉ flag p n k K := fun h => h ⟨o,hm,hk⟩
  have he : chosen k σ = point o := by rw [chosen,hm.1,ENat.toNat_natCast,hm.2]
  simp [observe,usual,hf,he,report]

theorem observe_flag (hf : σ ∈ flag p n k K) (t₀ : ℤ) (g : Grid) (ℓ : ℝ) :
    observe t₀ g (usual t₀ p n k K ℓ σ) =
      ((true,0,0),expose t₀ ∅ (actual t₀ σ)) := by simp [observe,usual,hf]

theorem observe_shifted (μ : Measure ℝ) (r : Sample) (t₀ : ℤ) (g : Grid) (k : ℕ) (ℓ : ℝ) :
    observe t₀ g (shifted μ t₀ k ℓ r) = ((false,g.locate (point r.1),
      index ℓ (SeparationLaw.observed μ r 0-SeparationLaw.observed μ r k)),
      report t₀ g (g.locate (point r.1)) r.2) := rfl

end LPP.Reports
