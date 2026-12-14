module

public import LPP.Layer.StationaryRound
public import LPP.Slab.Entrance
public import LPP.Slab.Layer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

/-! # Tails for the two pieces of a stationary increment, p. 89 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape Stationary Directional Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ C p q t y : ℝ} {ν : ProbabilityMeasure State} {a b z : Site}

/-- Translation invariance of the centered increment in reversed sites. -/
private theorem centered_prob (hν : RecoveringLaw (iidLaw μ) ν)
    (p q t : ℝ) (a b : Site) :
    (ν:Measure State).real {s | t < |centered p q (-b) (-a) s|} =
    (ν:Measure State).real {s | t < |centered p q 0 (b-a) s|} := by
  have hm : MeasurableSet {s | t < |centered p q 0 (b-a) s|} :=
    measurableSet_lt measurable_const (by
      simpa only [Real.norm_eq_abs] using (measurable_centered p q 0 (b-a)).norm)
  rw [← (hν.preserving (-b)).measureReal_preimage hm.nullMeasurableSet]
  simp only [Set.preimage_ofPred_eq,centered_shift,zero_add,
    show b - a + -b = -a by abel]

private theorem same_layer_Z (p q : ℝ) (s : State) (hz : layer b = layer z)
    (l : ℤ) (hl : z.1 - b.1 = l) :
    centered p q (-z) (-b) s = Profile.Z (p-q) l (shift (-b) s) := by
  have he : -(site l 0) + -b = -z := by
    unfold layer at hz
    ext <;> simp only [site,Prod.fst_add,Prod.snd_add,Prod.fst_neg,Prod.snd_neg] <;> omega
  have hz' : z.2 - b.2 = -l := by unfold layer at hz; omega
  have h₁ : ((-b - -z).1:ℝ) = l := by
    rw [neg_sub_neg,Prod.fst_sub,hl]
  have h₂ : ((-b - -z).2:ℝ) = -(l:ℝ) := by
    rw [neg_sub_neg,Prod.snd_sub,hz',Int.cast_neg]
  rw [Profile.Z,Profile.pinned_layer_zero,Profile.H,shift_increment,he,zero_add,
    centered,h₁,h₂]
  ring

private theorem same_layer_prob_le (hν : RecoveringLaw (iidLaw μ) ν)
    (p q t : ℝ) (hz : layer b = layer z) :
    (ν:Measure State).real {s | t < |centered p q (-z) (-b) s|} ≤
    (ν:Measure State).real {s | t < |Profile.Z (p-q) (|z.1-b.1|) s|} := by
  let l := |z.1-b.1|
  have hm : MeasurableSet {s | t < |Profile.Z (p-q) l s|} :=
    measurableSet_lt measurable_const (by
      simpa only [Real.norm_eq_abs] using (Profile.measurable_Z (p-q) l).norm)
  rcases le_total b.1 z.1 with h | h
  · rw [← (hν.preserving (-b)).measureReal_preimage hm.nullMeasurableSet]
    exact measureReal_mono (fun s hs => by
      change t < |Profile.Z (p-q) l (shift (-b) s)|
      rw [← same_layer_Z p q s hz l (abs_of_nonneg (sub_nonneg.mpr h)).symm]
      exact hs)
  · rw [← (hν.preserving (-z)).measureReal_preimage hm.nullMeasurableSet]
    exact measureReal_mono (fun s hs => by
      change t < |Profile.Z (p-q) l (shift (-z) s)|
      have he : b.1 - z.1 = l := by
        rw [show l = |z.1-b.1| from rfl,abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr h)]
      rw [← same_layer_Z p q s hz.symm l he,centered_swap,abs_neg]
      exact hs)

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) (hC : 0 < C)
include hμ hp₀ hI hC

private theorem along_tail :
    ∃ D c χ : ℝ, 0 < D ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ {a z : Site}, layer a ≤ layer z →
      let b := along (fraction (Contact.ρ μ p)) a z
      ∀ {V : ℝ}, 0 ≤ V → (∀ h : 0 < b.2-a.2, costScale μ p h ≤ V) →
      ∀ y : ℝ, 1 ≤ y →
        (ν:Measure State).real {s | y*V < |centered p (price μ p) (-b) (-a) s|} ≤
          D * Real.exp (-c*y^χ) := by
  obtain ⟨B,hB,hb⟩ := contacts_bounded hμ hp₀
  obtain ⟨D,c,χ,hD,hc,hχ,ht⟩ := localization hμ hp₀ hI hC (B+1)
  refine ⟨D,c,χ,hD,hc,hχ,?_⟩
  intro p hp ν hν hs hmax a z haz b V hV hbound y hy
  have hy' := zero_le_one.trans hy
  rcases haz.eq_or_lt with he | he
  · have hb : b = a := along_same _ he
    rw [hb]
    simp only [centered_self,abs_zero,not_lt.mpr (mul_nonneg hy' hV),ofPred_false,
      measureReal_empty]
    positivity
  have hp' := hp₀.trans_le hp.1
  have hρ := Contact.ρ_pos hμ hp'
  have hmem := Contact.ρ_mem hμ hp'
  have hm : 0 < b.2-a.2 := sub_pos.mpr (along_vertical (fraction_mem hρ) he).1
  have hw : 1 ≤ (width μ p hm:ℝ) := by
    exact_mod_cast widthAt_pos hμ hp' (hm := hm) le_rfl
  have hres : |((b.1-a.1:ℤ):ℝ) - Contact.ρ μ p*(b.2-a.2:ℤ)| ≤
      (B+1)*width μ p hm :=
    (along_residual hρ a z).trans ((add_le_add ((hb p hp.1 hmem).2) le_rfl).trans
      (le_mul_of_one_le_right (by positivity) hw))
  rw [centered_prob hν]
  refine le_trans (measureReal_mono ?_)
    (ht p hp hν hs hmax hm _ hmem (b.1-a.1) hres y hy)
  intro s hbad hl
  exact not_lt_of_ge (((div_le_iff₀ (costScale_pos hμ hp' hm)).mp hl.1).trans
    (mul_le_mul_of_nonneg_left (hbound hm) hy')) hbad


/-- Split into motion along the rounded characteristic and on the
terminal layer. A vanishing leg needs no scale, even for coincident sites. -/
theorem stationary_increments :
    ∃ D c χ : ℝ, 0 < D ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ {a z : Site}, layer a ≤ layer z →
      let b := along (fraction (Contact.ρ μ p)) a z
      let l := |z.1-b.1|
      ∀ {V : ℝ}, 0 ≤ V → (∀ h : 0 < b.2-a.2, costScale μ p h ≤ V) →
      (0 < l → Λ μ p l ≤ V) → ∀ y : ℝ, 1 ≤ y →
        (ν:Measure State).real {s | 2*y*V < |centered p (price μ p) (-z) (-a) s|} ≤
          D * Real.exp (-c*y^χ) := by
  obtain ⟨D,c,χ,hD,hc,hχ,ht⟩ := along_tail hμ hp₀ hI hC
  obtain ⟨E,d,ξ,hE,hd,hξ,hl⟩ := layer_tail hμ hp₀ hI hC
  have hc' := lt_min hc hd
  refine ⟨D+E,min c d,min χ ξ,by positivity,hc',lt_min hχ hξ,?_⟩
  intro p hp ν hν hs hmax a z haz b l V hV hv hw y hy
  have hy' := zero_le_one.trans hy
  have h₁ := (ht p hp hν hs hmax haz hV hv y hy).trans
    (mul_le_mul_of_nonneg_left (exp_power_mono hc'.le (min_le_left ..) (min_le_left χ ξ) hy) hD.le)
  have h₂ : (ν:Measure State).real
      {s | y*V < |centered p (price μ p) (-z) (-b) s|} ≤
      E * Real.exp (-min c d*y^(min χ ξ)) := by
    refine (same_layer_prob_le hν _ _ _ (show layer b = layer z from layer_along ..)).trans ?_
    rcases (abs_nonneg (z.1-b.1)).eq_or_lt with he | he
    · simp only [← he,Profile.Z_zero,abs_zero,not_lt.mpr (mul_nonneg hy' hV),ofPred_false,
        measureReal_empty]
      positivity
    refine le_trans (measureReal_mono ?_) ((hl p hp hν hs hmax l he y hy').trans
      (mul_le_mul_of_nonneg_left (exp_power_mono hc'.le (min_le_right ..)
        (min_le_right χ ξ) hy) hE.le))
    intro s h
    exact (mul_le_mul_of_nonneg_left (hw he) hy').trans_lt h
  rw [add_mul]
  refine le_trans (measureReal_mono ?_)
    ((measureReal_union_le _ _).trans (add_le_add h₁ h₂))
  intro s hbad
  by_contra h
  simp only [mem_union,mem_ofPred,not_or,not_lt] at h
  rw [mem_ofPred,← centered_add _ _ _ _ (-b)] at hbad
  exact hbad.not_ge ((abs_add_le _ _).trans
    ((add_le_add h.2 h.1).trans_eq (by ring)))

end LPP.Layer
