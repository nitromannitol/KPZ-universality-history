module

public import LPP.Density.HeightMarked
public import LPP.Profile.TwoSiteMeasure

/-!
# The law after replacing both marked weights, p. 60

The two original coordinates are discarded. An independent pair with
law `noiseSquare` takes their place. Testing on rectangles identifies the
resulting product law, including when only the two marked sites occur.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Density
open Profile

variable {ι : Type*} [DecidableEq ι] {i j : ι}

def replacePair (i j : ι) (a : ℝ × ℝ) (w : ι → ℝ) : ι → ℝ :=
  Function.update (Function.update w i a.1) j a.2

@[simp] theorem replacePair_left (hij : i ≠ j) (a : ℝ × ℝ) (w : ι → ℝ) :
    replacePair i j a w i = a.1 := by simp [replacePair,hij]

@[simp] theorem replacePair_right (i j : ι) (a : ℝ × ℝ) (w : ι → ℝ) :
    replacePair i j a w j = a.2 := by simp [replacePair]

theorem replacePair_other {k : ι} (hi : k ≠ i) (hj : k ≠ j) (a : ℝ × ℝ) (w : ι → ℝ) :
    replacePair i j a w k = w k := by simp [replacePair,hi,hj]

theorem measurable_replacePair (i j : ι) :
    Measurable (fun z : (ℝ × ℝ) × (ι → ℝ) => replacePair i j z.1 z.2) := by
  refine Measurable.of_eval fun k => ?_
  by_cases hj : k = j
  · subst k
    simp only [replacePair_right]
    exact measurable_fst.snd
  by_cases hi : k = i
  · subst k
    simp only [replacePair_left hj]
    exact measurable_fst.fst
  simp only [replacePair_other hi hj]
  exact (measurable_pi_apply k).comp measurable_snd

variable (μ : Measure ℝ) [IsProbabilityMeasure μ]

def replaceLaw (μ : Measure ℝ) (i j k : ι) : Measure ℝ :=
  if k = i ∨ k = j then unitNoise else μ

instance (i j k : ι) : IsProbabilityMeasure (replaceLaw μ i j k) := by
  unfold replaceLaw
  split <;> infer_instance

variable [Fintype ι]

theorem preserving_replacePair (hij : i ≠ j) :
    MeasurePreserving (fun z : (ℝ × ℝ) × (ι → ℝ) => replacePair i j z.1 z.2)
      (noiseSquare.prod (Measure.pi (fun _ : ι => μ))) (Measure.pi (replaceLaw μ i j)) := by
  let f := fun z : (ℝ × ℝ) × (ι → ℝ) => replacePair i j z.1 z.2
  refine ⟨measurable_replacePair i j, (Measure.pi_eq ?_).symm⟩
  intro s hs
  have he : f ⁻¹' univ.pi s = (s i ×ˢ s j) ×ˢ
      (((Finset.univ.erase i).erase j : Finset ι) : Set ι).pi s := by
    ext z
    simp only [mem_preimage, mem_pi, Finset.mem_coe, mem_prod, Finset.mem_erase,
      Finset.mem_univ, and_true, mem_univ, forall_true_left]
    constructor
    · intro h
      exact ⟨⟨by simpa only [f, replacePair_left hij] using h i,
        by simpa only [f, replacePair_right] using h j⟩,
        fun k hk => by simpa only [f, replacePair_other hk.2 hk.1] using h k⟩
    · rintro ⟨⟨hi,hj⟩,h⟩ k
      by_cases hk : k = i
      · subst k
        simpa only [f, replacePair_left hij] using hi
      by_cases hk' : k = j
      · subst k
        simpa only [f, replacePair_right] using hj
      simpa only [f, replacePair_other hk hk'] using h k ⟨hk',hk⟩
  rw [Measure.map_apply (measurable_replacePair i j) (MeasurableSet.univ_pi hs),
    he, Measure.prod_prod, noiseSquare, Measure.prod_prod, Measure.pi_pi_finset]
  conv_rhs =>
    rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ i),
        ← Finset.mul_prod_erase _ _ (show j ∈ Finset.univ.erase i by simp [hij.symm]),
        ← mul_assoc]
  simp only [replaceLaw, true_or, or_true, ite_true]
  congr 1
  refine Finset.prod_congr rfl fun k hk => ?_
  obtain ⟨hk',hk'',_⟩ := (show k ≠ j ∧ k ≠ i ∧ k ∈ (Finset.univ : Finset ι) by
    simpa only [Finset.mem_erase] using hk)
  simp [hk',hk'']

end LPP.Density
