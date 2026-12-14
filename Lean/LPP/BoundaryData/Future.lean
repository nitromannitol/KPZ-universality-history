module

public import LPP.BoundaryData.Energy
public import LPP.StrictCut.Input
public import LPP.Walk.Ordinary
import Mathlib.Tactic.Linarith

/-! # The selected path strictly after a source layer -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open BlockDensity
open Walk (Trace Valid vertex energy)
open ReportMarks (Data rows row markedRow)

variable {μ : Measure ℝ} {o : Option Site} {a p q : Site} {z : Data}
    {t₀ s t u : ℤ} {π τ : Trace}

def Past (o : Option Site) (s : ℤ) : Prop := ∀ a, o = some a → layer a ≤ s

theorem Past.step (h : Past o s) (ht : s < t) (a : Site) (ha : o = some a) :
    layer a ≠ t := ((h a ha).trans_lt ht).ne

theorem no_mark (h : Past o s) (ht : s < t) (μ : Measure ℝ)
    (ω : ArrayEnv) (i : ℤ) :
    Walk.value μ o ω (site i t) = ω (site i t) ∧ Walk.parent o t i = i := by
  cases o with
  | none => exact ⟨rfl,rfl⟩
  | some a =>
    have hh := h.step ht a rfl
    have h₁ : site i t ≠ a := fun he =>
      hh ((congrArg layer he).symm.trans (layer_site i t))
    have h₂ : site i t ≠ ReportMarks.right a := fun he =>
      hh ((ReportMarks.layer_right a).symm.trans
        ((congrArg layer he).symm.trans (layer_site i t)))
    simp [Walk.parent,Walk.value,h₁,h₂,Ne.symm hh]

theorem Past.valid (h : Past o s) :
    Valid o s t π ↔ Valid none s t π := by
  unfold Valid Walk.Allowed
  apply forall_congr'
  intro u
  apply forall_congr'
  intro hu
  rw [(no_mark h hu.1 0 (fun _ => 0) _).2]
  rfl

theorem Past.energy (h : Past o s) (μ : Measure ℝ) (z : Data) (d b A : ℝ) (π : Trace)
    (t : ℤ) :
    energy μ o z.2 d b A s t π = energy μ none z.2 d b A s t π := by
  have he : Walk.arrival μ o z.2 s t π = Walk.arrival μ none z.2 s t π :=
    Finset.sum_congr rfl fun u hu => (no_mark h (Finset.mem_Ioc.mp hu).1 μ z.2 _).1
  rw [Walk.energy,Walk.energy,he]

def future (μ : Measure ℝ) (o : Option Site) (z : Data) (t₀ i : ℤ) : Trace := fun t =>
  ancestor (rows t z) (-t).toNat (profile μ o z t₀ t) i

@[simp] theorem future_zero (μ : Measure ℝ) (o : Option Site) (z : Data) (t₀ i : ℤ) :
    future μ o z t₀ i 0 = i := by simp [future]

theorem future_mark (ht : layer a ≤ t) (μ : Measure ℝ) (z : Data) (t₀ i : ℤ) :
    future μ (some a) z t₀ i t = StrictCut.markedPick μ t₀ t a i z := by
  simp only [future,profile,ite_eq_left ht]
  rfl

theorem future_step (ho : Past o s) (hs : t₀ ≤ s) (ht : s < t) (hu : t ≤ 0) (i : ℤ) :
    let π := future μ o z t₀ i
    let h := profile μ o z t₀ (t-1)
    π (t-1) = if h (π t) ≤ h (π t-1) then π t-1 else π t := by
  intro π h
  have he := ancestor_add (rows (t-1) z) 1 (-t).toNat h i
  have h₁ : (fun n => rows (t-1) z (1+n)) = rows t z := by
    funext n j
    rw [rows,rows,show t-1+↑(1+n:ℕ)+1 = t+n+1 by omega]
  have h₂ : Qs (rows (t-1) z) 1 h = profile μ o z t₀ t := by
    rw [profile_ordinary (hs.trans_lt ht) (ho.step ht)]
    change update (rows (t-1) z 0) h = _
    have hw : rows (t-1) z 0 = fun i => z.2 (site i t) := by
      funext j
      rw [rows,show t-1+↑(0:ℕ)+1 = t by omega]
    rw [hw]
  rw [h₁,h₂,show 1+(-t).toNat = (-(t-1)).toNat by omega] at he
  exact he

theorem future_tight (ho : Past o s) (hs : t₀ ≤ s)
    (μ : Measure ℝ) (z : Data) (i : ℤ) : Tight μ o z t₀ s 0 (future μ o z t₀ i) := by
  constructor <;> intro t ht <;>
    have he := future_step (μ := μ) (z := z) ho hs ht.1 ht.2 i
  · simp only [Walk.Allowed,(no_mark ho ht.1 μ z.2 _).2]
    dsimp only at he
    split at he
    · exact .inl he
    exact .inr he
  rw [vertex,optimal μ o z (hs.trans_lt ht.1),(no_mark ho ht.1 μ z.2 _).2,base]
  congr 1
  dsimp only at he
  rw [he]
  split
  · exact max_eq_left ‹_›
  exact max_eq_right (le_of_not_ge ‹_›)

end LPP.BoundaryData
