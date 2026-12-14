module

public import LPP.Record.TestMoment
public import LPP.Record.TestExchange
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Spacing and orthogonality of the tube tests, pp. 81–82 -/

@[expose] public section
noncomputable section
open MeasureTheory Set ProbabilityTheory
open scoped Classical

namespace LPP.Record
open Slab LowerTail

/-- One more than the rounded diameter ensures strict separation. -/
def testSpacing (R : ℝ) (w : ℕ) : ℕ := ⌈2*R*w⌉₊+1

theorem testSpacing_pos (R : ℝ) (w : ℕ) : 0 < testSpacing R w := Nat.succ_pos _

theorem testSpacing_le {R : ℝ} {w : ℕ} (hR : 0 ≤ R) (hw : 0 < w) :
    (testSpacing R w:ℝ) ≤ (2*R+2)*w := by
  have h : 1 ≤ (w:ℝ) := by exact_mod_cast hw
  rw [testSpacing,Nat.cast_add,Nat.cast_one]
  linarith only [h,Nat.ceil_lt_add_one (show 0 ≤ 2*R*w by positivity)]

variable {H z u : ℤ} {ρ R : ℝ} {w l k : ℕ}

theorem testRegion_disjoint (hH : 0 < H)
    (h : l ≠ k ∨ (testSpacing R w:ℤ) ≤ |z-u|) :
    Disjoint (testRegion H ρ R w l z) (testRegion H ρ R w k u) := by
  refine disjoint_left.mpr ?_
  intro v hv hv'
  obtain ⟨ha,hb⟩ := testRegion_rows hv
  obtain ⟨hc,hd⟩ := testRegion_rows hv'
  have heq : l = k := by
    rcases lt_trichotomy l k with h | h | h
    · have hh := mul_le_mul_of_nonneg_right (show (l:ℤ)+1 ≤ k by omega) hH.le
      exact False.elim (hb.not_ge (hh.trans hc))
    · exact h
    · have hh := mul_le_mul_of_nonneg_right (show (k:ℤ)+1 ≤ l by omega) hH.le
      exact False.elim (hd.not_ge (hh.trans ha))
  have hi : (testSpacing R w:ℝ) ≤ |(z:ℝ)-u| := by
    exact_mod_cast h.resolve_left (not_not.mpr heq)
  subst k
  obtain ⟨a,ha',rfl⟩ := hv
  obtain ⟨b,hb',hba⟩ := hv'
  have he := add_right_cancel hba
  subst b
  have ht := abs_sub_le (z:ℝ) (Tube.position ρ a) u
  rw [abs_sub_comm (z:ℝ) (Tube.position ρ a)] at ht
  rw [testSpacing,Nat.cast_add,Nat.cast_one] at hi
  linarith only [hi,ht,ha'.2.2,hb'.2.2,Nat.le_ceil (2*R*w)]

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (hH : 0 < H) (D F ρ R : ℝ)

theorem dependsOn_test (l : ℕ) (z : ℤ) :
    DependsOn (test μ p hH D F ρ R l z) (testRegion H ρ R (width μ p hH) l z) := by
  intro ω η he
  simp only [test,indicator,dependsOn_testEvent μ p hH D F ρ R l z he]

/-- A test supported in S can be read on the second exchanged field. -/
theorem twinTest_eq_exchangeOn_snd {S : Set Site}
    (hs : testRegion H ρ R (width μ p hH) l z ⊆ S) :
    twinTest μ p hH D F ρ R l z =
      test μ p hH D F ρ R l z ∘ fun w => (exchangeOn S w).2 := by
  funext w
  refine dependsOn_test μ p hH D F ρ R l z ?_
  intro v hv
  simp [exchangeOn,Set.piecewise,hs hv]

theorem indep_twinTest
    (h : l ≠ k ∨ (testSpacing R (width μ p hH):ℤ) ≤ |z-u|) :
    IndepFun (twinTest μ p hH D F ρ R l z) (twinTest μ p hH D F ρ R k u)
      ((iid μ).prod (iid μ)) := by
  let S := testRegion H ρ R (width μ p hH) k u
  have hd := testRegion_disjoint (ρ := ρ) hH h
  have he : twinTest μ p hH D F ρ R l z =
      test μ p hH D F ρ R l z ∘ fun w => (exchangeOn S w).1 := by
    funext w
    refine dependsOn_test μ p hH D F ρ R l z ?_
    intro v hv
    have hv' : v ∉ S := fun hi => disjoint_left.mp hd hv hi
    simp [exchangeOn,Set.piecewise,hv']
  rw [he,twinTest_eq_exchangeOn_snd μ p hH D F ρ R (l := k) (z := u) (S := S) Subset.rfl]
  exact (indep_exchangeOn μ S).comp (measurable_test ..) (measurable_test ..)

/-- The centered tests in different slabs, or separated by one full
spacing in the same slab, are orthogonal. -/
theorem twinTest_orthogonal
    (h : l ≠ k ∨ (testSpacing R (width μ p hH):ℤ) ≤ |z-u|) :
    (∫ w, twinTest μ p hH D F ρ R l z w * twinTest μ p hH D F ρ R k u w
        ∂(iid μ).prod (iid μ)) = 0 := by
  rw [(indep_twinTest μ p hH D F ρ R h).integral_fun_mul_eq_mul_integral
    (measurable_twinTest ..).aestronglyMeasurable (measurable_twinTest ..).aestronglyMeasurable,
    integral_twinTest,zero_mul]

end LPP.Record

