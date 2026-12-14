module

public import LPP.PrefixTests.Early
public import LPP.Refinements.Ordinary
public import LPP.CommonPrefix.Exterior
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Forcing the ordinary selection on the full successful draw -/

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

open Refinements (View Reference)
open TerminalRoute (fresh Refill freshQ)

variable {V : View} {u : ArrayEnv} {r : Targets.Frame} {sel : Option Site} {z₀ ℓ a : ℝ}

theorem hit (hp : p.Sized) (hv : V.c = p.f.c)
    (h : p.Family μ (draw p V u η) V.t₀ P₀)
    (hu : UniqueData μ V.t₀ (draw p V u η))
    (ht : p.s₁ ≤ 0) (ha : Auxiliary p.f.X hp.good.cuts C p.z₀ u)
    (hC : 1 ≤ C) (hΛ : 10*(C+1) ≤ (p.f.g.Λ:ℝ))
    (hδ : p.z₀ ∈ Ioo (0:ℝ) (1/4)) (hσ : 2*p.α < p.z₀/8)
    {q : ℝ} (hd : p.Decision μ none (draw p V u η) V P₀ δ q)
    (hm : p.m μ none (prior p V u) V.t₀ P₀ ∈ Ico q (q+δ)) :
    Reference.assemble 0 (fresh p) (u,η) ∈ V.wins p.f.g := by
  let y := draw p V u η
  have hb := hd.bin.mpr ((early_values p μ V P₀ u η).1 ▸ hm)
  obtain ⟨π,huse⟩ := hd.use hb
  have hr := h.ordinary
  have huni := hr.unique hu
  have hx := point_mem hp hr huni ht ha (draw_agrees hp) hC hΛ hδ hσ
  have hm' := (Plan.point_iff (hp.cell_time hx)).mp
    (rfl : p.point μ V.t₀ y = p.point μ V.t₀ y)
  have hs := (huse.meeting hr (p.paths_spec μ none V.t₀ y) h.last ht huni h.sides hx).mpr hm'
  unfold Refinements.View.wins
  rw [hv]
  exact mem_iUnion₂.mpr ⟨_,hp.good.grid.mem_sites.mpr hx,hs,hb⟩

theorem typical_draw [IsProbabilityMeasure μ] (h : typical μ V.t₀ (box p) V.z) :
    ∀ᵐ u ∂iid μ, ∀ᵐ η ∂iid μ, UniqueData μ V.t₀ (draw p V u η) := by
  have h' := (Reference.assemble_preserving μ 0 (fresh p)).quasiMeasurePreserving.ae h
  exact Measure.ae_ae_of_ae_prod h'

end LPP.PrefixTests
