module

public import LPP.CommonPrefix.Reference
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Following terminal paths through the marked cell -/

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

def RefPaths (p : Plan) (μ : Measure ℝ) (o : Option Site)
    (z : Data) (t₀ : ℤ) (π : Bool → Trace) :=
  ∀ i : Bool, Tight μ o z t₀ t₀ p.s₁ (π i) ∧ π i p.s₁ = p.ref i

def Uses (p : Plan) (μ : Measure ℝ) (o : Option Site) (z : Data)
    (t₀ : ℤ) (k : ℕ) (τ : Bool → Trace) :=
  ∀ i : Bool, Tight μ o z t₀ t₀ 0 (τ i) ∧ τ i 0 = (if i then (k:ℤ) else 0) ∧
    p.cut p.s₁ (p.side i) (τ i p.s₁)

def LastFlat (p : Plan) (μ : Measure ℝ) (ω : ArrayEnv) :=
  ∀ i : Bool, ∃ A B, p.Matrix μ ω p.t₃ p.s₁ (p.side i) A B

variable {α δ : Bool → Trace}
theorem Ready.reference (h : p.Ready μ o z t₀ P₀) :
    ∃ α, p.RefPaths μ o z t₀ α := by
  have h₁ := h.tested.size.times
  have h₂ := h.input.before
  have hu := fun i => exists_tight (o := o) (μ := μ) (z := z)
    (le_refl t₀) (by omega : t₀ ≤ p.s₁) (p.ref i)
  choose α hα hα' using hu
  exact ⟨α,fun i => ⟨hα i,hα' i⟩⟩

theorem RefPaths.mem (ha : p.RefPaths μ o z t₀ α) (hg : p.Sized) (i : Bool) :
    p.cut p.s₁ (p.side i) (α i p.s₁) := by rw [(ha i).2]; exact hg.ref_mem i

theorem Uses.follows (hd : p.Uses μ o z t₀ k δ) (h : p.Ready μ o z t₀ P₀)
    (ha : p.RefPaths μ o z t₀ α) (hm : p.LastFlat μ z.2)
    (ht : p.s₁ ≤ 0) (hu : Unique μ o z t₀) (i : Bool) :
    EqOn (δ i) (α i) (Icc t₀ p.t₃) := by
  obtain ⟨A,B,hB⟩ := hm i
  exact h.ref_path hB hu ht ((hd i).1.sub le_rfl ht) (hd i).2.2 (ha i).1 (ha i).2

theorem Uses.apart (hd : p.Uses μ o z t₀ k δ) (h : p.Ready μ o z t₀ P₀)
    (ht : p.s₁ ≤ 0) (hu : Unique μ o z t₀) (hsep : 2*p.α < p.z₀)
    (t : ℤ) (h₁ : p.t₃ ≤ t) (h₂ : t ≤ 0) : δ false t ≠ δ true t := by
  have hm := h.tested.size.times
  have hh := h.input.before
  have hf := (hd false).1
  have hg := (hd true).1
  intro he
  exact h.distinct hsep (hf.sub le_rfl ht) (hd false).2.2 (hg.sub le_rfl ht)
    (hd true).2.2 (hu.eqOn (hf.sub le_rfl h₂) (hg.sub le_rfl h₂) h₂ le_rfl he ⟨by omega,h₁⟩)

theorem Sized.cell_time (h : p.Sized) (hx : x ∈ p.f.g.cell p.f.c) :
    layer x ∈ Icc p.s₀ p.t₃ := by
  have hv := (h.good.marks hx).1.1
  have hh := h.times
  have := h.good.margin
  rw [mem_Icc,Frame.lo,Frame.hi] at hv
  rw [mem_Icc]
  omega

end Plan
end LPP.CommonPrefix
