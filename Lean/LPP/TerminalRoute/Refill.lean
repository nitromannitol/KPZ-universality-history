module

public import LPP.TerminalRoute.Fresh
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Refilling prefix and hidden boxes leaves the suffix threshold unchanged -/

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

open Priced RewardTrial
open ReportMarks (resample)
open Refinements

variable {z₀ : ℝ} {η : ArrayEnv}

theorem tops_congr (he : ∀ a : Site, top p < layer a → layer a ≤ 0 → z.2 a = z'.2 a)
    (k : ℕ) : tops p z k = tops p z' k := by
  have hh (j : ℕ) (hj : j < (-(top p)).toNat) :
      ReportMarks.rows (top p) z j = ReportMarks.rows (top p) z' j := by
    funext i
    apply he <;> rw [layer_site] <;> omega
  funext i
  rw [tops,tops,price,price,StrictCut.route_congr hh]

theorem Sized.q_congr (h : Sized p r)
    (he : ∀ a : Site, top p < layer a → layer a ≤ 0 → z.2 a = z'.2 a)
    (hu : ∀ a ∈ layers p.s₁ (top p), ω a = η a)
    (k : ℕ) (z₀ : ℝ) (L : Bool → ℤ → ℝ) :
    q p r z k z₀ L ω = q p r z' k z₀ L η := by
  rw [q,q,tops_congr he,h.difference_congr hu]

/-- Only the array on the fresh part of the suffix is specified.
All earlier rows may be filled in a different way for each option. -/
structure Refill (p : CommonPrefix.Plan) (z z' : Data) (η : ArrayEnv) : Prop where
  replace : Replacement p.f.g p.f.c z z'
  fresh_eq : ∀ a ∈ fresh p, z'.2 a = η a

variable {zₘ : Data}

namespace Refill

theorem assemble (p : CommonPrefix.Plan) (z : Data) (w : Site) (u η : ArrayEnv) :
    Refill p z (resample (p.f.g.box p.f.c) z (Reference.assemble w (fresh p) (u,η))) η := by
  refine ⟨⟨rfl,fun a ha => ?_⟩,fun a ha => ?_⟩
  · simp [resample,splice,ha]
  simp [resample,Reference.assemble,splice,ha,ha.1]

variable (hr : Refill p z z' η)
include hr

theorem hidden {E : Set Site} (he : E ⊆ p.f.g.box p.f.c)
    (ht : ∀ a ∈ E, layer a ≤ p.s₁) (ξ : ArrayEnv) :
    Refill p z (resample E z' ξ) η := by
  refine ⟨⟨hr.replace.input,?_⟩,?_⟩
  · intro a ha
    simp [resample,splice,mt (@he a) ha,hr.replace.outside _ ha]
  intro a ha
  have hm : a ∉ E := fun hx => ha.2.1.not_ge (ht _ hx)
  simp [resample,splice,hm,hr.fresh_eq _ ha]

theorem from_old (hz : Replacement p.f.g p.f.c z zₘ) :
    Replacement p.f.g p.f.c zₘ z' :=
  ⟨hr.replace.input.trans hz.input.symm,
    fun a ha => (hr.replace.outside a ha).trans (hz.outside a ha).symm⟩

theorem suffix :
    ∀ a ∈ layers p.s₁ (top p), z'.2 a = splice (fresh p) (z.2,η) a := by
  intro a ha
  by_cases he : a ∈ p.f.g.box p.f.c
  · have hm : a ∈ fresh p := ⟨he,ha⟩
    simp [splice,hm,hr.fresh_eq _ hm]
  have hm : a ∉ fresh p := fun hx => he hx.1
  simp [splice,hm,hr.replace.outside _ he]

theorem event (h : Sized p r) : z'.2 ∈ r.S ↔ η ∈ test (fresh p) z.2 r.S :=
  h.reads_S.2 _ _ hr.suffix

theorem old_q (h : Sized p r) (hz : Replacement p.f.g p.f.c z zₘ)
    (k : ℕ) (z₀ : ℝ) (L : Bool → ℤ → ℝ) :
    q p r zₘ k z₀ L z'.2 = freshQ p r z k z₀ L (fresh p) z.2 η :=
  h.q_congr (fun a ha _ => hz.outside a fun hx => ha.not_ge hx.2.1) hr.suffix k z₀ L

end Refill
end LPP.TerminalRoute
