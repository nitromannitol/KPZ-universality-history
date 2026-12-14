module

public import LPP.Profile.GreenError

/-!
# Summing the positive-lift error, p. 54

Only ancestors of station zero can contribute, so the sum runs over
the stations from minus the age to zero. No independence between
different segments is used.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary

variable {s : ℕ} {x k : ℤ} {a : ℝ}

theorem liftError_zero (hx : x ∉ Finset.Icc (k - (s+1:ℕ)) k ∨
    x ∉ Finset.Icc (-(s:ℤ)) 0) (a : ℝ) (σ : State) :
    liftError s x k a σ = 0 := by
  have he : Prod.mk σ ⁻¹' liftSet s x k a = ∅ := by
    apply eq_empty_of_forall_notMem
    intro z hz
    have h : Boost s x 0 k a z.1 z.2 σ := hz.2.2
    unfold Boost at h
    obtain ⟨⟨hl,hu⟩,⟨hl',hu'⟩⟩ := h.range
    simp only [Finset.mem_Icc] at hx
    omega
  rw [liftError,he,measureReal_empty]

theorem replacedIntegral_sub (s : ℕ) (hk : 0 ≤ k) (ha : 0 ≤ a) (d : ℝ) (σ : State) :
    replacedIntegral k s a (Tk d k) σ - translateIntegral k (s+1) a (Tk d k) σ =
      ∑ x ∈ Finset.Icc (-(s:ℤ)) 0, liftError s x k a σ := by
  let S := Finset.Icc (k - (s+1:ℕ)) k
  let R := Finset.Icc (-(s:ℤ)) 0
  rw [replacedIntegral,translateIntegral,← Finset.sum_sub_distrib]
  simp_rw [replacedSegment_sub s _ hk ha d σ]
  have h₁ : ∑ x ∈ S ∩ R, liftError s x k a σ = ∑ x ∈ S, liftError s x k a σ := by
    apply Finset.sum_subset Finset.inter_subset_left
    intro x hx hx'
    exact liftError_zero (Or.inr fun h => hx' (Finset.mem_inter.mpr ⟨hx,h⟩)) a σ
  have h₂ : ∑ x ∈ S ∩ R, liftError s x k a σ = ∑ x ∈ R, liftError s x k a σ := by
    apply Finset.sum_subset Finset.inter_subset_right
    intro x hx hx'
    exact liftError_zero (Or.inl fun h => hx' (Finset.mem_inter.mpr ⟨h,hx⟩)) a σ
  exact h₁.symm.trans h₂

theorem integrable_replacedIntegral_of_translateIntegral {ν : ProbabilityMeasure State}
    (s : ℕ) (hk : 0 ≤ k) (ha : 0 ≤ a) (d : ℝ)
    (hi : Integrable (translateIntegral k (s+1) a (Tk d k)) (ν : Measure State)) :
    Integrable (replacedIntegral k s a (Tk d k)) (ν : Measure State) := by
  have h := integrable_finsetSum (Finset.Icc (-(s:ℤ)) 0)
    (fun x _ => integrable_liftError s x k a ν)
  exact (h.add hi).congr (ae_of_all _ fun σ => (sub_eq_iff_eq_add.mp
    (replacedIntegral_sub s hk ha d σ)).symm)

theorem Mtilde_sub_M_of_integrable {ν : ProbabilityMeasure State}
    (s : ℕ) (hk : 0 ≤ k) (ha : 0 ≤ a) (d : ℝ)
    (hi : Integrable (translateIntegral k (s+1) a (Tk d k)) (ν : Measure State)) :
    Mtilde ν k s a (Tk d k) - M ν k (s+1) a (Tk d k) =
      ∑ x ∈ Finset.Icc (-(s:ℤ)) 0, ∫ σ, liftError s x k a σ ∂(ν : Measure State) := by
  rw [Mtilde, M, ← integral_sub (integrable_replacedIntegral_of_translateIntegral s hk ha d hi) hi]
  simp_rw [replacedIntegral_sub s hk ha d]
  exact integral_finsetSum _ fun x _ => integrable_liftError s x k a ν

theorem lift_bound_of_integrable {ν : ProbabilityMeasure State}
    (s : ℕ) (hk : 0 ≤ k) (ha : 0 ≤ a) (d : ℝ)
    (hi : Integrable (translateIntegral k (s+1) a (Tk d k)) (ν : Measure State)) :
    Mtilde ν k s a (Tk d k) - M ν k (s+1) a (Tk d k) ≤
      ∑ x ∈ Finset.Icc (-(s:ℤ)) 0, ∫ α in (0:ℝ)..a, ∫ β in (0:ℝ)..α, boostProb ν s x k α β := by
  rw [Mtilde_sub_M_of_integrable s hk ha d hi]
  exact Finset.sum_le_sum fun x _ => liftError_mean_le s x ν ha

end LPP.Profile
