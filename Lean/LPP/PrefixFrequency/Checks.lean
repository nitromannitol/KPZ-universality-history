module

public import LPP.PrefixFrequency.Offer
public import LPP.PrefixTests.Lower
import Mathlib.Tactic.Linarith

/-! # Passing the separated and central tests on the same report -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.PrefixFrequency
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open RewardTrial PrefixTests TestLayers
open TerminalRoute (top fresh)
open LastRectangle (firstAdd last)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : Plan} {r : Targets.Frame}
    {ρ m L σ Δ a : ℝ} {U G₀ G₁ G₂ E : Set ArrayEnv}
    {i : ℕ} {s t t₀ : ℤ} {z : Site} {ω : ArrayEnv}

theorem tolerate_le {D : Set Site} {u v : ℝ} (hu : u ≤ v)
    (h : ω ∈ tolerable μ D u E) : ω ∈ tolerable μ D v E := le_trans h hu

theorem tolerate_inter {D : Set Site} {F : Set ArrayEnv}
    (he : ω ∈ tolerable μ D (1/200) E) (hf : ω ∈ tolerable μ D (1/200) F) :
    ω ∈ tolerable μ D (1/100) (E ∩ F) := by
  change (iid μ).real (test D ω (E ∩ F)ᶜ) ≤ _
  rw [compl_inter]
  exact (measureReal_union_le ..).trans ((add_le_add
    (show (iid μ).real (test D ω Eᶜ) ≤ 1/200 from he)
    (show (iid μ).real (test D ω Fᶜ) ≤ 1/200 from hf)).trans (by norm_num))

/-- The three overlapping regularity tests supplied by the central argument. -/
def central (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : Plan) : Set ArrayEnv :=
  tolerable μ (box p) (1/200) (straight μ p p.bottom p.t₁) ∩
  tolerable μ (box p) (1/200) (straight μ p p.t₂ p.s₀) ∩
  tolerable μ (box p) (1/200) (middle μ p)

theorem checks_pass (hp : p.Sized) (hs : ω ∈ pass μ p G₀ G₁ G₂ U)
    (hc : ω ∈ central μ p) : ω ∈ (checks μ hp).pass μ :=
  ⟨⟨⟨tolerate_le (by norm_num) hc.1.1,tolerate_inter hc.1.2 hs.1.1.2⟩,
    tolerate_le (by norm_num) hc.2⟩,tolerate_le (by norm_num) hs.1.2⟩

theorem Offer.expose (h : Offer μ p L ρ m a E)
    (hl : t₀ ≤ p.bottom) (hu : top p ≤ 0) (y : ReportMarks.Data) :
    (Reports.expose t₀ (box p) y).2 ∈ E ↔ y.2 ∈ E :=
  expose_iff h.size h.reads hl hu y

/-- One and the same level data work for every exposed view passing the
regularity, separated, old, and almost-sure tests. -/
theorem Offer.passes (h : Offer μ p L ρ m a E) {C : ℝ}
    (hroom : 2*p.C+2*p.f.γ ≤ p.f.b₀*(p.f.g.D-2)) (hC : 1 ≤ C)
    (hspan : 10*(C+1) ≤ (p.f.g.Λ:ℝ)) (hz : p.z₀ ∈ Ioo (0:ℝ) (1/4))
    (haux : 9/10 ≤ (iid μ).real {u | Auxiliary p.f.X h.size.good.cuts C p.z₀ u}) :
    ∃ (r : Targets.Frame) (G₀ G₁ G₂ : Set ArrayEnv) (H : Level μ p r C (ρ^2) m L G₀ G₁ G₂),
      ∀ {V : Refinements.View} {j : ℤ} {ℓ : ℝ}, V.c = p.f.c →
        V.bin = Ico ((j:ℝ)*ℓ) (j*ℓ+ℓ) →
        ((false,p.f.c,j),V.z) ∈ BoundaryTest.test μ V.t₀ V.k p.f.g p.f.d p.f.b p.f.A L p.B₀ ℓ →
        V.z.2 ∈ E → V.z.2 ∈ central μ p → typical μ V.t₀ (box p) V.z →
        H.passes V j ℓ a := by
  obtain ⟨r,G₀,G₁,G₂,U,hs,hg,hu,rfl⟩ := h.witness
  refine ⟨r,G₀,G₁,G₂,⟨hs.size,hs.center.ge,hroom,hC,hspan,hz,h.small,haux,hg,h.positive⟩,?_⟩
  intro V j ℓ hc hb hv he ht hy
  exact ⟨hc,hb,hv,he.1.1.1,checks_pass h.size he ht,hu _ he.2,hy⟩

end LPP.PrefixFrequency
