module

public import LPP.PrefixTests.Hit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The one-report ordinary density bound of Lemma 10.1(i) -/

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

variable [IsProbabilityMeasure μ] {ρ m L : ℝ} {G₀ G₁ G₂ : Set ArrayEnv} {j : ℤ}

/-- Geometric conditions on a single level, independent of the cell's
exterior weights and the terminal bin. -/
structure Level (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : Plan) (r : Targets.Frame)
    (C ρ m L : ℝ) (G₀ G₁ G₂ : Set ArrayEnv) : Prop where
  size : TerminalRoute.Sized p r
  radius : L+1 ≤ r.p.z₂
  room : 2*p.C+2*p.f.γ ≤ p.f.b₀*(p.f.g.D-2)
  bound : 1 ≤ C
  span : 10*(C+1) ≤ (p.f.g.Λ:ℝ)
  center : p.z₀ ∈ Ioo (0:ℝ) (1/4)
  small : 2*p.α < p.z₀/8
  aux : 9/10 ≤ (iid μ).real {u | Auxiliary p.f.X size.early.good.cuts C p.z₀ u}
  rewards : RewardTests μ p ρ m G₀ G₁ G₂
  positive : 0 < m

namespace Level

variable (H : Level μ p r C ρ m L G₀ G₁ G₂)

def passes (H : Level μ p r C ρ m L G₀ G₁ G₂) (V : View) (j : ℤ) (ℓ a : ℝ) : Prop :=
  V.c = p.f.c ∧ V.bin = Ico ((j:ℝ)*ℓ) (j*ℓ+ℓ) ∧
  ((false,p.f.c,j),V.z) ∈ BoundaryTest.test μ V.t₀ V.k p.f.g p.f.d p.f.b p.f.A L p.B₀ ℓ ∧
  V.z.2 ∈ G₀ ∩ G₁ ∩ G₂ ∧ V.z.2 ∈ (checks μ H.size.early).pass μ ∧
  TerminalRoute.Tested μ r a (fresh p) V.z.2 ∧ typical μ V.t₀ (box p) V.z

theorem sides (H : Level μ p r C ρ m L G₀ G₁ G₂) : 2*p.α < p.z₀ :=
  by linarith only [H.center.1,H.small]

def event (H : Level μ p r C ρ m L G₀ G₁ G₂) (V : View) :=
  full H.size.early C p.z₀ (checks μ H.size.early) (checks μ H.size.early) V.z.2 V.z.2

theorem segment (hv : H.passes V j ℓ a) :
    Segment μ p.bottom p.s₁ (PrefixTests.bound m) (H.event V) := by
  obtain ⟨_,_,_,hg,he,_⟩ := hv
  exact joint H.size.early H.rewards hg hg he he H.aux

theorem lower (hv : H.passes V j ℓ a) (ha : 0 < a) (hℓ : ℓ ≤ p.f.A) :
    ENNReal.ofReal a * ENNReal.ofReal (PrefixTests.bound m) * ENNReal.ofReal (ℓ/p.f.A) ≤
      V.a μ p.f.g := by
  have he := H.segment hv
  let ν := (iid μ).restrict (H.event V)
  have hs : ENNReal.ofReal (PrefixTests.bound m) ≤ ν univ := by
    rw [show ν = (iid μ).restrict (H.event V) from rfl,Measure.restrict_apply_univ]
    exact (ENNReal.ofReal_le_ofReal he.lower).trans (ENNReal.ofReal_toReal_le)
  refine le_trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left hs (show 0 ≤ ENNReal.ofReal a from zero_le)) zero_le) ?_
  obtain ⟨hc,hb,hbnd,_,_,ht,hu⟩ := hv
  obtain ⟨sel,z,P₀,ho,hz,hm⟩ := TerminalRoute.of_test H.size H.radius hbnd
  have hδ : ℓ/p.f.A ≤ 2 := by
    have hp := H.size.early.cost
    rw [div_le_iff₀ hp]
    linarith
  refine Refinements.View.ordinary_lower (B:=p.B) (w:=0) (D:=fresh p)
    Measure.restrict_le_self hδ ?_
  filter_upwards [ae_restrict_mem he.reads.1,ae_restrict_of_ae (typical_draw hu)] with u hf huni
  obtain ⟨h₁,_,haux⟩ := full_qualified H.size.early hf
  have hi : Replacement p.f.g p.f.c z (prior p V u) := by
    refine ⟨hz.input.symm,?_⟩
    intro x hx
    rw [hz.outside x hx]
    exact ite_eq_right hx
  have hp := H.size.early
  have hq : Qualified (checks μ hp) (prior p V u).2 := h₁
  have hready := (from_old hp hq ho hi H.room H.sides).ordinary
  let Ls := p.rel μ none (prior p V u) V.t₀ P₀
  have hl : ∀ e i, p.cut p.s₁ (p.side e) i → |Ls e i| ≤ 2*p.B :=
    fun _ _ hi => hready.abs_rel hi
  refine ⟨p.m μ none (prior p V u) V.t₀ P₀,
    freshQ p r V.z V.k (j*ℓ) Ls (fresh p) V.z.2,test (fresh p) V.z.2 r.S,
    hready.abs_m,TerminalRoute.measurable_freshQ ..,ho.fresh_law hz hm hℓ hl ha ht,?_⟩
  filter_upwards [huni] with η hy hη hbin
  have hfill : Refill p V.z (draw p V u η) η := Refill.assemble ..
  have hh := from_old hp (draw_qualified hp hq η) ho (hfill.from_old hz) H.room H.sides
  have hd := ho.decision (V:=V) hz hfill hh.ordinary hη (early_values p μ V P₀ u η).2 hb
  have hstop : p.s₁ ≤ 0 := hp.times.2.2.2.2.2.2.2.le.trans ho.past.le
  exact hit hp hc hh hy hstop haux H.bound H.span H.center H.small hd hbin

end Level

end LPP.PrefixTests
