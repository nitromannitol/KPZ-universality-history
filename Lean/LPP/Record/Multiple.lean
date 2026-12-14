module

public import LPP.Record.BesselSum
public import LPP.Record.Good
public import LPP.Record.TestOrthogonal
public import LPP.Record.Variance
public import LPP.Record.GrowthBasic
public import LPP.Slab.High

/-! # Variance comparison at a multiple of a record height, pp. 81–82 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Record
open Stationary Directional LowerTail Shape Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p C D F α B c R ρ V : ℝ}
    {H : ℤ} {q : ℕ}

/-- At a given record height, compare the upper variance bound with
the contributions of the tube tests in all q slabs. -/
theorem multiple_bound (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (r : SampleLaw μ p C)
    (hH : 0 < H) (hq : 0 < q) (hT : 0 < (q:ℤ)*H) (hc : 0 < c) (hR : 0 < R) (hV : 0 < V)
    (hvar : let P := (iid μ).prod (iid μ)
      (∀ i : ℤ, MemLp (r.difference hT i) 2 P) ∧
      ∀ M : ℕ, (∫ w, (∑ i ∈ Finset.range M, r.difference hT i w)^2 ∂P) ≤
        M * (V * width μ p hT))
    (hgood : (q:ℝ)/2 ≤ ∑ l ∈ Finset.range q, (r.ν : Measure State).real (G μ p hH D F l))
    (gain : ∀ i : ℤ, ∀ l < q, ∀ z : ℤ,
      (c * costScale μ p hH / costScale μ p hT) *
        (r.ν : Measure State).real {s | s ∈ G μ p hH D F l ∧
          K H l s ∈ Ico (z-i) (z-i+width μ p hH)} ≤
      ∫ w, r.difference hT i w * twinTest μ p hH D (F+1) ρ R l z w ∂(iid μ).prod (iid μ)) :
    (q:ℝ) * (width μ p hH:ℝ) * costScale μ p hH ^ 2 ≤
      (32*(2*R+2)*V/c^2) * (width μ p hT:ℝ) * costScale μ p hT ^ 2 := by
  have hw : 0 < width μ p hH := widthAt_pos hμ hp le_rfl
  have hA := costScale_pos hμ hp hH
  have hV' := costScale_pos hμ hp hT
  refine bessel_scale hw hV' hc hV.le (testSpacing_le hR.le hw) ?_
  exact bessel_sum (Z := twinTest μ p hH D (F+1) ρ R) (K := K H)
    hq hw (testSpacing_pos ..) (div_pos (mul_pos hc hA) hV')
    hvar.1 (fun M _ => hvar.2 M)
    (fun _ _ _ => ⟨memLp_twinTest ..,integral_twinTest_sq_le ..⟩)
    (fun _ _ _ _ _ _ h => twinTest_orthogonal μ p hH D (F+1) ρ R h)
    (fun _ _ => ⟨measurableSet_G ..,measurable_K ..⟩) hgood gain

/-- Integrability required to compare score means under a change of
weights on a finite tube. -/
theorem SampleLaw.score_integrable (r : SampleLaw μ p C) {T : ℤ} (hT : 0 < T) (i : ℤ)
    (hi : Integrable (fun ω => (r.score hT i ω)^4) (iid μ)) :
    Integrable (r.score hT i) (iid μ) := by
  refine ((integrable_const (1:ℝ)).add hi).mono'
    (r.measurable_score hT i).aestronglyMeasurable (ae_of_all _ fun ω => ?_)
  rw [Real.norm_eq_abs]
  change |r.score hT i ω| ≤ 1 + r.score hT i ω ^ 4
  rw [← Even.pow_abs (by decide : Even 4)]
  rcases le_total |r.score hT i ω| 1 with h|h
  · exact h.trans (le_add_of_nonneg_right (by positivity))
  exact (le_self_pow₀ h (by decide : 4 ≠ 0)).trans (le_add_of_nonneg_left zero_le_one)

/-- Uniform variance comparison. The remaining input is the gain from
conditioning the weights of one tube on the high-connection event. -/
theorem multiple_growth_of_gain (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (gain : ∀ {C p D F ρ R c : ℝ} {H : ℤ} {q : ℕ}, (∫ x, x ∂μ) < p →
      ∀ (r : SampleLaw μ p C) (hH : 0 < H), 0 < q → ∀ hT : 0 < (q:ℤ)*H,
      0 < c → (∀ i, Integrable (r.score hT i) (iid μ)) →
      (∀ z, c ≤ (iid μ).real (highTube μ p hH D (F+1) z ρ R)) →
      ∀ i : ℤ, ∀ l < q, ∀ z : ℤ,
        (c * costScale μ p hH / costScale μ p hT) *
          (r.ν : Measure State).real {s | s ∈ G μ p hH D F l ∧
            K H l s ∈ Ico (z-i) (z-i+width μ p hH)} ≤
        ∫ w, r.difference hT i w * twinTest μ p hH D (F+1) ρ R l z w ∂(iid μ).prod (iid μ)) :
    MultipleGrowth μ p₀ p₁ α B := by
  obtain ⟨C,hC,hs⟩ := sample_laws hμ hp₀ hI
  obtain ⟨V,hV,hvar⟩ := sum_variance hμ hp₀ hI hC
  obtain ⟨_,_,hm⟩ := score_fourth hμ hp₀ hI hC
  obtain ⟨D,F,hD,hF,H₁,hH₁,hg⟩ := good_sum hμ hp₀ hI hα hB hC
  obtain ⟨c,R,H₂,hc,hR,_,hh⟩ :=
    lemma_6_6 hμ hp₀ hI hα hB hD (hF.trans (le_add_of_nonneg_right zero_le_one))
  refine ⟨32*(2*R+2)*V/c^2,max H₁ H₂,by positivity,hH₁.trans_le (le_max_left ..),?_⟩
  intro p hp H hH hlarge hrec q hq hT
  have hp' := hp₀.trans_le hp.1
  obtain ⟨r⟩ := hs p hp
  obtain ⟨ρ,hρ⟩ := contacts_nonempty hμ hp'
  obtain ⟨hl,hu⟩ := max_le_iff.mp hlarge
  have hi (i) := r.score_integrable hT i (hm p hp r hT i).1
  have ht (z) := ((hh p hp hH hu hrec).2 ρ hρ z).1
  exact multiple_bound hμ hp' r hH hq hT hc hR hV (hvar p hp r hT)
    (hg p hp hH hl hrec r.law r.directed r.bound q)
    (gain hp' r hH hq hT hc hi ht)

end LPP.Record
