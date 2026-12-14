module

public import LPP.CommonPrefix.Family
public import LPP.InnerBox.Meeting
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The auxiliary cuts for ordinary reference paths stopped at the prefix -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PrefixTests
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open scoped Classical

open RewardTrial

open BoundaryData Walk ReportMarks

variable {μ : Measure ℝ} {z : Data} {t₀ : ℤ} {P₀ C D σ δ : ℝ}
    {p : Plan} {π τ : Trace} {η : ArrayEnv} {w : Cuts} {X : Site → ℝ}

theorem cuts (ha : Auxiliary X w C δ η) (he : Agrees X w.l w.r D η z.2)
    (hD : C ≤ D) (hl : t₀ ≤ w.l) (hr : w.r ≤ 0)
    (hπ : Tight μ none z t₀ w.l w.r π) (hτ : Tight μ none z t₀ w.l w.r τ)
    (hu : Plan.Unique μ none z t₀)
    (hδ : δ ∈ Ioo (0:ℝ) (1/4)) (hσ : σ < δ/8)
    (h₁ : Within X w.l w.r D π) (h₂ : Within X w.l w.r D τ)
    (hw : Windows X w δ σ π τ) :
    Within X w.l w.r C π ∧ π w.u = τ w.u ∧ π w.v ≠ τ w.v := by
  obtain ⟨hm,hx,hy,ha',hb',hn⟩ := ha.bounds_two he hD hl hπ hτ hδ hσ h₁ h₂ hw
  have ht := hl.trans w.lu.le
  have h₃ := hπ.sub w.lu.le w.vr.le
  have h₄ := hτ.sub w.lu.le w.vr.le
  obtain ⟨σ,hσ',h₅,h₆⟩ := ha.inner.exchange (he.sub w.lu.le w.vr.le)
    hD ht w.uv.le h₃ h₄ ha.add ha.reach (by linarith only [hδ.2])
    (h₁.sub w.lu.le w.vr.le) (h₂.sub w.lu.le w.vr.le) hx hy ha' hb'
  have hh := hu.eqOn h₃ hσ' (w.vr.le.trans hr) ht h₆.symm
  exact ⟨hm,(hh (show w.u ∈ Icc w.u w.v from ⟨le_rfl,w.uv.le⟩)).trans h₅,hn⟩

theorem crossing {α : Bool → Trace} (hr : p.RefPaths μ none z t₀ α)
    (hu : Plan.Unique μ none z t₀) (ht : p.s₁ ≤ 0) (hl : t₀ ≤ w.u)
    (he : p.t₃ ≤ p.s₁) (hm : α false w.u = α true w.u) (hd : α false w.v ≠ α true w.v) :
    ∃ t ∈ Ico w.u w.v, p.Meet α (vertex (α false) t) := by
  let F := (Finset.Ico w.u w.v).filter fun s => α false s = α true s
  have hn : F.Nonempty := ⟨w.u,Finset.mem_filter.mpr ⟨Finset.mem_Ico.mpr ⟨le_rfl,w.uv⟩,hm⟩⟩
  let t := F.max' hn
  have hh : t ∈ F := F.max'_mem hn
  obtain ⟨h₁,h₂⟩ := Finset.mem_filter.mp hh
  obtain ⟨ha,hb'⟩ := Finset.mem_Ico.mp h₁
  refine ⟨t,⟨ha,hb'⟩,?_⟩
  rw [Plan.Meet,layer_vertex,fst_vertex]
  refine ⟨rfl,h₂.symm,?_⟩
  intro r h heq
  rcases lt_or_ge r w.v with h₃|h₃
  · exact h.1.not_ge (F.le_max' r (Finset.mem_filter.mpr
      ⟨Finset.mem_Ico.mpr ⟨ha.trans h.1.le,h₃⟩,heq⟩))
  have h₄ := h.2.trans he
  exact hd (hu.eqOn ((hr false).1.sub le_rfl h₄) ((hr true).1.sub le_rfl h₄)
    (h₄.trans ht) le_rfl heq ⟨hl.trans w.uv.le,h₃⟩)

end LPP.PrefixTests
