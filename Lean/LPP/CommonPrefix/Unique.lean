module

public import LPP.CommonPrefix.Maximize
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Uniqueness of all marked and unmarked optimizing traces -/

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

open SeparationLaw (Untied)
variable {τ : Trace}

def Unique (μ : Measure ℝ) (o : Option Site) (z : Data) (t₀ : ℤ) :=
  ∀ t ∈ Ico t₀ (0:ℤ), Untied (profile μ o z t₀ t)

theorem Unique.step (h : Unique μ o z t₀)
    (hπ : Tight μ o z t₀ s t π) (hτ : Tight μ o z t₀ s t τ) (ht : t ≤ 0)
    (hs : t₀ ≤ s) (hu : u ∈ Ioc s t) (he : π u = τ u) :
    π (u-1) = τ (u-1) := by
  have ha := hπ.2 u hu
  have hb := hτ.2 u hu
  rw [vertex,he] at ha
  rw [vertex] at hb
  have hh := add_left_cancel (ha.symm.trans hb)
  have hm := hπ.1 u hu
  rw [Walk.Allowed,he] at hm
  have hx := h (u-1) (by obtain ⟨_,_⟩ := hu; constructor <;> omega)
  have hd := hx (Walk.parent o u (τ u)-1)
  rw [sub_add_cancel] at hd
  have hv := hτ.1 u hu
  rcases hm with h₁|h₁ <;> rcases hv with h₂|h₂ <;> rw [h₁,h₂] at hh ⊢
  · exact (hd hh).elim
  · exact (hd hh.symm).elim

theorem Unique.eqOn (h : Unique μ o z t₀)
    (hπ : Tight μ o z t₀ s t π) (hτ : Tight μ o z t₀ s t τ) (ht : t ≤ 0)
    (hs : t₀ ≤ s) (he : π t = τ t) : EqOn π τ (Icc s t) := by
  intro i hi
  obtain ⟨hl,hr⟩ := hi
  generalize hn : (t-i).toNat = n
  induction n generalizing i with
  | zero =>
    obtain rfl : i = t := by omega
    exact he
  | succ n ih =>
    have h₁ := ih (i := i+1) (by omega) (by omega) (by omega)
    simpa using h.step hπ hτ ht hs (show i+1 ∈ Ioc s t from ⟨by omega,by omega⟩) h₁

theorem Matrix.same_input {w : ℝ} {A B : ℤ → ℝ}
    (h : p.Matrix μ z.2 s t w A B) (hg : p.Sized)
    (ho : Candidate p.f.g p.f.c o) (hfree : t ≤ p.f.l ∨ p.f.r ≤ s)
    (hs : t₀ ≤ s) (ht : s ≤ t) (ht' : t ≤ 0) (hu : Unique μ o z t₀)
    (hπ : Tight μ o z t₀ s t π) (h₁ : p.cut s w (π s)) (h₂ : p.cut t w (π t))
    (hτ : Tight μ o z t₀ s t τ) (h₃ : p.cut s w (τ s)) (h₄ : p.cut t w (τ t)) :
    π s = τ s := by
  obtain ⟨_,χ,hχ,ha,hb⟩ := h.outputs hg ho hfree hs ht hπ h₁ h₂ hτ h₃ h₄ 0
  exact ha.symm.trans (hu.eqOn hχ hτ ht' hs hb ⟨le_rfl,ht⟩)

end Plan
end LPP.CommonPrefix
