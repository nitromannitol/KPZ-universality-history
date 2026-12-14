module

public import LPP.Contact.Basic
public import LPP.Slab.NearbyBasic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Comparing a shape sublevel with a difference of contacts, (6.26), p. 85 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Nearby
open Shape Contact Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p b s : ℝ}

theorem sublevel_pos (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hs : 0 < s) :
    0 < sublevelLength μ p s :=
  (div_pos hs (LowerTail.label_pos hμ hp)).trans_le (sublevelLength_lower hμ hp hs.le)

/-- The correction to the supporting plane at a nearby contact is at
most half the sum of its deficit and the target level. -/
theorem contact_mem_sublevel (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hb : (∫ x, x ∂μ) < b) (hs : 0 < s)
    (hr : |b-p| ≤ s/(2*sublevelLength μ p s)) :
    ρ μ b ∈ deficitSublevel μ p s := by
  have hx := ρ_mem hμ hp
  have hy := ρ_mem hμ hb
  have hD := sublevel_pos hμ hp hs
  have hd := Slab.contact_distance hμ hp hx hs hy.1
  have ht : deficit μ p (ρ μ b) ≤ |b-p| * |ρ μ b - ρ μ p| := by
    rw [deficit_at_old_contact hy hx]
    refine (sub_le_self _ (deficit_nonneg hμ hb hx.1)).trans ((le_abs_self _).trans_eq ?_)
    rw [abs_mul,abs_sub_comm (ρ μ p)]
  have hf := ht.trans (mul_le_mul hr hd (abs_nonneg _) (by positivity))
  have he : s / (2*sublevelLength μ p s) * lengthRatio μ p s = 1/2 := by
    unfold lengthRatio
    field_simp
  rw [← mul_assoc,he] at hf
  exact ⟨hy.1,by linarith only [hf]⟩

/-- The smaller label interval lies in the prescribed sublevel after
mapping both endpoints to their contacts. -/
theorem sublevel_small_radius (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hs : 0 < s)
    (hleft : (∫ x, x ∂μ) < p - s/(2*sublevelLength μ p s)) :
    ρ μ (p - s/(2*sublevelLength μ p s)) - ρ μ (p + s/(2*sublevelLength μ p s)) ≤
      sublevelLength μ p s := by
  let r := s/(2*sublevelLength μ p s)
  have hr : 0 < r := div_pos hs (mul_pos zero_lt_two (sublevel_pos hμ hp hs))
  have hright := hp.trans (lt_add_of_pos_right _ hr)
  exact sub_le_sublevelLength hμ hp
    (contact_mem_sublevel hμ hp hright hs (by rw [add_sub_cancel_left,abs_of_pos hr]))
    (contact_mem_sublevel hμ hp hleft hs
      (by change |p-r-p| ≤ r; rw [sub_right_comm,sub_self,zero_sub,abs_neg,abs_of_pos hr]))

/-- Each end of the sublevel lies within s/r of the interval of contacts.
Taking r = 4s/D in fact recovers at least half of the sublevel length. -/
theorem sublevel_large_radius_half (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hs : 0 < s)
    (hleft : (∫ x, x ∂μ) < p - 4*s/sublevelLength μ p s) :
    sublevelLength μ p s / 2 ≤
      ρ μ (p - 4*s/sublevelLength μ p s) - ρ μ (p + 4*s/sublevelLength μ p s) := by
  let D := sublevelLength μ p s
  let r := 4*s/D
  have hD : 0 < D := sublevel_pos hμ hp hs
  have hr : 0 < r := by unfold r; positivity
  have he : r*D = 4*s := div_mul_cancel₀ _ hD.ne'
  obtain ⟨u,v,huv,hi,heq⟩ := deficitSublevel_interval hμ hp hs.le
  have hu : u ∈ deficitSublevel μ p s := hi.symm ▸ left_mem_Icc.mpr huv
  have hv : v ∈ deficitSublevel μ p s := hi.symm ▸ right_mem_Icc.mpr huv
  have hright := hp.trans (lt_add_of_pos_right _ hr)
  have hx := ρ_mem hμ hright
  have hy : ρ μ (p-r) ∈ contacts μ (p-r) := ρ_mem hμ hleft
  have hl : r * (ρ μ (p+r) - u) ≤ s := by
    linarith only [deficit_label_change hx p u,deficit_nonneg hμ hright hu.1,
      deficit_nonneg hμ hp hx.1,hu.2]
  have hh : r * (v - ρ μ (p-r)) ≤ s := by
    linarith only [deficit_label_change hy p v,deficit_nonneg hμ hleft hv.1,
      deficit_nonneg hμ hp hy.1,hv.2]
  change D/2 ≤ ρ μ (p-r) - ρ μ (p+r)
  apply le_of_mul_le_mul_left _ hr
  change D = v-u at heq
  linarith only [he,hl,hh,congrArg (r * ·) heq]

theorem sublevel_large_radius (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hs : 0 < s)
    (hleft : (∫ x, x ∂μ) < p - 4*s/sublevelLength μ p s) :
    sublevelLength μ p s / 4 ≤
      ρ μ (p - 4*s/sublevelLength μ p s) - ρ μ (p + 4*s/sublevelLength μ p s) :=
  le_trans (by linarith only [sublevel_pos hμ hp hs]) (sublevel_large_radius_half hμ hp hs hleft)

end LPP.Nearby
