module

public import LPP.Profile.AffineConeBasic

/-! # Disjoint backward cones give independent translated tests, p. 58 -/

@[expose] public section
noncomputable section
open MeasureTheory Set ProbabilityTheory
open scoped Classical

namespace LPP.Profile
open Stationary

variable {ι : Type*} {T : (ι → ℝ) → ℝ}

/-- Extend the observed cone with zeros at all other stations and times. -/
private def coneRows (m : ℕ) (i : ι → ℤ) (r : ℤ) (w : affineCone m i r → ℝ)
    (n : ℕ) (k : ℤ) : ℝ :=
  if h : -(site k (-(m:ℤ)+n+1)) ∈ affineCone m i r then w ⟨_,h⟩ else 0

private theorem measurable_coneRows (m : ℕ) (i : ι → ℤ) (r : ℤ) :
    Measurable (coneRows m i r) := by
  refine Measurable.of_eval fun n => Measurable.of_eval fun k => ?_
  unfold coneRows
  split
  · exact measurable_pi_apply _
  · exact measurable_const

/-- Measurable factorization through the coordinates inside the cones. -/
theorem affineTest_factors (d : ℝ) (m : ℕ) (i : ι → ℤ) (hT : Measurable T) (r : ℤ) :
    ∃ F : (affineCone m i r → ℝ) → ℝ, Measurable F ∧
      affineTest d m i T r = F ∘ (fun σ x => weights σ x.val) := by
  let h := fun z : ℤ => d*z
  let F (w : affineCone m i r → ℝ) := T (fun l => Qs (coneRows m i r w) m h (i l+r))
  refine ⟨F, ?_, ?_⟩
  · have hq : Measurable (fun w => Qs (coneRows m i r w) m h) :=
      measurable_Qs_comp (measurable_coneRows m i r) measurable_const m
    exact hT.comp (Measurable.of_eval fun l => (measurable_pi_apply (i l+r)).comp hq)
  · funext σ
    apply congrArg T
    funext l
    refine (Qs_ancestor_congr ?_ (Set.eqOn_refl ..)).1
    intro n hn k hk
    have he : -(site k (-(m:ℤ)+n+1)) ∈ affineCone m i r := ⟨l,n,hn,k,hk,rfl⟩
    rw [coneRows, dite_eq_left he]
    rfl

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {i : ι → ℤ} {b r s : ℤ}

/-- No invariance of the test under height shifts is needed here. -/
theorem indep_affineTest_of_disjoint (hν : RecoveringLaw (iidLaw μ) ν)
    (d : ℝ) (m : ℕ) (hT : Measurable T)
    (hd : Disjoint (affineCone m i r) (affineCone m i s)) :
    IndepFun (affineTest d m i T r) (affineTest d m i T s) (ν : Measure State) := by
  obtain ⟨F,hF,he⟩ := affineTest_factors d m i hT r
  obtain ⟨G,hG,hf⟩ := affineTest_factors d m i hT s
  rw [he, hf]
  exact ((weights_independent hν).indepFun_set _ _ hd
    (fun x => (measurable_pi_apply x).comp continuous_weights.measurable)).comp hF hG

theorem indep_affineTest_of_diam (hν : RecoveringLaw (iidLaw μ) ν)
    (d : ℝ) (m : ℕ) (hT : Measurable T)
    (hi : ∀ l k, |i l - i k| ≤ b) (hrs : (m:ℤ) + b < |r-s|) :
    IndepFun (affineTest d m i T r) (affineTest d m i T s) (ν : Measure State) :=
  indep_affineTest_of_disjoint hν d m hT (affineCone_disjoint_of_diam m hi hrs)

theorem indep_affineTest (hν : RecoveringLaw (iidLaw μ) ν)
    (d : ℝ) (m : ℕ) (hT : Measurable T)
    (hi : ∀ l, |i l| ≤ b) (hrs : (m:ℤ) + 2*b < |r-s|) :
    IndepFun (affineTest d m i T r) (affineTest d m i T s) (ν : Measure State) :=
  indep_affineTest_of_disjoint hν d m hT (affineCone_disjoint m hi hrs)

end LPP.Profile
