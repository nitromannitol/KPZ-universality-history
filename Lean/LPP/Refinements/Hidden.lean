module

public import LPP.Refinements.Match
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Agreement of both hidden integrals after a fresh draw, p. 130 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Refinements
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

open Reports Reports.Experiment

namespace Reference

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {R : Reference} {h : View}
    {δ q : ℝ} {p g : Grid} {d c : Cell} {w : Site} {u ω : ArrayEnv}

def fill (h : View) (p g : Grid) (d : Cell) (w : Site) (ω η : ArrayEnv) : Data :=
  resample (g.box (d+g.locate w)) (resample (p.box h.c) h.z ω) (translate (-w) η)

theorem agrees (hw : g.Period w) (hg : g.Valid)
    (η : ArrayEnv) (a : Site) (ha : a ∈ g.box d) :
    (fill h p g d w ω η).2 (a+w) = splice (g.box d) (u,η) a := by
  simp [fill,resample,splice,translate,(hw.box hg d a).mpr ha,ha]

theorem hidden_eq (hμ : ConditionB μ) (hw : g.Period w) (hg : g.Valid)
    (hc : Inside h.t₀ g (d+g.locate w))
    (hm : ∀ᵐ η ∂iid μ, R.Matches h μ δ q g d w (splice (g.box d) (u,η))
      (fill h p g d w ω η)) (e : Experiment) :
    score μ h.t₀ h.k h.bin e g (d+g.locate w)
      (finer h.t₀ p g h.c (d+g.locate w) h.z ω) = R.hidden μ δ g d e (u,q) := by
  let z := resample (p.box h.c) h.z ω
  let T := total μ h.t₀ h.k h.bin e g (d+g.locate w)
  let B := g.box (d+g.locate w)
  have ht : Measurable T := measurable_total hμ h.measurable ..
  unfold score finer
  rw [← refine_eq,mass_expose μ _ (hc.total_eq μ h.k h.bin e)]
  have hmap := (iid_translate μ (-w)).lintegral_comp (ht.comp (measurable_resample B z))
  refine hmap.symm.trans (lintegral_congr_ae ?_)
  filter_upwards [hm] with η hη
  exact hη.total_eq hg hw (agrees hw hg η) e

theorem refined_eq (hμ : ConditionB μ) (hw : g.Period w) (hg : g.Valid)
    (hc : Inside h.t₀ g (d+g.locate w))
    (hd : g.locate (R.meet u) = d)
    (hm : ∀ᵐ η ∂iid μ, R.Matches h μ δ q g d w (splice (g.box d) (u,η))
      (fill h p g d w ω η)) :
    h.refined μ p g (d+g.locate w) ω = R.pair μ δ g (u,q) := by
  unfold pair
  dsimp only
  rw [hd]
  exact Prod.ext (hidden_eq hμ hw hg hc hm ordinary) (hidden_eq hμ hw hg hc hm displaced)

theorem realizes (hμ : ConditionB μ) (hg : g.Valid) (hp : p.Valid)
    (hn : g.Nested p) (hpr : p.Principal) (hc : Inside h.t₀ p h.c)
    (hu : R.meet u ∈ p.cell c) (hq : q ∈ Ioc (R.gap none u - δ) (R.gap none u))
    (hw : w = p.center h.c - p.center c) (hd : d = g.locate (R.meet u))
    (hm : R.Matches h μ δ q g d w u (resample (p.box h.c) h.z ω))
    (hm' : ∀ᵐ η ∂iid μ, R.Matches h μ δ q g d w (splice (g.box d) (u,η))
      (fill h p g d w ω η)) :
    h.realizes μ p g ω (R.pair μ δ g (u,q)) := by
  have hr := hn.toRefines
  have hf : d+g.locate w ∈ g.descendants p h.c := by
    rw [hw,hr.shift_descendants hg hp hpr,hd]
    exact Finset.mem_image.mpr ⟨R.meet u,hp.mem_sites.mpr hu,rfl⟩
  have he : g.Period w := by rw [hw]; exact hr.period (hpr.period hp c h.c)
  refine ⟨_,hf,hm.ordinary_iff.mpr ⟨hd.symm,(R.accepts_iff ..).mpr hq⟩,?_⟩
  exact refined_eq hμ he hg (child_inside hr hg hp hf hc) hd.symm hm'

end Reference

end LPP.Refinements
