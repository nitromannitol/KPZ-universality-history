module

public import LPP.Growth.WidthRatioBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# One-sided sublevel lengths at a contact, p. 68

The deficit sublevel is a compact interval at every nonnegative level.
The two closed parts split at the selected contact, which need not be unique.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open Shape

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (p ρ σ s : ℝ)

/-- Length on the side `σ (x - ρ) ≥ 0` of the deficit sublevel. -/
def sideLength : ℝ :=
  volume.real {x | x ∈ deficitSublevel μ p s ∧ 0 ≤ σ * (x - ρ)}

/-- One-sided length divided by the level. -/
def sideRatio : ℝ := sideLength μ p ρ σ s / s

theorem sideLength_nonneg : 0 ≤ sideLength μ p ρ σ s := measureReal_nonneg

theorem sideRatio_nonneg (hs : 0 ≤ s) : 0 ≤ sideRatio μ p ρ σ s :=
  div_nonneg (sideLength_nonneg ..) hs

variable {μ p ρ σ s} {t : ℝ}

theorem side_sign (hσ : |σ| = 1) : σ = 1 ∨ σ = -1 := by
  rcases le_total 0 σ with h | h
  · exact Or.inl ((abs_of_nonneg h).symm.trans hσ)
  rw [abs_of_nonpos h] at hσ
  exact Or.inr (by linarith)

variable (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hρ : ρ ∈ contacts μ p)

include hμ hp hρ

theorem sideLength_interval (hs : 0 ≤ s) :
    ∃ a b : ℝ, ρ ∈ Icc a b ∧ deficitSublevel μ p s = Icc a b ∧
      sublevelLength μ p s = b - a ∧ sideLength μ p ρ 1 s = b - ρ ∧
        sideLength μ p ρ (-1) s = ρ - a := by
  obtain ⟨a,b,_,he,hl⟩ := deficitSublevel_interval hμ hp hs
  have hc : ρ ∈ Icc a b := he ▸ (show ρ ∈ deficitSublevel μ p s from ⟨hρ.1,hρ.2.le.trans hs⟩)
  refine ⟨a,b,hc,he,hl,?_,?_⟩
  · unfold sideLength
    refine (congrArg volume.real ?_).trans (Real.volume_real_Icc_of_le hc.2)
    ext x
    simp only [mem_ofPred_eq, he, mem_Icc, one_mul, sub_nonneg]
    exact ⟨fun h => ⟨h.2,h.1.2⟩, fun h => ⟨⟨hc.1.trans h.1,h.2⟩,h.1⟩⟩
  · unfold sideLength
    refine (congrArg volume.real ?_).trans (Real.volume_real_Icc_of_le hc.1)
    ext x
    simp only [mem_ofPred_eq, he, mem_Icc, neg_one_mul, neg_sub, sub_nonneg]
    exact ⟨fun h => ⟨h.1.1,h.2⟩, fun h => ⟨⟨h.1,h.2.trans hc.2⟩,h.2⟩⟩

theorem sideLength_add (hs : 0 ≤ s) :
    sideLength μ p ρ 1 s + sideLength μ p ρ (-1) s = sublevelLength μ p s := by
  obtain ⟨_,_,_,_,hl,h₁,h₂⟩ := sideLength_interval hμ hp hρ hs
  rw [hl,h₁,h₂]
  ring

theorem sideRatio_add (hs : 0 ≤ s) :
    sideRatio μ p ρ 1 s + sideRatio μ p ρ (-1) s = lengthRatio μ p s := by
  rw [sideRatio, sideRatio, ← add_div, sideLength_add hμ hp hρ hs, lengthRatio]

theorem sideLength_add_neg (hσ : |σ| = 1) (hs : 0 ≤ s) :
    sideLength μ p ρ σ s + sideLength μ p ρ (-σ) s = sublevelLength μ p s := by
  rcases side_sign hσ with rfl | rfl
  · exact sideLength_add hμ hp hρ hs
  rw [neg_neg, add_comm, sideLength_add hμ hp hρ hs]

theorem sideRatio_add_neg (hσ : |σ| = 1) (hs : 0 ≤ s) :
    sideRatio μ p ρ σ s + sideRatio μ p ρ (-σ) s = lengthRatio μ p s := by
  rw [sideRatio, sideRatio, ← add_div, sideLength_add_neg hμ hp hρ hσ hs, lengthRatio]

/-- A nonnegative distance along the chosen side gives a point of the
sublevel exactly up to the one-sided length, including its endpoint. -/
theorem mem_sublevel_iff_le_sideLength (hσ : |σ| = 1) (hs : 0 ≤ s) (ht : 0 ≤ t) :
    ρ + σ*t ∈ deficitSublevel μ p s ↔ t ≤ sideLength μ p ρ σ s := by
  obtain ⟨a,b,hc,he,_,h₁,h₂⟩ := sideLength_interval hμ hp hρ hs
  rw [he,mem_Icc]
  rcases side_sign hσ with rfl | rfl
  · rw [h₁,one_mul]
    constructor
    · intro h; linarith only [h.2]
    · intro h; constructor <;> linarith only [hc.1,ht,h]
  · rw [h₂,neg_one_mul]
    constructor
    · intro h; linarith only [h.1]
    · intro h; constructor <;> linarith only [hc.2,ht,h]

theorem deficit_le_iff_le_sideLength (hσ : |σ| = 1) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (hx : 0 ≤ ρ + σ*t) :
    deficit μ p (ρ + σ*t) ≤ s ↔ t ≤ sideLength μ p ρ σ s := by
  rw [← mem_sublevel_iff_le_sideLength hμ hp hρ hσ hs ht]
  exact ⟨fun h => ⟨hx,h⟩, And.right⟩

theorem sideLength_scale (hσ : |σ| = 1) (hs : 0 ≤ s) (ht : t ∈ Icc (0 : ℝ) 1) :
    t * sideLength μ p ρ σ s ≤ sideLength μ p ρ σ (t*s) := by
  let l := sideLength μ p ρ σ s
  have hl : 0 ≤ l := sideLength_nonneg ..
  have hx := (mem_sublevel_iff_le_sideLength hμ hp hρ hσ hs hl).mpr le_rfl
  apply (mem_sublevel_iff_le_sideLength hμ hp hρ hσ (mul_nonneg ht.1 hs)
    (mul_nonneg ht.1 hl)).mp
  have hn := sub_nonneg.mpr ht.2
  have hc := (deficit_convex hμ p).2 hx.1 hρ.1 ht.1 hn (add_sub_cancel ..)
  simp only [smul_eq_mul, hρ.2, mul_zero, add_zero] at hc
  rw [show ρ + σ*(t*l) = t*(ρ + σ*l) + (1-t)*ρ by ring]
  exact ⟨add_nonneg (mul_nonneg ht.1 hx.1) (mul_nonneg hn hρ.1),
    hc.trans (mul_le_mul_of_nonneg_left hx.2 ht.1)⟩

theorem sideRatio_antitoneOn (hσ : |σ| = 1) : AntitoneOn (sideRatio μ p ρ σ) (Ioi 0) := by
  intro s hs t ht hst
  have h := sideLength_scale hμ hp hρ hσ (show 0 ≤ t from ht.le)
    (show s / t ∈ Icc (0 : ℝ) 1 from ⟨div_nonneg hs.le ht.le, (div_le_one ht).mpr hst⟩)
  rw [div_mul_cancel₀ _ (ne_of_gt ht), div_mul_eq_mul_div, div_le_iff₀ ht] at h
  rw [sideRatio, sideRatio, div_le_div_iff₀ ht hs, mul_comm _ s]
  exact h

theorem sideRatio_le_lengthRatio (hσ : |σ| = 1) (hs : 0 ≤ s) :
    sideRatio μ p ρ σ s ≤ lengthRatio μ p s :=
  (le_add_of_nonneg_right (sideRatio_nonneg μ p ρ (-σ) s hs)).trans_eq
    (sideRatio_add_neg hμ hp hρ hσ hs)

/-- Because both summands are antitone, neither can vary by more than
the total length ratio. -/
theorem sideRatio_abs_sub_le (hσ : |σ| = 1) (hs : 0 < s) (ht : 0 < t) :
    |sideRatio μ p ρ σ s - sideRatio μ p ρ σ t| ≤
      |lengthRatio μ p s - lengthRatio μ p t| := by
  have h₁ := sideRatio_antitoneOn hμ hp hρ hσ
  have h₂ := sideRatio_antitoneOn hμ hp hρ (show |-σ| = 1 by rwa [abs_neg])
  have h := lengthRatio_antitoneOn hμ hp
  have ha := sideRatio_add_neg hμ hp hρ hσ hs.le
  have hb := sideRatio_add_neg hμ hp hρ hσ ht.le
  rcases le_total s t with hst | hts
  · rw [abs_of_nonneg (sub_nonneg.mpr (h₁ hs ht hst)),
      abs_of_nonneg (sub_nonneg.mpr (h hs ht hst))]
    linarith only [ha,hb,h₂ hs ht hst]
  · rw [abs_of_nonpos (sub_nonpos.mpr (h₁ ht hs hts)),
      abs_of_nonpos (sub_nonpos.mpr (h ht hs hts))]
    linarith only [ha,hb,h₂ ht hs hts]

end LPP.Growth
