module
public import LPP.Growth.FreeLimitWindow
public import LPP.Growth.FreeLimitTruncate
public import LPP.Support.Lemma

/-! With a vanishing positive tail, a point-mass subsequential limit for
the normalized free variable follows from the support lemma, p. 70. -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology ENNReal

namespace LPP.Growth.FreeLimit
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {m : ℤ} {p q A : ℝ} {N : ℕ}

variable {p₀ p₁ C : ℝ} {p : ℕ → ℝ} {m : ℕ → ℤ}

/-- Apply Lemma 5.1 to the normalized finite windows. -/
theorem window_support (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hp : ∀ n, p n ∈ Icc p₀ p₁) (hm : ∀ n, 0 < m n)
    (ht : Tendsto m atTop atTop) (hC : 0 < C)
    {ν : ℕ → ProbabilityMeasure ℝ} {Q : ProbabilityMeasure ℝ}
    (hν : ∀ n, (ν n : Measure ℝ) = (iid μ).map (truncated μ C (p n) (hm n)))
    (hlim : Tendsto ν atTop (𝓝 Q)) (hQ : ¬ ∃ a : ℝ, ∀ᵐ x ∂(Q : Measure ℝ), x = a) :
    ∀ u : ℝ, 0 < (Q : Measure ℝ).real (Ioi u) := by
  have hA (n) := costScale_pos hμ (hp₀.trans_le (hp n).1) (hm n)
  choose f b hcoef hmap using fun n =>
    window_affine μ (p n) (price μ (p n)) (hm n) (cutoff C (m n)) (hA n)
  have hd := small_dimension hμ hp₀ hI hp hm ht hC
  exact (Support.lemma_5_1 (ι := fun n => WindowPath (hm n) (cutoff C (m n)))
    hμ (fun n => inv_nonneg.mpr (hA n).le) hd f b hcoef
    (fun n => (hν n).trans (hmap n)) hlim hQ).2

theorem recover_limit {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {X Y : ℕ → Ω → ℝ} {c : ℝ}
    (he : Tendsto (fun n => P {ω | X n ω ≠ Y n ω}) atTop (𝓝 0))
    (hY : TendstoInMeasure P Y atTop (fun _ => c)) :
    TendstoInMeasure P X atTop (fun _ => c) := by
  rw [tendstoInMeasure_iff_dist] at hY ⊢
  intro ε hε
  have h := he.add (hY ε hε)
  rw [zero_add] at h
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h
    (fun _ => bot_le) fun n => le_trans (measure_mono ?_) (measure_union_le _ _)
  intro ω hω
  by_cases hw : X n ω = Y n ω
  · right
    change ε ≤ dist (Y n ω) c
    rw [← hw]
    exact hω
  · exact Or.inl hw

end LPP.Growth.FreeLimit

namespace LPP.Growth
open LowerTail Shape FreeLimit

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ} {p : ℕ → ℝ} {m : ℕ → ℤ}

theorem free_limit (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hp : ∀ n, p n ∈ Icc p₀ p₁) (hm : ∀ n, 0 < m n)
    (ht : Tendsto m atTop atTop)
    (hu : ∀ u : ℝ, 0 < u → Tendsto (fun n => iid μ {ω |
      u * costScale μ (p n) (hm n) < freeScore (p n) (price μ (p n)) (hm n) ω})
      atTop (𝓝 0)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ b : ℝ, 0 ≤ b ∧
      TendstoInMeasure (iid μ) (fun n ω =>
        freeScore (p (φ n)) (price μ (p (φ n))) (hm (φ n)) ω /
          costScale μ (p (φ n)) (hm (φ n))) atTop (fun _ => -b) := by
  obtain ⟨C,c,hf⟩ := exists_farBound hμ hp₀
  let X (n : ℕ) := truncated μ C (p n) (hm n)
  have hX (n) : Measurable (X n) := measurable_truncated ..
  let ν (n : ℕ) : ProbabilityMeasure ℝ := ⟨(iid μ).map (X n),
    (Measure.isProbabilityMeasure_map_iff (hX n).aemeasurable).mpr inferInstance⟩
  have hν (n) : (ν n : Measure ℝ) = (iid μ).map (X n) := rfl
  obtain ⟨Q,φ,hφ,hlim⟩ := weak_subseq hν hX
    (fun n => integrable_truncated hμ C (p n) (hm n)) (momentBound_pos hμ hf)
    (fun n => truncated_moment hμ hf (hp n).1 (hm n))
  have hp' (n) := hp (φ n)
  have hm' (n) := hm (φ n)
  have ht' := ht.comp hφ.tendsto_atTop
  have hs := window_support hμ hp₀ hI hp' hm' ht' hf.cutoff_pos
    (fun n => hν (φ n)) hlim
  have hv (u : ℝ) (h : 0 < u) : Tendsto
      (fun n => iid μ {ω | u < X (φ n) ω}) atTop (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
      ((hu u h).comp hφ.tendsto_atTop) (fun _ => bot_le) fun n =>
        truncated_upper hμ (hp₀.trans_le (hp' n).1) (hm' n) C u
  obtain ⟨b,hb,hY⟩ := weak_point_limit (fun n => hν (φ n)) (fun n => hX (φ n))
    hlim hv hs
  refine ⟨φ,hφ,b,hb,?_⟩
  exact recover_limit (truncation_vanish hμ hf (fun n => (hp' n).1) hm' ht') hY

end LPP.Growth

