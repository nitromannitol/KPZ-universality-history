module

public import LPP.CommonPrefix.Compatibility
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Agreement of full and hidden samples under the prefix construction -/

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
open ReportMarks (resample)
variable {z' : Data} {D : Set Site} {V : View} {g : Grid} {d : Cell} {w : Site}

theorem Sized.assembled (h : p.Sized) (hp : p.f.g.Principal)
    (hD : ∀ x ∈ D, (p.move V.c).s₁ < layer x) (z : Data) (ω η : ArrayEnv) :
    p.Same (p.offset V.c) (resample (p.f.g.box p.f.c) z ω).2
      (resample (p.f.g.box V.c) V.z (Reference.assemble (p.offset V.c) D (ω,η))).2
      p.t₂ p.s₁ := by
  have hv := h.good.grid
  have hw : p.f.g.Period (p.offset V.c) := hp.period hv _ _
  have ht := h.times
  intro x h₁ h₂ ha
  have hx : x ∈ p.f.g.box p.f.c :=
    ⟨by change p.bottom < _; omega,by omega,ha⟩
  have hy : x+p.offset V.c ∈ p.f.g.box V.c := by
    have := (hw.box hv _ _).mpr hx
    rw [Plan.offset,hp.shift hv] at this
    exact this
  have hd : x+p.offset V.c ∉ D := by
    intro hb
    have h₃ := hD _ hb
    rw [(p.aligned V.c).s₁,Grid.layer_shift] at h₃
    omega
  simp [Reference.assemble,resample,splice,translate,hx,hy,hd]

theorem Same.hidden (h : p.Same w ω z'.2 s t)
    (hg : g.Valid) (hw : g.Period w) (d : Cell) (η : ArrayEnv) :
    p.Same w (splice (g.box d) (ω,η))
      (resample (g.box (d+g.locate w)) z' (translate (-w) η)).2 s t := by
  intro a h₁ h₂ ha
  simp only [resample,splice,(hw.box hg _ _),translate]
  split
  · simp
  exact h a h₁ h₂ ha

theorem Sized.hidden (h : p.Sized) (hp : p.f.g.Principal) (hg : g.Valid)
    (hr : g.Refines p.f.g)
    (hD : ∀ x ∈ D, (p.move V.c).s₁ < layer x) (z : Data) (d : Cell) (ω η ξ : ArrayEnv) :
    p.Same (p.offset V.c) (resample (p.f.g.box p.f.c) z (splice (g.box d) (ω,ξ))).2
      (Reference.fill V p.f.g g d (p.offset V.c)
        (Reference.assemble (p.offset V.c) D (ω,η)) ξ).2 p.t₂ p.s₁ := by
  have hv := h.good.grid
  have hw : p.f.g.Period (p.offset V.c) := hp.period hv _ _
  have ht := h.times
  intro x h₁ h₂ ha
  have hx : x ∈ p.f.g.box p.f.c :=
    ⟨by change p.bottom < _; omega,by omega,ha⟩
  have he := (h.assembled hp hD z ω η).hidden hg (hr.period hw) d ξ x h₁ h₂ ha
  simpa only [resample,splice,ite_eq_left hx,Reference.fill] using he

end Plan
end LPP.CommonPrefix
