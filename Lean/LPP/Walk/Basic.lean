module

public import LPP.ReportMarks.Basic
public import LPP.Layer.Station
public import LPP.ReportGrid.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Trajectories with at most one marked transition, §§4.5 and 10.1 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory
open scoped Classical

abbrev Trace := ℤ → ℤ

def vertex (π : Trace) (t : ℤ) : Site := site (π t) t

@[simp] theorem layer_vertex (π : Trace) (t : ℤ) : layer (vertex π t) = t := layer_site ..

@[simp] theorem fst_vertex (π : Trace) (t : ℤ) : (vertex π t).1 = π t := rfl

/-- If the arrival is on the left of the modified cut (including
the first marked child), the two predecessors are shifted by one. -/
def parent : Option Site → ℤ → ℤ → ℤ
  | none, _, j => j
  | some a, t, j => if t = layer a ∧ j ≤ a.1 then j+1 else j

def Allowed (o : Option Site) (t i j : ℤ) : Prop :=
  i = parent o t j - 1 ∨ i = parent o t j

def Valid (o : Option Site) (s t : ℤ) (π : Trace) : Prop :=
  ∀ u ∈ Ioc s t, Allowed o u (π (u-1)) (π u)

def value (μ : Measure ℝ) : Option Site → ArrayEnv → Site → ℝ
  | none, ω, z => ω z
  | some a, ω, z => if z = a ∨ z = ReportMarks.right a then cdf μ (ω z) else ω z

def arrival (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) (s t : ℤ) (π : Trace) :=
  ∑ u ∈ Finset.Ioc s t, value μ o ω (vertex π u)

def energy (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) (d b A : ℝ)
    (s t : ℤ) (π : Trace) :=
  (arrival μ o ω s t π - d*((π t:ℝ)-π s) - b*((t:ℝ)-s))/A

/-- Test (10.1) for a specified option. The upper bound is given for
every pair of visited sites, which includes the pair realizing the diameter. -/
structure Regular (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv)
    (X : Site → ℝ) (d b A b₀ γ C B m : ℝ) (l r : ℤ) : Prop where
  upper : ∀ s t : ℤ, l ≤ s → s ≤ t → t ≤ r → ∀ π : Trace, Valid o s t π →
    ∀ u ∈ Icc s t, ∀ w ∈ Icc s t,
      energy μ o ω d b A s t π ≤ C - b₀*|X (vertex π u)-X (vertex π w)| + γ*|X (vertex π s)|
  lower : ∀ p q : Site, l ≤ layer p → layer q ≤ r → m ≤ (layer q:ℝ)-layer p →
    |X p| ≤ B → |X q| ≤ B →
    ∃ π : Trace, Valid o (layer p) (layer q) π ∧ π (layer p) = p.1 ∧ π (layer q) = q.1 ∧
      -C ≤ energy μ o ω d b A (layer p) (layer q) π

variable {o : Option Site} {s t u i j : ℤ} {π : Trace}

theorem Allowed.step (h : Allowed o t i j) : |j-i| ≤ 1 := by
  rw [abs_le]
  cases o <;> simp only [Allowed,parent] at h
  · omega
  split at h <;> omega

theorem allowed_stay (o : Option Site) (t i : ℤ) : Allowed o t i i := by
  cases o <;> simp only [Allowed,parent]
  · exact Or.inr trivial
  split <;> omega

theorem Valid.sub (h : Valid o s t π) {l r : ℤ} (hl : s ≤ l) (hr : r ≤ t) :
    Valid o l r π :=
  fun a ha => h a ⟨hl.trans_lt ha.1,ha.2.trans hr⟩

theorem Valid.join (h : Valid o s u π) (h' : Valid o u t π) : Valid o s t π := by
  intro w hw
  rcases le_or_gt w u with hh|hh
  · exact h w ⟨hw.1,hh⟩
  exact h' w ⟨hh,hw.2⟩

end LPP.Walk
