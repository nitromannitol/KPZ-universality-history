module

public import LPP.ReportMartingale.Polynomial
public import LPP.ReportMartingale.Projection

/-! # Bad ordinary reports observable at nested grids -/

@[expose] public section
noncomputable section
open Set MeasureTheory Real Filter
open scoped Classical

namespace LPP.ReportMartingale
open Reports ReportGrid

variable {Ω : Type*} [MeasurableSpace Ω] [StandardBorelSpace Ω] [Nonempty Ω]
  {P : Measure Ω} [IsProbabilityMeasure P]
  {B U T : ℕ → Set Ω} {M l n : ℕ} {a ξ : ℝ}
  {G : ℕ → Grid} {w : Ω → Raw} {t₀ : ℤ}

/-- A successful realization on the same finer report forces U on the
actual array. Only the joint report-and-U mass needs to be bounded. -/
theorem projected_trials (hw : Measurable w) (hg : ∀ i < M+l, (G i).Valid)
    (hn : ∀ i < M+l, ∀ j < M+l, i < j → (G j).Nested (G i))
    (hb : ∀ i < M, MeasurableSet[information t₀ w (G i)] (B i))
    (ht : ∀ i < M, MeasurableSet (T i))
    (hu : ∀ᵐ ω ∂P, ∀ i < M, ω ∈ B i → ∀ ω' ∈ T i,
      observe t₀ (G (i+l)) (w ω') = observe t₀ (G (i+l)) (w ω) → ω ∈ U i)
    (hh : ∀ i < M, ∀ F : Set Ω, MeasurableSet[information t₀ w (G i)] F →
      2*P.real (F ∩ B i ∩ U i) ≤ P.real (F ∩ B i)) :
    ∃ E : ℕ → Set Ω, Trials P (fun i => information t₀ w (G i)) B E M l ∧
      ∀ᵐ ω ∂P, ∀ i < M, ω ∈ T i → ω ∈ E i := by
  let v (i : ℕ) := observe t₀ (G i) ∘ w
  have hv (i : ℕ) : Measurable (v i) := (measurable_observe ..).comp hw
  let E (i : ℕ) := projection P (v (i+l)) (T i)
  have he (i) (hi : i < M) : MeasurableSet[information t₀ w (G (i+l))] (E i) :=
    measurable_projection P _ (ht i hi)
  have hle (i j) (hj : j < M+l) (hij : i ≤ j) :
      information t₀ w (G i) ≤ information t₀ w (G j) := by
    rcases hij.eq_or_lt with rfl|h'
    · exact le_rfl
    exact information_mono (hn i (h'.trans hj) j hj h') (hg j hj) (hg i (h'.trans hj)) _ _
  refine ⟨E,⟨fun i hi => information_le hw t₀ _ _ (hb i hi),
    fun i hi => information_le hw t₀ _ _ (he i hi),?_,?_⟩,?_⟩
  · intro i hi j hj hij
    exact ⟨hle i j (by omega) (by omega) _ (hb i hi),hle (i+l) j (by omega) hij _ (he i hi)⟩
  · intro i hi F hf
    refine le_trans (mul_le_mul_of_nonneg_left ?_ (by norm_num : (0:ℝ) ≤ 2)) (hh i hi F hf)
    apply ENNReal.toReal_mono (measure_ne_top _ _)
    apply measure_mono_ae
    filter_upwards [hu,ae_witness P (hv (i+l)) (T i)] with ω hω hx h
    obtain ⟨ω',ht',heq⟩ := hx h.2
    exact ⟨h.1,hω i hi h.1.2 ω' ht' heq⟩
  rw [ae_all_iff]
  intro i
  by_cases hi : i < M
  · exact (ae_projection P (hv (i+l)) (ht i hi)).mono fun _ hx _ => hx
  exact ae_of_all _ fun _ hi' => (hi hi').elim

end LPP.ReportMartingale
