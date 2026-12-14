module

public import LPP.AiryNormalization.Basic
import Mathlib.Tactic.Ring

/-! # Jointly continuous last passage, extended by a degenerate interval -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology

namespace LPP.AiryNormalization
open Landscape

variable {n : ℕ} {a b : ℝ}

/-- For b < a the two endpoints are both taken to be a. -/
def Bn (w : Lines n) (a b : ℝ) : ℝ :=
  sSup ((score w ∘ stretch a (max a b)) '' subdivisions n 0 1)

theorem Bn_eq (hn : 0 < n) (hab : a ≤ b) (w : Lines n) :
    Bn w a b = sSup (score w '' subdivisions n a b) := by
  rw [Bn,max_eq_right hab,Set.image_comp,stretch_image hn hab]

theorem Bn_isGreatest (hn : 0 < n) (hab : a ≤ b) (w : Lines n) :
    IsGreatest (score w '' subdivisions n a b) (Bn w a b) := by
  have hn' : (subdivisions n a b).Nonempty := by
    rw [← stretch_image hn hab]
    exact (unit_nonempty hn).image _
  obtain ⟨t,ht,he,h⟩ := (compact_subdivisions n a b).exists_sSup_image_eq_and_ge hn'
    (continuous_score w).continuousOn
  rw [Bn_eq hn hab,he]
  refine ⟨mem_image_of_mem _ ht,?_⟩
  rintro _ ⟨s,hs,rfl⟩
  exact h s hs

theorem Bn_attained (hn : 0 < n) (hab : a ≤ b) (w : Lines n) :
    ∃ t : Times n, Monotone t ∧ t 0 = a ∧ t (Fin.last n) = b ∧
      Bn w a b = ∑ i : Fin n, (w i (t i.succ) - w i (t i.castSucc)) := by
  obtain ⟨t,⟨h₁,h₂,h₃⟩,h⟩ := (Bn_isGreatest hn hab w).1
  exact ⟨t,h₁,h₂,h₃,h.symm⟩

theorem Bn_reversed (hn : 0 < n) (hab : b ≤ a) (w : Lines n) :
    Bn w a b = 0 := by
  rw [show Bn w a b = Bn w a a by simp [Bn,max_eq_left hab]]
  obtain ⟨t,ht,h₁,h₂,he⟩ := Bn_attained hn (le_refl a) w
  have h (i : Fin (n+1)) : t i = a :=
    by
      have hx := bounds (t := t) ⟨ht,h₁,h₂⟩ i
      exact le_antisymm hx.2 hx.1
  rw [he]
  simp [h]

theorem Bn_zero (w : Lines 0) (a b : ℝ) : Bn w a b = 0 := by
  have he : subdivisions 0 0 1 = ∅ := by
    apply Set.eq_empty_of_forall_notMem
    intro t ht
    exact zero_ne_one (ht.2.1.symm.trans ht.2.2)
  simp [Bn,he]

@[fun_prop] theorem continuous_Bn (n : ℕ) :
    Continuous (fun z : Lines n × ℝ × ℝ => Bn z.1 z.2.1 z.2.2) := by
  refine (compact_subdivisions n 0 1).continuous_sSup
    (f := fun z : Lines n × ℝ × ℝ => score z.1 ∘ stretch z.2.1 (max z.2.1 z.2.2)) ?_
  change Continuous (fun z : (Lines n × ℝ × ℝ) × Times n =>
    score z.1.1 (stretch z.1.2.1 (max z.1.2.1 z.1.2.2) z.2))
  simp only [score,stretch]
  fun_prop

end LPP.AiryNormalization
