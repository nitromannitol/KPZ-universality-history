module

public import LPP.Profile.EndpointMass
public import LPP.Profile.TwoSiteIntegral

/-! # Bounded signed tests on the age components of (4.6) -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Profile
open Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (s : ℕ) (x i j : ℤ) {T : Row → ℝ} {C : ℝ}

def markedTrial (s : ℕ) (x : ℤ) (t : Trial) : Row := result (tag s x t)

theorem measurable_markedTrial : Measurable (markedTrial s x) :=
  measurable_result.comp (measurable_tag s x)

def pieceTest (s : ℕ) (x i j : ℤ) (μ : Measure ℝ) [IsProbabilityMeasure μ] (T : Row → ℝ)
    (t : Trial) : ℝ :=
  (pairEvent s x i j).indicator
    (fun z => KF μ z.1.1 z.1.2 * T (markedTrial s x z)) t

theorem integrable_pieceTest (hμ : ConditionB μ) (hm : Measurable T) (hb : ∀ r, |T r| ≤ C) :
    Integrable (pieceTest s x i j μ T) (trialLaw ν) := by
  have hk : Measurable (fun t : Trial => KF μ t.1.1 t.1.2) :=
    (KF_continuous hμ).measurable.comp measurable_fst
  refine (Integrable.of_bound (hk.mul (hm.comp (measurable_markedTrial s x))).aestronglyMeasurable
    C (ae_of_all _ fun t => ?_)).indicator (measurableSet_pairEvent ..)
  rw [Pi.mul_apply, Real.norm_eq_abs, abs_mul, abs_of_nonneg (KF_nonneg ..)]
  exact (mul_le_of_le_one_left (abs_nonneg _) (KF_le_one ..)).trans (hb _)

theorem pieceTest_integral (hμ : ConditionB μ) (T : Row → ℝ) :
    (∫ t, pieceTest s x i j μ T t ∂trialLaw ν) =
      ∫ t, T (markedTrial s x t) ∂piece μ ν i j s x := by
  unfold pieceTest
  rw [integral_indicator (measurableSet_pairEvent ..), integral_piece ν hμ]

def signedPiece (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (s : ℕ) (x i j : ℤ) (T : Row → ℝ) :=
  ∫ t, T (markedTrial s x t) ∂piece μ ν i j s x

def signedAge (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (s : ℕ) (i j : ℤ) (T : Row → ℝ) :=
  ∫ r, T (result r) ∂ageLaw μ ν i j s

theorem signedAge_eq (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hm : Measurable T) (hb : ∀ r, |T r| ≤ C) :
    signedAge μ ν s i j T =
      ∑ x ∈ Finset.Icc (i-s) i, signedPiece μ ν s x i j T := by
  have hf : Measurable (fun r => T (result r)) := hm.comp measurable_result
  have hi (x : ℤ) (_ : x ∈ Finset.Icc (i-s) i) :
      Integrable (fun r => T (result r)) ((piece μ ν i j s x).map (tag s x)) :=
    Integrable.of_bound hf.aestronglyMeasurable C
      (ae_of_all _ fun r => by simpa only [Real.norm_eq_abs] using hb (result r))
  rw [signedAge,ageLaw,integral_finsetSum_measure hi]
  exact Finset.sum_congr rfl fun x _ =>
    integral_map_of_stronglyMeasurable (measurable_tag s x) hf.stronglyMeasurable

/-- The cone of either of the two outputs, enlarged by one site, contains
every contributing station. -/
theorem signedAge_cone (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hm : Measurable T) (hb : ∀ r, |T r| ≤ C) {k : ℤ} (hk : k = i ∨ k = j) :
    (∑ x ∈ Finset.Icc (k-(s+1:ℕ)) k, signedPiece μ ν s x i j T) =
      signedAge μ ν s i j T := by
  let S := Finset.Icc (k-(s+1:ℕ)) k
  let R := Finset.Icc (i-s) i
  let f (x : ℤ) := signedPiece μ ν s x i j T
  rw [signedAge_eq ν s i j μ hm hb]
  have he : ∑ x ∈ S ∩ R, f x = ∑ x ∈ S, f x := by
    apply Finset.sum_subset Finset.inter_subset_left
    intro x hx hn
    have hh : x ∉ R := fun h => hn (Finset.mem_inter.mpr ⟨hx,h⟩)
    have ho : x ∉ Icc (i-s) i := by simpa [R] using hh
    simp [f, signedPiece, piece_eq_zero μ ν i j s x (Or.inl ho)]
  refine he.symm.trans ?_
  apply Finset.sum_subset Finset.inter_subset_right
  intro x hx hn
  have hh : x ∉ S := fun h => hn (Finset.mem_inter.mpr ⟨h,hx⟩)
  simp only [R,S,Finset.mem_Icc] at hh hx
  have ho : x+1 ∉ Icc (j-s) j := by rw [mem_Icc]; omega
  simp [f, signedPiece, piece_eq_zero μ ν i j s x (Or.inr (Or.inl ho))]

end LPP.Profile
