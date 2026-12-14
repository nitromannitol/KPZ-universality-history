module

public import LPP.TestPieces.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Joining one-ended and two-ended connections in a fixed option -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.TestPieces
open BlockDensity Walk

def Link (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) (d b A : ℝ)
    (s t x y : ℤ) (Z : ℝ) : Prop :=
  ∃ π : Trace, Valid o s t π ∧ π s = x ∧ π t = y ∧ -Z ≤ energy μ o ω d b A s t π

/-- The drift budget δ also bounds the fraction of time that can be
lost to short intervals. A segment longer than δ·T can join two endpoints. -/
structure Control (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) (X : Site → ℝ)
    (d b A b₀ B T : ℝ) (s t : ℤ) (δ Z : ℝ) : Prop where
  drift : 0 ≤ δ
  cost : 0 ≤ Z
  upper : ∀ π : Trace, Valid o s t π →
    ∃ D : ℝ, 0 ≤ D ∧ (∀ u ∈ Icc s t, ∀ w ∈ Icc s t,
      |X (vertex π u)-X (vertex π w)| ≤ D) ∧
      energy μ o ω d b A s t π ≤ Z*Real.log (2+|X (vertex π s)|+D) - 2*b₀*D
  forward : ∀ x : ℤ, |X (site x s)|+δ ≤ B+1 →
    ∃ y : ℤ, Link μ o ω d b A s t x y Z ∧ |X (site y t)-X (site x s)| ≤ δ
  backward : ∀ y : ℤ, |X (site y t)|+δ ≤ B+1 →
    ∃ x : ℤ, Link μ o ω d b A s t x y Z ∧ |X (site x s)-X (site y t)| ≤ δ
  full : δ*T < (t:ℝ)-s → ∀ x y : ℤ, |X (site x s)|+δ ≤ B+1 → |X (site y t)|+δ ≤ B+1 →
    Link μ o ω d b A s t x y Z

variable {μ : Measure ℝ} {o : Option Site} {ω : ArrayEnv} {X : Site → ℝ}
    {d b A b₀ B T δ ε Z Y : ℝ} {s t u x y w : ℤ}

theorem Link.join (h : Link μ o ω d b A s u x w Z) (h' : Link μ o ω d b A u t w y Y)
    (hs : s ≤ u) (ht : u ≤ t) : Link μ o ω d b A s t x y (Z+Y) := by
  obtain ⟨π,hπ,hx,h₁,he⟩ := h
  obtain ⟨τ,hτ,h₂,hy,hf⟩ := h'
  have hw := h₁.trans h₂.symm
  refine ⟨spliceAt u π τ,hπ.splice hτ hw,(left π τ hs).trans hx,(right hw ht).trans hy,?_⟩
  rw [energy_splice μ o ω d b A hs ht hw]
  linarith only [he,hf]

theorem triangle {x y z a b : ℝ} (h : |x-y| ≤ a) (h' : |y-z| ≤ b) :
    |x-z| ≤ a+b :=
  (abs_sub_le x y z).trans (add_le_add h h')

theorem step_room {x y : ℝ} (h : |x-y| ≤ ε) (hy : |y|+(δ+ε) ≤ B+1) :
    |x|+δ ≤ B+1 := by
  linarith only [hy,(abs_sub_abs_le_abs_sub x y).trans h]

theorem Control.nil (s : ℤ) (hT : 0 ≤ T) (hδ : 0 ≤ δ) (hZ : 0 ≤ Z) :
    Control μ o ω X d b A b₀ B T s s δ Z := by
  have hlink (x : ℤ) : Link μ o ω d b A s s x x Z := by
    refine ⟨fun _ => x,?_,rfl,rfl,by rw [energy_self]; exact neg_nonpos.mpr hZ⟩
    intro t ht
    exact (ht.1.not_ge ht.2).elim
  refine ⟨hδ,hZ,?_,fun x _ => ⟨x,hlink x,by simpa using hδ⟩,
    fun x _ => ⟨x,hlink x,by simpa using hδ⟩,?_⟩
  · intro π _
    refine ⟨0,le_rfl,?_,?_⟩
    · simp
    rw [energy_self,mul_zero,sub_zero]
    exact mul_nonneg hZ (Real.log_nonneg (by linarith only [abs_nonneg (X (vertex π s))]))
  · intro h
    exact False.elim (by linarith only [h,mul_nonneg hδ hT])

end LPP.TestPieces
