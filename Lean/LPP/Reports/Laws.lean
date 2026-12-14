module

public import LPP.Reports.Reading
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Densities on the retained report space including all bins -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reports
open Profile Stationary ReportGrid ReportLaw ReportAges Ancestors
open ReportMarks (Data)
open SeparationLaw (Source Sample point)
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {p g : Grid} {n k : ℕ} {K ℓ v : ℝ} {T : Report → ℝ≥0∞}

def counted (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (p g : Grid) (n k : ℕ) (K ℓ : ℝ) (x : Experiment) (T : Report → ℝ≥0∞) :=
  ∑ c ∈ g.retainedBelow p (region n K), ∑' j : ℤ, ∫⁻ y, T ((false,c,j),y) *
    score μ (-startAge n K) k (bin ℓ j) x g c y
    ∂reference μ (pinnedLaw ν) (-startAge n K) (g.box c)

theorem retained_inside (hn : 2 ≤ n) (hK : 1 ≤ K) (hp : p.Valid) (hg : g.Valid)
    (hr : g.Refines p) (ht : 16*p.T ≤ (n:ℤ))
    (c : Cell) (hc : c ∈ g.retainedBelow p (region n K)) : Inside (-startAge n K) g c := by
  obtain ⟨hl,hu⟩ := retained_time hn hK hp ht ((hr.mem_retainedBelow hg hp).mp hc)
  intro o ho
  have hm := hr.cell_subset hg hp c (hg.mem_sites.mp ho)
  exact ⟨hl.trans (hp.cell_after_bottom hm), ((hp.cell_before_top hm).trans hu).le⟩

theorem usual_law (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
    (hn : 2 ≤ n) (hK : 1 ≤ K) (hp : p.Valid) (hg : g.Valid)
    (hr : g.Refines p) (ht : 16*p.T ≤ (n:ℤ)) (hℓ : 0 < ℓ) (hT : Measurable T) :
    (∫⁻ σ in (flag p n k K)ᶜ,
      T (observe (-startAge n K) g (usual (-startAge n K) p n k K ℓ σ))
        ∂(ν : Measure State)) = counted μ ν p g n k K ℓ .ordinary T := by
  have he : (flag p n k K)ᶜ = ordinaryKept k g (g.retainedBelow p (region n K)) := by
    ext σ
    simp only [flag,mem_compl_iff,mem_ofPred,not_not,ordinaryKept,kept_iff_descendant hr hg hp]
  rw [he]
  apply ordinary_cells (T:=fun c j y => T ((false,c,j),y)) hμ hν hv hlim k hℓ hg
    (retained_inside hn hK hp hg hr ht) (fun _ _ _ => hT.comp (measurable_const.prodMk measurable_id))
  intro σ o hm ho
  rw [observe_kept hm ((kept_iff_descendant hr hg hp).mpr ho)]

theorem shifted_law (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
    (hn : 2 ≤ n) (hK : 1 ≤ K) (hp : p.Valid) (hg : g.Valid)
    (hr : g.Refines p) (ht : 16*p.T ≤ (n:ℤ)) (hℓ : 0 < ℓ) (hT : Measurable T) :
    (∫⁻ r, T (observe (-startAge n K) g (shifted μ (-startAge n K) k ℓ r))
        ∂truncated μ ν p n k K) = counted μ ν p g n k K ℓ .displaced T := by
  have he : accepted p n K = displacedKept g (g.retainedBelow p (region n K)) := by
    ext r
    exact kept_iff_descendant hr hg hp
  rw [truncated,he]
  apply displaced_cells (T:=fun c j y => T ((false,c,j),y)) hμ hν hv hlim k hℓ hg
    (retained_inside hn hK hp hg hr ht) (fun _ _ _ => hT.comp (measurable_const.prodMk measurable_id))
  intro r _
  rfl

end LPP.Reports
