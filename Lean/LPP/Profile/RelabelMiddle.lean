module

public import LPP.Profile.RelabelBasic

/-!
# Cancellation of the middle motion, pp. 54–55

The relabeled row off the moving site contains every old noise exactly
once. Its missing site is filled with a fresh independent noise. This
invertible change of variables preserves integrability and the integral.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Profile

/-- Remove one noise and shift the part of the row to its left. -/
def removeNoise (r : ℤ) (w : Row) : Row × ℝ :=
  (fun k => if k ≤ r then w (k-1) else w k,w r)

def insertNoiseEquiv (r : ℤ) : Row × ℝ ≃ᵐ Row where
  toFun := insertNoise r
  invFun := removeNoise r
  left_inv := by
    rintro ⟨w,t⟩
    apply Prod.ext
    · funext k
      simp only [removeNoise,insertNoise,relabel]
      split_ifs <;> first | omega | simp
    · simp [removeNoise,insertNoise]
  right_inv := by
    intro w
    funext k
    simp only [insertNoise,removeNoise,relabel]
    split_ifs <;> first | omega | simp | (congr 1; omega)
  measurable_toFun := measurable_insertNoise r
  measurable_invFun := by
    refine Measurable.prodMk (Measurable.of_eval fun k => ?_) (measurable_pi_apply r)
    split <;> fun_prop

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] {r : ℤ} {T : Row → ℝ}

/-- The middle test ignores the noise at the moving station. -/
def OffSite (r : ℤ) (T : Row → ℝ) : Prop :=
  ∀ w w', (∀ k, k ≠ r → w k = w' k) → T w = T w'

theorem OffSite.insert (h : OffSite r T) (z : Row × ℝ) :
    T (insertNoise r z) = T (relabel r z.1) :=
  h _ _ fun k hk => by simp [insertNoise,hk]

theorem integral_relabel (h : OffSite r T) :
    (∫ w, T (relabel r w) ∂rowLaw μ) = ∫ w, T w ∂rowLaw μ := by
  have he := (insertNoise_preserving μ r).integral_comp
    (insertNoiseEquiv r).measurableEmbedding T
  simp_rw [h.insert] at he
  rw [integral_fun_fst (fun w => T (relabel r w)),probReal_univ,one_smul] at he
  exact he

theorem integrable_relabel_iff (h : OffSite r T) :
    Integrable (fun w => T (relabel r w)) (rowLaw μ) ↔ Integrable T (rowLaw μ) := by
  have he := (insertNoise_preserving μ r).integrable_comp_emb
    (insertNoiseEquiv r).measurableEmbedding (g := T)
  simp only [Function.comp_def,h.insert] at he
  rw [← he]
  exact (Integrable.comp_fst_iff (f := fun w => T (relabel r w)) (μ := rowLaw μ)
    (ν := μ) (NeZero.ne μ)).symm

end LPP.Profile
