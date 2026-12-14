module

public import LPP.TerminalRoute.Refill
public import LPP.CommonPrefix.Terminal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # One suffix experiment for all ordinary and displaced choices, (10.5)–(10.6) -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.TerminalRoute
open Layer LocalKernel BlockDensity RewardTubes CommonPrefix BoundaryData
open Walk (Trace Valid vertex energy)

variable {μ : Measure ℝ} {o : Option Site} {p : CommonPrefix.Plan} {r : Targets.Frame}
    {π : Trace} {ω : ArrayEnv} {j k : ℕ} {σ : ℝ} {s t u v a b d : ℤ}

open ReportMarks (Data)

variable {t₀ i l : ℤ} {P₀ ZY : ℝ} {z z' : Data} {e : Bool} {a' b' : Site}

variable {L : Bool → ℤ → ℝ}

open Priced RewardTrial Refinements
open scoped ENNReal

variable {sel : Option Site} {zₘ : Data} {z₀ ℓ a₀ : ℝ} {η : ArrayEnv}

theorem Old.fresh_law [IsProbabilityMeasure μ] (h : Old p r μ sel zₘ t₀ P₀ k z₀ ℓ)
    (hz : Replacement p.f.g p.f.c z zₘ)
    (hb : response μ sel zₘ t₀ k ∈ Ico z₀ (z₀+ℓ)) (hℓ : ℓ ≤ p.f.A)
    (hl : ∀ e i, p.cut p.s₁ (p.side e) i → |L e i| ≤ 2*p.B)
    (ha : 0 < a₀) (ht : Tested μ r a₀ (fresh p) z.2) :
    ENNReal.ofReal a₀ • volume.restrict (Icc (-2*p.B-2) (2*p.B+2)) ≤
      ((iid μ).restrict (test (fresh p) z.2 r.S)).map
        (freshQ p r z k z₀ L (fresh p) z.2) := by
  have he : freshQ p r zₘ k z₀ L (fresh p) z.2 = freshQ p r z k z₀ L (fresh p) z.2 := by
    funext ξ
    exact h.size.q_congr (fun a ha _ => hz.outside a fun hx => ha.not_ge hx.2.1)
      (fun _ _ => rfl) k z₀ L
  rw [← he]
  exact h.law hb hℓ hl ha ht

theorem Old.decision {V : View} (h : Old p r μ sel zₘ V.t₀ P₀ V.k z₀ ℓ)
    (hz : Replacement p.f.g p.f.c V.z zₘ)
    (hr : Refill p V.z z' η) (hp : p.Ready μ o z' V.t₀ P₀)
    (hw : η ∈ test (fresh p) V.z.2 r.S)
    (hl : Lists p μ o z' V.t₀ P₀ L) (hb : V.bin = Ico z₀ (z₀+ℓ)) :
    p.Decision μ o z' V P₀ (ℓ/p.f.A) (freshQ p r V.z V.k z₀ L (fresh p) V.z.2 η) := by
  rw [← hr.old_q h.size hz]
  exact CommonPrefix.Plan.decision_of_two
    (h.two (hr.from_old hz) hp ((hr.event h.size).mpr hw)) hl hb

end LPP.TerminalRoute
