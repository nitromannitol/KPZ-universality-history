module

public import LPP.Deficit.ListMoment
public import LPP.Deficit.ListEnd
public import LPP.Deficit.Clip
import Mathlib.Tactic.Positivity

/-! # A prescribed list has exponentially small probability, p. 100 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Deficit
open Layer Shape Directional LowerTail Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- The list has M+1 entries, one at each cut from s through s+MH.
Only the full H-layer subintervals need the strict mean deficit. -/
theorem list_bound (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ (ε t c C : ℝ) (H₀ : ℤ), ε ∈ Ioc (0:ℝ) 1 ∧ 0 < t ∧ 0 < c ∧ 0 < C ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ (s T : ℤ) (M : ℕ), (M:ℤ)*H ≤ T → T ≤ (M:ℤ)*H+H →
      ∀ (Z : ℝ) (I : ℕ → Finset ℤ),
      (∀ n ≤ M, ∃ y : ℝ, ∀ i ∈ I n, |(i:ℝ)-y| ≤ ε*width μ p hH) →
      (iid μ).real (listHit s T H M (Shape.slope μ p) (price μ p) Z I) ≤
        C*Real.exp (t*(Z/costScale μ p hH)-c*M) := by
  obtain ⟨a₀,ε,κ,C,H₀,_,hε,hκ,hC,hH₀,h⟩ := lemma_7_5_stations hμ hp₀ hI hα hB
  obtain ⟨t₀,ht₀,hm⟩ := moment_contraction hκ hC
  obtain ⟨b,D,hb,hD,htail⟩ := Layer.layer_tail hμ hp₀ hI
  let t := min t₀ (b/2)
  have ht : 0 < t := lt_min ht₀ (half_pos hb)
  have htb : t < b := (min_le_right ..).trans_lt (half_lt_self hb)
  have hd : 0 < b-t := sub_pos.mpr htb
  obtain ⟨hc,hmgf⟩ := hm t ⟨ht,min_le_left ..⟩
  refine ⟨ε,t,t*κ/2,1+D*t/(b-t),H₀,hε,ht,hc.1,by positivity,hH₀,?_⟩
  intro p hp H hH hh hr s T M h₁ h₂ Z I hI'
  have hp' := hp₀.trans_le hp.1
  have hw : 0 < width μ p hH := widthAt_pos hμ hp' le_rfl
  have hF := costScale_pos hμ hp' hH
  refine list_markov (a₀:=a₀) hH hF h₁ h₂ ht ?_ ?_
  · intro n hn
    obtain ⟨x,hx⟩ := hI' n hn.le
    obtain ⟨y,hy⟩ := hI' (n+1) hn
    obtain ⟨hi,hm',he,he'⟩ := h p hp hH hh hr (cutTime s H n) x y (I n) (I (n+1)) hx hy
    unfold stepClip
    rw [cutTime_succ]
    exact hmgf (iid μ) hi hm' he he'
  · obtain ⟨x,hx⟩ := hI' M le_rfl
    exact exp_endClip hb hD ht htb h₂ hw (fun i hi => (hx i hi).trans
      (mul_le_of_le_one_left (Nat.cast_nonneg _) hε.2)) (htail p hp hH)

end LPP.Deficit
