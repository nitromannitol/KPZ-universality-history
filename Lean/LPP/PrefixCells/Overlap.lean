module

public import LPP.PrefixCells.Basic
import Mathlib.Tactic.Linarith

/-! # Passing reports and actual overlap at independently located cells -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical ENNReal

namespace LPP.PrefixCells
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open PrefixTests PrefixFrequency
open TerminalRoute (top fresh)
open Refinements (View)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : Plan} {r : Targets.Frame}
    {ρ m L σ a C ℓ : ℝ} {G₀ G₁ G₂ : Set ArrayEnv}
    {E : Cell → Set ArrayEnv} {c : Cell} {V W : View} {j k : ℤ} {g : Grid}

open RewardTrial

/-- Tests on a single observed view. -/
structure Passed (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : Plan) (L ℓ : ℝ)
    (E : Cell → Set ArrayEnv) (V : View) (j : ℤ) : Prop where
  bin : V.bin = Ico ((j:ℝ)*ℓ) (j*ℓ+ℓ)
  boundary : ((false,V.c,j),V.z) ∈ BoundaryTest.test μ V.t₀ V.k
    p.f.g p.f.d p.f.b p.f.A L p.B₀ ℓ
  exterior : V.z.2 ∈ E V.c
  center : V.z.2 ∈ central μ (p.move V.c)
  typical : CommonPrefix.typical μ V.t₀ (p.f.g.box V.c) V.z

/-- A geometric hypothesis at a cell, independent of its exterior weights. -/
structure Geometry (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : Plan)
    (C : ℝ) : Prop where
  size : p.Sized
  room : 2*p.C+2*p.f.γ ≤ p.f.b₀*(p.f.g.D-2)
  bound : 1 ≤ C
  span : 10*(C+1) ≤ (p.f.g.Λ:ℝ)
  center : p.z₀ ∈ Ioo (0:ℝ) (1/4)
  aux : 9/10 ≤ (iid μ).real {u | Auxiliary p.f.X size.good.cuts C p.z₀ u}

theorem Passed.level {U : Set ArrayEnv}
    (hv : Passed μ p L ℓ E V j) (hf : Geometry μ (p.move V.c) C)
    (hp : p.f.g.Principal) (ho : Offer μ (p.move V.c) L ρ m a (E V.c))
    (hr : RewardTests μ p (ρ^2) m G₀ G₁ G₂)
    (hs : PlanChoice.Suffix μ (p.move V.c) (L+1) (ρ^2) a r)
    (hu : ∀ ω ∈ U, TerminalRoute.Tested μ r a (fresh (p.move V.c)) ω)
    (he : E V.c = pass μ (p.move V.c) (shift p V.c G₀) (shift p V.c G₁) (shift p V.c G₂) U) :
    ∃ H : Level μ (p.move V.c) r C (ρ^2) m L
      (shift p V.c G₀) (shift p V.c G₁) (shift p V.c G₂), H.passes V j ℓ a := by
  have h := hv.exterior
  rw [he] at h
  have h₀ := (PrefixMove.sized p V.c).mp hf.size
  exact ⟨⟨hs.size,hs.center.ge,hf.room,hf.bound,hf.span,hf.center,ho.small,hf.aux,
    PrefixMove.reward_tests h₀ hp hr V.c,ho.positive⟩,
    rfl,hv.bin,hv.boundary,h.1.1.1,checks_pass hf.size h hv.center,hu _ h.2,hv.typical⟩

theorem Coherent.lower (h : Coherent μ p L ρ m a E)
    (hf : Geometry μ (p.move V.c) C) (hv : Passed μ p L ℓ E V j)
    (ha : 0 < a) (hℓ : ℓ ≤ p.f.A) :
    ENNReal.ofReal a * ENNReal.ofReal (PrefixTests.bound m) * ENNReal.ofReal (ℓ/p.f.A) ≤
      V.a μ p.f.g := by
  obtain ⟨_,_,_,hr,hc⟩ := h.common_tests
  obtain ⟨_,_,hs,hu,he⟩ := hc V.c
  obtain ⟨H,hv⟩ := hv.level hf h.principal (h.offer _) hr hs hu he
  exact H.lower hv ha hℓ

theorem Coherent.common {M : ℝ≥0∞} (h : Coherent μ p L ρ m a E)
    (hμ : ConditionB μ) (hg : g.Valid) (hn : g.Nested p.f.g)
    (hs : ∀ x ∈ p.f.g.cell V.c, g.box (g.locate x) ⊆ (p.move V.c).f.small)
    (hf : Geometry μ (p.move V.c) C) (hf' : Geometry μ (p.move W.c) C)
    (hv : Passed μ p L ℓ E V j) (hw : Passed μ p L ℓ E W k)
    (hℓ : ℓ ∈ Ioc (0:ℝ) p.f.A) (ha : 0 < a) (hM : M ≠ ∞)
    (hV : V.a μ p.f.g ≤ M * ENNReal.ofReal (ℓ/p.f.A))
    (hW : W.a μ p.f.g ≤ M * ENNReal.ofReal (ℓ/p.f.A)) :
    ∃ π : Measure Refinements.Pair, π ≤ V.law μ p.f.g g ∧ π ≤ W.law μ p.f.g g ∧
      ENNReal.ofReal a * ENNReal.ofReal (PrefixTests.bound m) / M ≤ π univ := by
  obtain ⟨G₀,G₁,G₂,hr,hc⟩ := h.common_tests
  obtain ⟨_,_,hs₁,hu₁,he₁⟩ := hc V.c
  obtain ⟨_,_,hs₂,hu₂,he₂⟩ := hc W.c
  obtain ⟨H,h₁⟩ := hv.level hf h.principal (h.offer _) hr hs₁ hu₁ he₁
  obtain ⟨K,h₂⟩ := hw.level hf' h.principal (h.offer _) hr hs₂ hu₂ he₂
  exact Level.overlap (b:=p) (c:=V.c) (d:=W.c) (G₀:=G₀) (G₁:=G₁) (G₂:=G₂)
    (H₁:=H) (H₂:=K) hμ h.principal hg hn hs h₁ h₂ hℓ ha hM hV hW

end LPP.PrefixCells
