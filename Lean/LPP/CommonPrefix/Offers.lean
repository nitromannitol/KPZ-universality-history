module

public import LPP.CommonPrefix.Fixed
public import LPP.CommonPrefix.SpliceSample
public import LPP.CommonPrefix.Clean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The common density comparison for an arbitrary passing exterior -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.CommonPrefix
open BlockDensity InnerBox BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {f : Frame} {o : Option Site} {ω ξ : ArrayEnv}
    {π : Trace} {s t u v a b c : ℤ} {j k : ℕ} {M N : ℝ}

open Layer LocalKernel RewardTubes
namespace Plan
variable {p : Plan}

open ReportMarks (Data)
variable {z : Data} {t₀ : ℤ} {x y : Site} {P₀ : ℝ} {i : Bool}

open Refinements (View Reference)
open ReportMarks (resample measurable_resample)
open TerminalRoute (fresh freshQ Refill)
variable {zₘ z' : Data} {V : View} {g : Grid} {d : Cell}
    {P₀' z₀ ℓ : ℝ} {r : Targets.Frame} {η : ArrayEnv}

open scoped ENNReal
open RewardTrial (test)
variable [IsProbabilityMeasure μ] {a₀ : ℝ}

theorem Stable.offers (h : p.Stable μ z t₀ P₀ ω) (hp : p.f.g.Principal)
    (hg : g.Valid) (hn : g.Nested p.f.g)
    (hx : (p.canonical μ t₀ z).meet ω ∈ p.f.g.cell p.f.c)
    (hs : g.box (g.locate ((p.canonical μ t₀ z).meet ω)) ⊆ p.f.small)
    (h' : p.Prepared μ V P₀' ω) (hu : p.Clean μ V g ω)
    (hₘ : TerminalRoute.Old (p.move V.c) r μ o zₘ V.t₀ P₀' V.k z₀ ℓ)
    (hz : Replacement p.f.g V.c V.z zₘ) (hb : V.bin = Ico z₀ (z₀+ℓ))
    (hy : response μ o zₘ V.t₀ V.k ∈ Ico z₀ (z₀+ℓ)) (hℓ : ℓ ≤ p.f.A)
    (ha : 0 < a₀)
    (ht : TerminalRoute.Tested μ r a₀ (fresh (p.move V.c)) V.z.2) :
    (p.canonical μ t₀ z).Offers V μ p.f.g g (ℓ/p.f.A) p.B (p.offset V.c)
      (fresh (p.move V.c)) (ENNReal.ofReal a₀) ω := by
  let R := p.canonical μ t₀ z
  let d := g.locate (R.meet ω)
  have hh := h.full.ordinary.tested.size
  have hd : g.ancestor p.f.g d = p.f.c := by
    rw [show d = g.locate (R.meet ω) from rfl,hn.toRefines.locate hg hh.good.grid]
    exact hx
  have hm := hₘ.fresh_law hz hy hℓ (h.full.prices_le V) ha ht
  refine ⟨freshQ (p.move V.c) r V.z V.k z₀ (p.prices μ z t₀ P₀ V ω)
    (fresh (p.move V.c)) V.z.2,test (fresh (p.move V.c)) V.z.2 r.S,
    TerminalRoute.measurable_freshQ ..,TerminalRoute.measurable_test ..,hm,?_⟩
  filter_upwards [hu] with η hη
  intro he _
  have hc := h.compared hp h' hₘ hz hb (fun _ _ => rfl) hη.1 he
  apply hc.compatible (d := d) (measurable_resample (p.f.g.box p.f.c) z)
    hg hn.toRefines hp hx rfl
  filter_upwards [hη.2 d (hh.shifted_subset hp hg hn hd V.c)] with ξ hξ
  rw [hh.splice_sample hp hg hn hd hs V ω η ξ] at hξ
  have hsp : EqOn ω (splice (g.box d) (ω,ξ)) p.f.smallᶜ := by
    intro a ha
    have hr : a ∉ g.box d := fun he' => ha (hs he')
    simp [splice,hr]
  have hc' := h.compared hp h' hₘ hz hb hsp hξ he
  rw [← hh.splice_sample hp hg hn hd hs V ω η ξ] at hc'
  exact hc'

end Plan
end LPP.CommonPrefix
