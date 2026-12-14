module

public import LPP.Record.TestOrthogonal
public import LPP.Record.TestShift

/-! # Independence from the refreshed environment, pp. 81–82 -/

@[expose] public section
noncomputable section
open MeasureTheory Set ProbabilityTheory
open scoped Classical

namespace LPP.Record
open LowerTail

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {H : ℤ} (hH : 0 < H)
  (D F ρ R : ℝ) {q l : ℕ}

/-- Exchanging the two environments below T gives independent arrays. -/
theorem indep_refresh_joinRows (T : ℤ) :
    IndepFun (refresh T) (joinRows T) ((iid μ).prod (iid μ)) := by
  have he : exchangeOn {v : Site | v.2 < T} = fun w => (refresh T w,joinRows T w) := by
    funext w
    ext v <;> by_cases h : v.2 < T <;> simp [exchangeOn,Set.piecewise,refresh,joinRows,h]
  have hi := indep_exchangeOn μ {v : Site | v.2 < T}
  rw [he] at hi
  exact hi

/-- A test supported below T reads the original weights in the field
complementary to the refreshed one. -/
theorem joinRows_mem_testEvent (hl : l < q) (z : ℤ) (w : Twin) :
    joinRows ((q:ℤ)*H) w ∈ testEvent μ p hH D F ρ R l z ↔
      w.1 ∈ testEvent μ p hH D F ρ R l z := by
  refine Iff.of_eq (dependsOn_testEvent μ p hH D F ρ R l z ?_)
  intro v hv
  have ht := (testRegion_rows hv).2.trans_le
    (mul_le_mul_of_nonneg_right (show (l:ℤ)+1 ≤ q by omega) hH.le)
  exact ite_eq_left ht

theorem indep_refresh_testEvent (hl : l < q) (z : ℤ)
    {E : Set (Site → ℝ)} (hE : MeasurableSet E) :
    IndepSet (refresh ((q:ℤ)*H) ⁻¹' E)
      (Prod.fst ⁻¹' testEvent μ p hH D F ρ R l z) ((iid μ).prod (iid μ)) := by
  have he : joinRows ((q:ℤ)*H) ⁻¹' testEvent μ p hH D F ρ R l z =
      Prod.fst ⁻¹' testEvent μ p hH D F ρ R l z :=
    Set.ext (joinRows_mem_testEvent μ p hH D F ρ R hl z)
  rw [← he]
  exact (indepFun_iff_indepSet_preimage (refresh_preserving μ _).measurable
    (joinRows_preserving μ _).measurable).mp (indep_refresh_joinRows μ _) _ _ hE
    (measurableSet_testEvent ..)

theorem indep_refresh_twinTest (hl : l < q) (z : ℤ) :
    IndepFun (refresh ((q:ℤ)*H)) (twinTest μ p hH D F ρ R l z) ((iid μ).prod (iid μ)) := by
  have he : twinTest μ p hH D F ρ R l z =
      test μ p hH D F ρ R l z ∘ joinRows ((q:ℤ)*H) := by
    funext w
    simp only [twinTest,Function.comp_apply,test,indicator,
      joinRows_mem_testEvent μ p hH D F ρ R hl z]
  rw [he]
  exact (indep_refresh_joinRows μ _).comp measurable_id (measurable_test ..)

/-- Cancellation of the contribution from a refreshed score, for every
integrable observable of the refreshed field. -/
theorem integral_refresh_mul_twinTest (hl : l < q) (z : ℤ) {f : (Site → ℝ) → ℝ}
    (hf : Integrable f (iid μ)) :
    (∫ w, f (refresh ((q:ℤ)*H) w) * twinTest μ p hH D F ρ R l z w
        ∂(iid μ).prod (iid μ)) = 0 := by
  have hm := refresh_preserving μ ((q:ℤ)*H)
  have hi := indep_refresh_twinTest μ p hH D F ρ R hl z
  have he := hi.integral_fun_comp_mul_comp (f := f) (g := id)
    hm.measurable.aemeasurable (measurable_twinTest ..).aemeasurable
    (by rw [hm.map_eq]; exact hf.aestronglyMeasurable) measurable_id.aestronglyMeasurable
  simp only [id_eq,integral_twinTest,mul_zero] at he
  exact he

end LPP.Record

