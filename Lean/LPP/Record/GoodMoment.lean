module

public import LPP.Record.GoodVariation
public import LPP.Record.EnvelopeActual
public import LPP.Record.EnvelopeY
public import LPP.Record.Loss

/-! # Joint first moment for the realized index variation and absolute scores, p. 80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Record
open Stationary Directional LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C : ℝ}

/-- The entropy argument controls the actual indices, which use all the
slabs, uniformly in the choice of a contact. -/
theorem variation_score_bound (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hC : 0 < C) :
    ∃ N : ℝ, 0 < N ∧ ∀ p ∈ Icc p₀ p₁, ∀ ρ ∈ contacts μ p,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ {H : ℤ} (hH : 0 < H) (q : ℕ),
      let k := fun (s : State) (i : Fin (q+1)) => index H ρ (width μ p hH) i.val s
      Integrable (fun s => variation (k s) +
        (∑ i : Fin q, |R p (price μ p) hH i.val s|) / costScale μ p hH) (ν : Measure State) ∧
      (∫ s, variation (k s) + (∑ i : Fin q, |R p (price μ p) hH i.val s|) /
        costScale μ p hH ∂(ν : Measure State)) ≤ N*q := by
  obtain ⟨C₀,hC₀,hloss⟩ := sum_R_loss hμ hp₀ hI hC
  obtain ⟨c,θ,M,hc,hθ,hM,hy⟩ := uniform_Y hμ hp₀ hI
  obtain ⟨N,hN,hn⟩ := entropy_loss hc hθ hM hC₀
  refine ⟨N,hN,?_⟩
  intro p hp ρ hρ ν hν hd hmax H hH q
  have hp' := hp₀.trans_le hp.1
  have hw : 0 < width μ p hH := widthAt_pos hμ hp' le_rfl
  obtain ⟨hmgf,hf⟩ := hy p hp ρ hρ hH hν
  have hl := hloss p hp hν hd hmax hH q
  simp_rw [← Fin.sum_univ_eq_sum_range] at hl
  let k (s : State) (i : Fin (q+1)) := index H ρ (width μ p hH) i.val s
  let y (i : Fin q) := Y μ p hH ρ c θ i.val
  have hm : ∀ i j, Measurable (y i j) := fun i j => measurable_Y μ p hH ρ c θ i.val j
  refine hn (ν : Measure State) (costScale_pos hμ hp' hH) y k
    (fun i => R p (price μ p) hH i.val) hm
    (fun i => Y_nonneg μ p hH ρ c θ hc hθ i.val)
    (joint_mgf (zero_le_one.trans hM) hm (iIndepFun_Y p hH ρ c θ hν)
      (fun i => hmgf i.val)) (Measurable.of_eval (fun i => measurable_index ..))
    (fun s => index_zero ..) (fun i => measurable_R ..) hl.1 hl.2 ?_
  filter_upwards [hf,hd] with s hs hs'
  exact fun i => ⟨R_le_Y hw hc hθ hs i.val,R_step_le_Y hw hc hθ hs hs' i.val⟩

end LPP.Record
