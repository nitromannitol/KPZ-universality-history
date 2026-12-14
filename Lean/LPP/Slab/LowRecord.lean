module

public import LPP.Slab.RepeatCount
public import LPP.Slab.OneHeight
public import LPP.Slab.Tube
public import LPP.Slab.Stack
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Simultaneous low scores at record heights, Lemma 6.4, p. 75 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open LowerTail Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ} {H s : ℤ}

variable {R F : ℝ}

/-- Cover a lattice section of the tube in units of the shorter width. -/
private theorem section_width {d W w : ℝ} (hR : 0 < R) (hd : 0 < d)
    (hW : 1 ≤ W) (hw : d*W ≤ w) :
    (⌈2*(R*W)+1⌉₊:ℝ)+1 ≤ (2*R+3)/d*w := by
  have h₀ : 0 ≤ 2*(R*W)+1 := by have := zero_lt_one.trans_le hW; positivity
  calc
    _ ≤ (2*R+3)*W := by linarith only [hW,Nat.ceil_lt_add_one h₀]
    _ = (2*R+3)/d*(d*W) := by field_simp
    _ ≤ _ := mul_le_mul_of_nonneg_left hw (by positivity)

/-- Equation (6.9) in endpoint form. N counts the gaps between starts.
The lower bound works at every deterministic translate of the interval. -/
theorem low_at_record (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : 0 < α) (hB : 1 ≤ B) (hR : 0 < R) (hF : 0 < F) :
    ∃ (a : ℝ) (H₀ : ℤ), 0 < a ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ N : ℕ, (N:ℝ)+1 ≤ R*width μ p hH → ∀ x : Site,
        a ≤ (iid μ).real (lowStarts p (price μ p) hH N (-F*costScale μ p hH) x) := by
  obtain ⟨R',T,hR',_,htube⟩ := tube_low hμ hp₀ hI hR hF
  obtain ⟨K₀,B',c,C,β,_,hB',hc,hC,hβ,hrep⟩ := repeat_scale hμ hp₀ hI hα hB
  obtain ⟨γ,δ,M,hγ,hδ,_,hone⟩ := one_low_height hμ hp₀ hI (half_pos hα) hB'
  obtain ⟨K,hK₀,hK,hgain⟩ := repeat_separation K₀ T F hγ hc C hβ.2
  obtain ⟨d,hd,hlarge⟩ := hrep K hK₀
  obtain ⟨H₀,hH₀,hscale⟩ := hlarge M
  let Y := (2*R'+3)/d
  let τ := (1/68:ℝ)^⌈Y/δ⌉₊
  have hτ : 0 < τ := by unfold τ; positivity
  have ht : τ ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  refine ⟨(1/2)*(1/2)*τ^⌈1/d⌉₊,H₀,by positivity,hH₀,?_⟩
  intro p hp H hH hlarge hrec N hN x
  have hp' := hp₀.trans_le hp.1
  have hW : (1:ℝ) ≤ width μ p hH := by
    exact_mod_cast (show 1 ≤ width μ p hH from widthAt_pos hμ hp' le_rfl)
  obtain ⟨r,m,hm,hr,_,hrec',hlo,hhi,hw,_,hM,_,hshort,hcost⟩ :=
    hscale p hp hH hlarge hrec
  obtain ⟨h,hh,hhm,hlow⟩ := hone p hp hm hM hrec'
  obtain ⟨q,hbound,hq,hsum⟩ := repeat_count hH hh (costScale_pos hμ hp' hH)
    (zero_lt_one.trans_le hW) (Nat.cast_pos.mpr hr) hd hC hγ hc hK hgain hlo hhi
    ((Int.cast_le.mpr hhm).trans hshort) hcost
  obtain ⟨ρ,hρ⟩ := contacts_nonempty hμ hp'
  obtain ⟨hex,hrest⟩ := htube p hp ρ hρ hH
  have hm' := section_width hR' hd hW (hlo.trans (Nat.cast_le.mpr hw))
  rw [lowStarts_law hμ hp', ← lowStarts_law hμ hp' hH N _ 0]
  refine (mul_le_mul_of_nonneg_left (pow_le_pow_of_le_one hτ.le ht hbound)
    (by norm_num : (0:ℝ) ≤ (1/2)*(1/2))).trans ?_
  exact stack_probability μ hH hh hq (by positivity) (Nat.le_ceil _) hsum hτ.le
    (hex N hN) (hrest _ (by positivity) hq) (fun _ _ => hlow Y (by unfold Y; positivity) _ hm' _)

/-- Lemma 6.4 with the maximum of the free scores through H rows. -/
theorem lemma_6_4 (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : 0 < α) (hB : 1 ≤ B) (hR : 0 < R) (hF : 0 < F) :
    ∃ (a : ℝ) (H₀ : ℤ), 0 < a ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ N : ℕ, (N:ℝ)+1 ≤ R*width μ p hH →
        a ≤ (iid μ).real {ω | freeStartMax p (price μ p) hH N ω ≤ -F*costScale μ p hH} := by
  obtain ⟨a,H₀,ha,hH₀,h⟩ := low_at_record hμ hp₀ hI hα hB hR hF
  refine ⟨a,H₀,ha,hH₀,?_⟩
  intro p hp H hH hlarge hr N hN
  rw [← lowStarts_law hμ (hp₀.trans_le hp.1) hH N _ 0]
  exact h p hp hH hlarge hr N hN 0

end LPP.Slab
