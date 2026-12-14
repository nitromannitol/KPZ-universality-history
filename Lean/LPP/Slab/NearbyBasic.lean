module

public import LPP.Growth.ReachBasic
public import LPP.Growth.LabelScore
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The deficit at nearby labels, Lemma 6.1, p. 71

Contract the sublevel at the larger of s and the deficit to control
the distance from a contact. Evaluating the affine change at a contact
of the new label then controls the change at the old contact.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Growth LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {b p x ρ s : ℝ}

theorem contact_distance (hμ : ConditionB μ) (hb : (∫ x, x ∂μ) < b)
    (hρ : ρ ∈ contacts μ b) (hs : 0 < s) (hx : 0 ≤ x) :
    |x-ρ| ≤ lengthRatio μ b s * (s + deficit μ b x) := by
  let t := max s (deficit μ b x)
  have hst : s ≤ t := le_max_left ..
  have ht := hs.trans_le hst
  have hr : ρ ∈ deficitSublevel μ b t := ⟨hρ.1,hρ.2.le.trans ht.le⟩
  have htx : x ∈ deficitSublevel μ b t := ⟨hx,le_max_right ..⟩
  have he : |x-ρ| ≤ sublevelLength μ b t :=
    abs_le.mpr ⟨neg_le.mp (by rw [neg_sub]; exact sub_le_sublevelLength hμ hb htx hr),
      sub_le_sublevelLength hμ hb hr htx⟩
  have h := lengthRatio_antitoneOn hμ hb hs ht hst
  have hl : sublevelLength μ b t ≤ lengthRatio μ b s * t := (div_le_iff₀ ht).mp h
  refine he.trans (hl.trans (mul_le_mul_of_nonneg_left ?_ (lengthRatio_pos hμ hb hs).le))
  exact max_le (le_add_of_nonneg_right (deficit_nonneg hμ hb hx)) (le_add_of_nonneg_left hs.le)

theorem nearby_deficit (hμ : ConditionB μ) (hb : (∫ x, x ∂μ) < b)
    (hp : (∫ x, x ∂μ) < p) (hs : 0 < s)
    (hd : |p-b| * lengthRatio μ b s ≤ 1/32) (hx : 0 ≤ x) :
    |deficit μ p x - deficit μ b x| ≤ (s + deficit μ b x)/16 := by
  obtain ⟨r,hr⟩ := contacts_nonempty hμ hb
  obtain ⟨t,ht⟩ := contacts_nonempty hμ hp
  have h (y : ℝ) (hy : 0 ≤ y) :
      |(b-p)*(y-r)| ≤ 1/32 * (s + deficit μ b y) := by
    rw [abs_mul,abs_sub_comm b]
    refine (mul_le_mul_of_nonneg_left
      (contact_distance hμ hb hr hs hy) (abs_nonneg _)).trans ?_
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right hd (add_nonneg hs.le (deficit_nonneg hμ hb hy))
  have hrt : deficit μ p r ≤ s/32 := by
    rw [deficit_at_old_contact hr ht]
    linarith only [(abs_le.mp (h t ht.1)).2, deficit_nonneg hμ hb ht.1]
  rw [deficit_label_change hr p x,abs_le]
  constructor <;> linarith only [abs_le.mp (h x hx), hrt, deficit_nonneg hμ hp hr.1,
    deficit_nonneg hμ hb hx,hs]

end LPP.Slab
