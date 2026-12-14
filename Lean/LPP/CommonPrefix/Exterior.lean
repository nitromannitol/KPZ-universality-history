module

public import LPP.CommonPrefix.Typical
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Null exterior tests on both measures and shared fresh weights -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.CommonPrefix
open BlockDensity InnerBox BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {f : Frame} {o : Option Site} {ω ξ : ArrayEnv}
    {π : Trace} {s t u v a b c : ℤ} {j k : ℕ} {M N : ℝ}

open Profile Stationary SeparationLaw Reports ReportLaw
open ReportMarks (Data resample)
variable [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State} {v' : ℝ}
    {D D' S S' : Set Site} {t₀ t₀' : ℤ} {z z' : Data}

theorem typical_actual (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v' ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v') (t₀ : ℤ) (g : Grid) (c : Cell) :
    ∀ᵐ σ ∂(ν : Measure State), typical μ t₀ (g.box c) (report t₀ g c σ) := by
  have hp := input_preserving hν hv hlim t₀
  have h := ae_of_ae_map (measurable_expose t₀ (g.box c)).aemeasurable
    (typical_reference hμ hν hv hlim t₀ (g.box c))
  filter_upwards [Measure.ae_ae_of_ae_prod (hp.quasiMeasurePreserving.ae h)] with σ hs
  obtain ⟨η,hη⟩ := hs.exists
  rw [← input_expose t₀ g c (σ,η)]
  exact hη

/-- No bin, real threshold or further subregion is fixed in this assertion. -/
theorem typical_samples (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v' ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v') (t₀ : ℤ) (g : ℕ → Grid) (k : ℕ) :
    (∀ᵐ σ ∂(ν : Measure State), ∀ r c, typical μ t₀ ((g r).box c) (report t₀ (g r) c σ)) ∧
    (∀ᵐ a ∂displaced μ ν k, ∀ r c, typical μ t₀ ((g r).box c) (report t₀ (g r) c a.2)) := by
  have ht := ae_all_iff.mpr fun r => ae_all_iff.mpr fun c =>
    typical_actual hμ hν hv hlim t₀ (g r) c
  exact ⟨ht,transfer_ae μ ν k ht⟩

theorem typical.pair (h : typical μ t₀ D z) (h' : typical μ t₀' D' z') (w : Site) :
    ∀ᵐ η ∂iid μ, UniqueData μ t₀ (resample D z η) ∧
      UniqueData μ t₀' (resample D' z' (translate (-w) η)) :=
  h.and ((iid_translate μ (-w)).quasiMeasurePreserving.ae h')

theorem typical.pair_hidden (h : typical μ t₀ D z) (h' : typical μ t₀' D' z')
    (hs : S ⊆ D) (hs' : S' ⊆ D') (w : Site) :
    ∀ᵐ η ∂iid μ, ∀ᵐ ξ ∂iid μ,
      UniqueData μ t₀ (resample S (resample D z η) ξ) ∧
      UniqueData μ t₀' (resample S' (resample D' z' (translate (-w) η)) (translate (-w) ξ)) := by
  filter_upwards [h.hidden hs,(iid_translate μ (-w)).quasiMeasurePreserving.ae (h'.hidden hs')]
    with η hη hη'
  exact hη.pair hη' w

theorem Plan.Aligned.same_filling {p q : Plan} {w : Site} (h : p.Aligned q w)
    (hs : p.bottom ≤ s) (ht : t ≤ p.f.g.top p.f.c)
    (hs' : q.bottom ≤ s+layer w) (ht' : t+layer w ≤ q.f.g.top q.f.c)
    (z z' : Data) (η : ArrayEnv) :
    p.Same w (resample (p.f.g.box p.f.c) z η).2
      (resample (q.f.g.box q.f.c) z' (translate (-w) η)).2 s t := by
  intro a h₁ h₂ ha
  have hm : a ∈ p.f.g.box p.f.c := ⟨hs.trans_lt h₁,h₂.trans ht,ha⟩
  have hn : a+w ∈ q.f.g.box q.f.c :=
    ⟨by rw [Grid.layer_shift]; exact hs'.trans_lt (by omega),
      by rw [Grid.layer_shift]; omega,by
        change |q.f.X (a+w)| ≤ _
        rw [h.X,h.radius]
        exact ha⟩
  simp [resample,splice,translate,hm,hn]

end LPP.CommonPrefix
