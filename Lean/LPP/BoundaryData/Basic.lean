module

public import LPP.Walk.Basic
public import LPP.ReportMarks.Option
public import LPP.ReportMarks.Measurable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Heights and scores of all options on a finite strip, pp. 119–120 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open Walk (Trace Valid vertex energy)
open ReportMarks (Data rows row markedRow)

/-- Either the ordinary evolution, or the evolution with a single modified layer. -/
def profile (μ : Measure ℝ) (o : Option Site) (z : Data) (t₀ t : ℤ) : Row :=
  match o with
  | none => row t₀ t z
  | some a => if layer a ≤ t then
      Qs (rows (layer a) z) (t-layer a).toNat (markedRow μ t₀ a z)
    else row t₀ t z

def Begins (o : Option Site) (t₀ : ℤ) : Prop := ∀ a, o = some a → t₀ < layer a

def Candidate (g : Grid) (c : Cell) (o : Option Site) : Prop :=
  ∀ a, o = some a → a ∈ g.cell c

def Z (μ : Measure ℝ) (o : Option Site) (z : Data) (t₀ : ℤ) (d b : ℝ) (a : Site) : ℝ :=
  profile μ o z t₀ (layer a) a.1 - d*a.1 - b*layer a

def P (μ : Measure ℝ) (o : Option Site) (z : Data) (t₀ : ℤ)
    (d b A P₀ : ℝ) (a : Site) : ℝ :=
  (Z μ o z t₀ d b a-P₀)/A

/-- The normalized value of a continuation ending at the terminal Y. -/
def R (μ : Measure ℝ) (o : Option Site) (z : Data)
    (d b A P₀ ZY : ℝ) (s t : ℤ) (π : Trace) : ℝ :=
  energy μ o z.2 d b A s t π + (P₀-ZY)/A

def value (μ : Measure ℝ) (o : Option Site) (z : Data) (t₀ : ℤ)
    (d b A ZY : ℝ) (t : ℤ) (π : Trace) : ℝ :=
  (z.1 (π t₀)-d*(π t₀:ℝ)-b*t₀-ZY)/A + energy μ o z.2 d b A t₀ t π

structure Connects (o : Option Site) (p q : Site) (π : Trace) : Prop where
  time : layer p ≤ layer q
  valid : Valid o (layer p) (layer q) π
  first : π (layer p) = p.1
  last : π (layer q) = q.1

def Tight (μ : Measure ℝ) (o : Option Site) (z : Data) (t₀ s t : ℤ) (π : Trace) : Prop :=
  Valid o s t π ∧ ∀ u ∈ Ioc s t, profile μ o z t₀ u (π u) =
    Walk.value μ o z.2 (vertex π u) + profile μ o z t₀ (u-1) (π (u-1))

theorem Connects.vertex_first {o : Option Site} {p q : Site} {π : Trace}
    (h : Connects o p q π) : vertex π (layer p) = p := by rw [vertex,h.first,site_layer]

theorem Connects.vertex_last {o : Option Site} {p q : Site} {π : Trace}
    (h : Connects o p q π) : vertex π (layer q) = q := by rw [vertex,h.last,site_layer]

variable {μ : Measure ℝ} {o : Option Site} {a : Site} {z : Data}
    {t₀ t : ℤ} {i : ℤ}

@[fun_prop] theorem measurable_profile (μ : Measure ℝ) (o : Option Site)
    (t₀ t : ℤ) : Measurable (fun z => profile μ o z t₀ t) := by
  cases o with
  | none => exact ReportMarks.measurable_row ..
  | some a =>
    simp only [profile]
    split_ifs
    · exact measurable_Qs_comp (ReportMarks.measurable_rows _)
        (ReportMarks.measurable_markedRow ..) _
    exact ReportMarks.measurable_row ..

theorem profile_before (ho : Begins o t) :
    profile μ o z t₀ t = row t₀ t z := by
  cases o with
  | none => rfl
  | some a => rw [profile,ite_eq_right (not_le.mpr (ho a rfl))]

theorem profile_first (ho : Begins o t₀) :
    profile μ o z t₀ t₀ = z.1 := by rw [profile_before ho]; simp [row]

theorem profile_marked :
    profile μ (some a) z t₀ (layer a) = markedRow μ t₀ a z := by simp [profile]

theorem rows_succ (h : Row) (z : Data) (ht : t₀ < t) :
    Qs (rows t₀ z) (t-t₀).toNat h =
      update (fun i => z.2 (site i t)) (Qs (rows t₀ z) (t-1-t₀).toNat h) := by
  rw [show (t-t₀).toNat = (t-1-t₀).toNat+1 by omega,Qs_succ]
  have he : rows t₀ z (t-1-t₀).toNat = fun i => z.2 (site i t) := by
    funext i
    rw [rows,show t₀+↑(t-1-t₀).toNat+1 = t by omega]
  rw [he]

theorem profile_ordinary (ht : t₀ < t) (ho : ∀ a, o = some a → layer a ≠ t) :
    profile μ o z t₀ t = update (fun i => z.2 (site i t)) (profile μ o z t₀ (t-1)) := by
  cases o with
  | none => exact rows_succ _ z ht
  | some a =>
    simp only [profile]
    have := ho a rfl
    by_cases h : layer a < t
    · rw [ite_eq_left h.le,ite_eq_left (by omega)]
      exact rows_succ _ z h
    rw [ite_eq_right (by omega),ite_eq_right (by omega)]
    exact rows_succ _ z ht

end LPP.BoundaryData
