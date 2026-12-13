module

public import Mathlib.Probability.Kernel.RadonNikodym
public import Mathlib.Probability.Kernel.Composition.Prod
public import Mathlib.MeasureTheory.Measure.Sub

/-!
# Common part and coupling of two refinement laws

Proved here for the construction in §11.1, pp. 132–133 of the 173-page manuscript.
The parameter `h` can be the pair of histories. The two laws on `E` need neither
a fixed dominating probability nor absolute continuity with respect to one another.

The Radon–Nikodym derivatives relative to the sum give a jointly measurable
density. On the region where the first derivative is smaller, the common
measure agrees with the first law. On the complement it agrees with the second.
This proves maximality even against a competing measure specified at just one
history. The positive lower bound for the particular LPP laws in Lemma 10.1(iii)
remains an input.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal MeasureTheory ProbabilityTheory

noncomputable section

namespace LPP.Overlap

variable {H E : Type*} [MeasurableSpace H] [MeasurableSpace E]
  [MeasurableSpace.CountableOrCountablyGenerated H E]
  (κ η : Kernel H E)

/-- The density of the common part relative to the sum of the two kernels. -/
def commonDensity (h : H) (x : E) : ℝ≥0∞ :=
  min (κ.rnDeriv (κ + η) h x) (η.rnDeriv (κ + η) h x)

@[fun_prop]
theorem measurable_commonDensity :
    Measurable (fun p : H × E ↦ commonDensity κ η p.1 p.2) :=
  (κ.measurable_rnDeriv (κ + η)).min (η.measurable_rnDeriv (κ + η))

section Finite

variable [IsFiniteKernel κ] [IsFiniteKernel η]

/-- The common part as a measurable kernel on the full history space. -/
def common : Kernel H E :=
  (κ + η).withDensity (commonDensity κ η)

theorem common_apply (h : H) (s : Set E) :
    common κ η h s = ∫⁻ x in s, commonDensity κ η h x ∂(κ + η) h :=
  Kernel.withDensity_apply' _ (measurable_commonDensity κ η) h s

theorem common_le_left : common κ η ≤ κ := by
  intro h
  refine Measure.le_iff.mpr fun s hs ↦ ?_
  rw [common_apply]
  exact (lintegral_mono fun x ↦ min_le_left _ _).trans
    (Kernel.setLIntegral_rnDeriv_le (κ := κ) (η := κ + η) hs)

theorem common_le_right : common κ η ≤ η := by
  intro h
  refine Measure.le_iff.mpr fun s hs ↦ ?_
  rw [common_apply]
  exact (lintegral_mono fun x ↦ min_le_right _ _).trans
    (Kernel.setLIntegral_rnDeriv_le (κ := η) (η := κ + η) hs)

instance : IsFiniteKernel (common κ η) :=
  isFiniteKernel_of_le (common_le_left κ η)

/-- On each side of a measurable partition the common part equals one law. -/
theorem exists_common_partition (h : H) :
    ∃ t : Set E, MeasurableSet t ∧
      (∀ s : Set E, MeasurableSet s → s ⊆ t → common κ η h s = κ h s) ∧
      (∀ s : Set E, MeasurableSet s → s ⊆ tᶜ → common κ η h s = η h s) := by
  let t := {x | κ.rnDeriv (κ + η) h x ≤ η.rnDeriv (κ + η) h x}
  have ht : MeasurableSet t := measurableSet_le
    (κ.measurable_rnDeriv_right (κ + η) h) (η.measurable_rnDeriv_right (κ + η) h)
  refine ⟨t, ht, ?_, ?_⟩
  · intro s hs hst
    have hac : κ h ≪ (κ + η) h :=
      Measure.absolutelyContinuous_of_le (Measure.le_add_right le_rfl)
    rw [common_apply, ← Kernel.setLIntegral_rnDeriv hac hs]
    exact setLIntegral_congr_fun hs fun _ hx ↦ min_eq_left (hst hx)
  · intro s hs hst
    have hac : η h ≪ (κ + η) h :=
      Measure.absolutelyContinuous_of_le (Measure.le_add_left le_rfl)
    rw [common_apply, ← Kernel.setLIntegral_rnDeriv hac hs]
    exact setLIntegral_congr_fun hs fun _ hx ↦ min_eq_right (le_of_not_ge (hst hx))

/-- Maximality at a fixed history requires no measurable selection of the witness. -/
theorem le_common (h : H) {ξ : Measure E} (hκ : ξ ≤ κ h) (hη : ξ ≤ η h) :
    ξ ≤ common κ η h := by
  obtain ⟨t, ht, hleft, hright⟩ := exists_common_partition κ η h
  refine Measure.le_iff.mpr fun s hs ↦ ?_
  rw [← measure_inter_add_sdiff s ht, ← measure_inter_add_sdiff s ht,
    hleft _ (hs.inter ht) inter_subset_right, hright _ (hs.diff ht) (fun _ hx ↦ hx.2)]
  exact add_le_add (hκ _) (hη _)

theorem common_eq_inf (h : H) : common κ η h = κ h ⊓ η h :=
  le_antisymm (le_inf (common_le_left κ η h) (common_le_right κ η h))
    (le_common κ η h inf_le_left inf_le_right)

theorem common_comm : common κ η = common η κ := by
  ext h : 1
  rw [common_eq_inf, common_eq_inf, inf_comm]

theorem measurable_common_mass : Measurable (fun h ↦ common κ η h univ) :=
  Kernel.measurable_coe _ .univ

/-- The portion of the first law left over after taking out the common part. -/
def residual : Kernel H E where
  toFun h := κ h - common κ η h
  measurable' := by
    refine Measure.measurable_of_measurable_coe _ fun s hs ↦ ?_
    simp_rw [Measure.sub_apply hs (common_le_left κ η _)]
    exact (κ.measurable_coe hs).sub ((common κ η).measurable_coe hs)

theorem residual_apply (h : H) {s : Set E} (hs : MeasurableSet s) :
    residual κ η h s = κ h s - common κ η h s :=
  Measure.sub_apply hs (common_le_left κ η h)

theorem residual_le : residual κ η ≤ κ :=
  fun _ ↦ Measure.sub_le

instance : IsFiniteKernel (residual κ η) :=
  isFiniteKernel_of_le (residual_le κ η)

theorem common_add_residual (h : H) : common κ η h + residual κ η h = κ h :=
  (add_comm _ _).trans (Measure.sub_add_cancel_of_le (common_le_left κ η h))

theorem residual_mutuallySingular (h : H) : residual κ η h ⟂ₘ residual η κ h := by
  obtain ⟨t, ht, hleft, hright⟩ := exists_common_partition κ η h
  refine ⟨t, ht, ?_, ?_⟩
  · rw [residual_apply _ _ _ ht, hleft _ ht Subset.rfl, tsub_self]
  · rw [residual_apply _ _ _ ht.compl, common_comm η κ, hright _ ht.compl Subset.rfl,
      tsub_self]

end Finite

section Trial

variable [IsMarkovKernel κ] [IsMarkovKernel η]

theorem residual_mass (h : H) :
    residual κ η h univ = 1 - common κ η h univ := by
  rw [residual_apply κ η h .univ, measure_univ]

theorem residual_mass_comm (h : H) :
    residual κ η h univ = residual η κ h univ := by
  rw [residual_mass, residual_mass, common_comm]

/-- The joint subprobability of a failed trial. If the residuals have mass
`r > 0`, their product has mass `r²`, so we scale the product by `1/r`.
At `r = 0` the product is the zero measure, and so is this kernel. -/
def failure : Kernel H (E × E) where
  toFun h := (residual κ η h univ)⁻¹ • (residual κ η ×ₖ residual η κ) h
  measurable' := by
    refine Measure.measurable_of_measurable_coe _ fun s hs ↦ ?_
    simp only [smul_apply, smul_eq_mul]
    exact ((residual κ η).measurable_coe .univ).inv.mul
      ((residual κ η ×ₖ residual η κ).measurable_coe hs)

theorem failure_apply (h : H) :
    failure κ η h = (residual κ η h univ)⁻¹ •
      (residual κ η h).prod (residual η κ h) := by
  rw [← Kernel.prod_apply]
  rfl

theorem failure_eq_zero (h : H) (hz : residual κ η h univ = 0) :
    failure κ η h = 0 := by
  rw [failure_apply, Measure.measure_univ_eq_zero.mp hz, Measure.zero_prod, smul_zero]

theorem failure_fst (h : H) : (failure κ η h).fst = residual κ η h := by
  by_cases hz : residual κ η h univ = 0
  · rw [failure_eq_zero κ η h hz, Measure.fst_zero, Measure.measure_univ_eq_zero.mp hz]
  rw [failure_apply, Measure.fst, Measure.map_smul _ measurable_fst.aemeasurable,
    Measure.map_fst_prod, ← residual_mass_comm κ η, smul_smul,
    ENNReal.inv_mul_cancel hz (measure_ne_top _ _), one_smul]

theorem failure_snd (h : H) : (failure κ η h).snd = residual η κ h := by
  by_cases hz : residual κ η h univ = 0
  · rw [failure_eq_zero κ η h hz, Measure.snd_zero]
    rw [residual_mass_comm] at hz
    exact (Measure.measure_univ_eq_zero.mp hz).symm
  rw [failure_apply, Measure.snd, Measure.map_smul _ measurable_snd.aemeasurable,
    Measure.map_snd_prod, smul_smul, ENNReal.inv_mul_cancel hz (measure_ne_top _ _), one_smul]

theorem failure_mass (h : H) : failure κ η h univ = 1 - common κ η h univ := by
  rw [← Measure.fst_univ, failure_fst, residual_mass]

instance : IsFiniteKernel (failure κ η) := by
  refine ⟨1, ENNReal.one_lt_top, fun h ↦ ?_⟩
  rw [failure_mass]
  exact tsub_le_self

/-- Conditional on a positive-mass failure the two draws are independent,
with laws given by the normalized residuals. The identity also holds at mass
zero, where both sides vanish. -/
theorem normalized_failure (h : H) :
    (failure κ η h univ)⁻¹ • failure κ η h =
      ((residual κ η h univ)⁻¹ • residual κ η h).prod
        ((residual η κ h univ)⁻¹ • residual η κ h) := by
  rw [← Measure.fst_univ (ρ := failure κ η h), failure_fst, failure_apply,
    ← residual_mass_comm κ η, Measure.prod_smul_left, Measure.prod_smul_right]

/-- Absolute continuity for the failed branch in the induction on p. 133. -/
theorem failure_absolutelyContinuous (h : H) :
    failure κ η h ≪ (κ h).prod (η h) := by
  rw [failure_apply]
  exact Measure.smul_absolutelyContinuous.trans
    ((residual_le κ η h).absolutelyContinuous.prod (residual_le η κ h).absolutelyContinuous)

/-- An overlap witness of mass at least `c` as in Lemma 10.1(iii) gives
the one-step failure bound even if the witness depends on the history. -/
theorem failure_mass_le (h : H) {ξ : Measure E} {c : ℝ≥0∞}
    (hκ : ξ ≤ κ h) (hη : ξ ≤ η h) (hc : c ≤ ξ univ) :
    failure κ η h univ ≤ 1 - c := by
  rw [failure_mass]
  exact tsub_le_tsub_left (hc.trans (le_common κ η h hκ hη univ)) 1

/-- One trial samples the common part on the diagonal, and uses independent
residuals on failure. It depends measurably on the pair of histories. -/
def trial : Kernel H (E × E) :=
  (common κ η).map (fun x ↦ (x, x)) + failure κ η

theorem trial_apply (h : H) :
    trial κ η h = (common κ η h).map (fun x ↦ (x, x)) + failure κ η h := by
  rw [trial, add_apply, Kernel.map_apply _ (measurable_id'.prodMk measurable_id')]

theorem trial_fst (h : H) : (trial κ η h).fst = κ h := by
  rw [trial_apply, Measure.fst_add, Measure.fst_map_prodMk measurable_id' measurable_id',
    Measure.map_id', failure_fst, common_add_residual]

theorem trial_snd (h : H) : (trial κ η h).snd = η h := by
  rw [trial_apply, Measure.snd_add, Measure.snd_map_prodMk measurable_id' measurable_id',
    Measure.map_id', failure_snd, common_comm, common_add_residual]

instance : IsMarkovKernel (trial κ η) := by
  refine ⟨fun h ↦ ⟨?_⟩⟩
  rw [← Measure.fst_univ, trial_fst, measure_univ]

private theorem diagonal_le (π : Measure (E × E)) {t : Set E} (ht : MeasurableSet t) :
    π (diagonal E) ≤ π.fst t + π.snd tᶜ := by
  rw [Measure.fst_apply ht, Measure.snd_apply ht.compl]
  refine (measure_mono ?_).trans (measure_union_le _ _)
  intro p hp
  change p.1 = p.2 at hp
  change p.1 ∈ t ∨ p.2 ∉ t
  rw [hp]
  exact em _

theorem failure_diagonal (h : H) : failure κ η h (diagonal E) = 0 := by
  obtain ⟨t, ht, hκ, hη⟩ := residual_mutuallySingular κ η h
  have hle := diagonal_le (failure κ η h) ht
  rw [failure_fst, failure_snd, hκ, hη, zero_add] at hle
  exact le_zero_iff.mp hle

theorem trial_diagonal [MeasurableEq E] (h : H) :
    trial κ η h (diagonal E) = common κ η h univ := by
  rw [trial_apply, add_apply, failure_diagonal, add_zero,
    Measure.map_apply (measurable_id'.prodMk measurable_id') measurableSet_diagonal]
  simp [diagonal]

/-- No other coupling of the same marginal laws can have higher agreement probability. -/
theorem trial_maximal [MeasurableEq E] (h : H) (π : Measure (E × E))
    (hκ : π.fst = κ h) (hη : π.snd = η h) :
    π (diagonal E) ≤ trial κ η h (diagonal E) := by
  obtain ⟨t, ht, hleft, hright⟩ := exists_common_partition κ η h
  rw [trial_diagonal, ← measure_add_measure_compl ht,
    hleft _ ht Subset.rfl, hright _ ht.compl Subset.rfl, ← hκ, ← hη]
  exact diagonal_le π ht

end Trial

end LPP.Overlap
