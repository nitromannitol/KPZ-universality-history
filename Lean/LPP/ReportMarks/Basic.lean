module

public import LPP.SeparationLaw.Basic
public import LPP.BlockDensity.Condition

/-! # Ordinary and marked terminal observations on a finite input strip -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.ReportMarks
open Profile BlockDensity

/-- Row at the input layer, paired with weights in arrival coordinates. -/
abbrev Data := Row × ArrayEnv

/-- The update rows strictly after layer t. -/
def rows (t : ℤ) (z : Data) (n : ℕ) : Row := fun i => z.2 (site i (t+n+1))

def row (t₀ t : ℤ) (z : Data) : Row := Qs (rows t₀ z) (t-t₀).toNat z.1

def station (t₀ t i : ℤ) (z : Data) : ℤ :=
  ancestor (rows t z) (-t).toNat (row t₀ t z) i

def meeting (t₀ : ℤ) (k : ℕ) (o : Site) (z : Data) : Prop :=
  t₀ ≤ layer o ∧ layer o ≤ 0 ∧ station t₀ (layer o) 0 z = o.1 ∧
    station t₀ (layer o) k z = o.1 ∧
    ∀ t ∈ Ioc (layer o) 0, station t₀ t 0 z ≠ station t₀ t k z

def ordinaryDiff (t₀ : ℤ) (k : ℕ) (z : Data) : ℝ :=
  row t₀ 0 z 0 - row t₀ 0 z k

/-- Right child on the same layer as the specified source. -/
def right (o : Site) : Site := site (o.1+1) (layer o)

@[simp] theorem layer_right (o : Site) : layer (right o) = layer o := layer_site ..

@[simp] theorem right_ne (o : Site) : right o ≠ o :=
  fun h => (by omega : o.1+1 ≠ o.1) (congrArg Prod.fst h)

def marks (μ : Measure ℝ) (o : Site) (z : Data) : ℝ × ℝ :=
  (cdf μ (z.2 o), cdf μ (z.2 (right o)))

def markedRow (μ : Measure ℝ) (t₀ : ℤ) (o : Site) (z : Data) : Row :=
  marked (row t₀ (layer o-1) z) (fun i => z.2 (site i (layer o))) o.1 0
    (marks μ o z).1 (marks μ o z).2


variable (μ : Measure ℝ) (t₀ : ℤ) (k : ℕ) (o : Site)

def markedStation (i : ℤ) (z : Data) : ℤ :=
  ancestor (rows (layer o) z) (-layer o).toNat (markedRow μ t₀ o z) i

def success (z : Data) : Prop :=
  markedStation μ t₀ o 0 z = o.1 ∧ markedStation μ t₀ o k z = o.1+1

def output (z : Data) : Row :=
  Qs (rows (layer o) z) (-layer o).toNat (markedRow μ t₀ o z)

def markedDiff (z : Data) : ℝ := output μ t₀ o z 0 - output μ t₀ o z k

variable [IsProbabilityMeasure μ]

def weight (z : Data) : ℝ≥0∞ :=
  ENNReal.ofReal (KF μ (marks μ o z).1 (marks μ o z).2)

def sourcePayoff (E : Set ℝ) : Data → ℝ≥0∞ :=
  {z | success μ t₀ k o z ∧ markedDiff μ t₀ k o z ∈ E}.indicator (weight μ o)

theorem weight_le_one (z : Data) : weight μ o z ≤ 1 :=
  ENNReal.ofReal_le_one.mpr (KF_le_one ..)

theorem sourcePayoff_le_one (E : Set ℝ) (z : Data) : sourcePayoff μ t₀ k o E z ≤ 1 := by
  rw [sourcePayoff]
  by_cases h : z ∈ {z | success μ t₀ k o z ∧ markedDiff μ t₀ k o z ∈ E}
  · rw [indicator_of_mem h]
    exact weight_le_one μ o z
  · rw [indicator_of_notMem h]
    exact bot_le

end LPP.ReportMarks

