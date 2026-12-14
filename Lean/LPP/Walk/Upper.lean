module

public import LPP.Walk.Absorb
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Uniform upper bound over all one-source options, p. 117 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory
open scoped Classical

open Real (log)

variable {μ : Measure ℝ} {ω : ArrayEnv} {d b A b₀ Z δ : ℝ} {s t : ℤ}
    {o : Option Site} {π : Trace} {X : Site → ℝ}

def Bound (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) (X : Site → ℝ)
    (d b A b₀ Z : ℝ) (s t : ℤ) (π : Trace) : Prop :=
  ∃ D, Span X π s t D ∧ energy μ o ω d b A s t π ≤ Z * log (2+|X (vertex π s)|) - b₀*D

theorem Bound.pair (h : Bound μ o ω X d b A b₀ Z s t π) (hb : 0 ≤ b₀)
    (u : ℤ) (hu : u ∈ Icc s t) (w : ℤ) (hw : w ∈ Icc s t) :
    energy μ o ω d b A s t π ≤
      Z * log (2+|X (vertex π s)|) - b₀*|X (vertex π u)-X (vertex π w)| := by
  obtain ⟨D,hd,he⟩ := h
  exact he.trans (sub_le_sub le_rfl (mul_le_mul_of_nonneg_left (hd u hu w hw) hb))

theorem Bound.weaken (h : Bound μ o ω X d b A b₀ Z s t π) (hst : s ≤ t)
    {b₀' Z' : ℝ} (hb : b₀' ≤ b₀) (hz : Z ≤ Z') : Bound μ o ω X d b A b₀' Z' s t π := by
  obtain ⟨D,hd,he⟩ := h
  exact ⟨D,hd,he.trans (sub_le_sub (mul_le_mul_of_nonneg_right hz (log_pos _).le)
    (mul_le_mul_of_nonneg_right hb (hd.nonneg hst)))⟩

theorem bound_self (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) (X : Site → ℝ)
    (d b A b₀ : ℝ) (hZ : 0 ≤ Z) (s : ℤ) (π : Trace) :
    Bound μ o ω X d b A b₀ Z s s π := by
  refine ⟨0,?_,?_⟩
  · simp [Span]
  rw [energy_self,mul_zero,sub_zero]
  exact mul_nonneg hZ (log_pos _).le

theorem option_upper (hb : 0 < b₀) (hZ : 0 < Z) (hδ : 0 ≤ δ) (hst : s ≤ t)
    (hπ : Valid o s t π)
    (hu : ∀ i j : ℤ, s ≤ i → i ≤ j → j ≤ t → Valid none i j π →
      Bound μ none ω X d b A (2*b₀) Z i j π)
    (hstep : ∀ r : ℤ, s ≤ r → r+1 ≤ t →
      energy μ o ω d b A r (r+1) π +
        2*b₀*|X (vertex π r) - X (vertex π (r+1))| ≤ δ) :
    Bound μ o ω X d b A b₀ (loss b₀ Z δ) s t π := by
  have hm (i j : ℤ) (hi : s ≤ i) (hij : i ≤ j) (hj : j ≤ t) (hc : Clean o i j) :
      Bound μ o ω X d b A (2*b₀) Z i j π := by
    unfold Bound
    rw [hc.energy]
    exact hu i j hi hij hj (hc.valid.mp (hπ.sub hi hj))
  rcases clean_or_split o s t with h | ⟨r,hr,hr',h₁,h₂⟩
  · exact (hm s t le_rfl hst le_rfl h).weaken hst (by linarith) (loss_ge hb hZ hδ)
  obtain ⟨D,hd,he⟩ := hm s r le_rfl hr (by omega) h₁
  obtain ⟨F,hf,hg⟩ := hm (r+1) t (by omega) hr' le_rfl h₂
  have ha := hd.add (span_one X π r) hr (by omega)
  refine ⟨_,ha.add hf (by omega) hr',?_⟩
  rw [energy_add μ o ω d b A π (by omega : s ≤ r+1) hr',
    energy_add μ o ω d b A π hr (by omega : r ≤ r+1)]
  exact absorb hb hZ hδ (hf.nonneg hr') he (hstep r hr hr') hg
    (ha s ⟨le_rfl,by omega⟩ (r+1) ⟨by omega,le_rfl⟩)

end LPP.Walk
