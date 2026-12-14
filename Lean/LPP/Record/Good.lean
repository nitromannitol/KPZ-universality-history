module

public import LPP.Record.GoodBasic
public import LPP.Record.GoodCount
public import LPP.Record.GoodMoment
public import LPP.Record.EnvelopeZ
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! # At least half of the slabs are good in expectation, p. 81 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Record
open Stationary Directional LowerTail Shape Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p C α B D b : ℝ} {H : ℤ}

/-- In a bad slab, either the absolute score pays for the index, or the
exceptional indicator equals one at the realized entrance. -/
theorem bad_le_Z_score {hH : 0 < H} (hw : 0 < width μ p hH)
    (hA : 0 < costScale μ p hH) (hb : 1 ≤ b) (hD : 4*b ≤ D)
    (ρ : ℝ) {s : State} (hs : DirectedState μ p s) (l : ℕ) :
    b * (1 - (G μ p hH D b l).indicator (1 : State → ℝ) s) ≤
      b * Z μ p hH ρ D l (index H ρ (width μ p hH) l s) s +
        |R p (price μ p) hH l s| / costScale μ p hH := by
  have hz := mul_nonneg (zero_le_one.trans hb)
    (Z_nonneg μ p hH ρ D l (index H ρ (width μ p hH) l s) s)
  have hr := div_nonneg (abs_nonneg (R p (price μ p) hH l s)) hA.le
  by_cases hg : s ∈ G μ p hH D b l
  · rw [indicator_of_mem hg,Pi.one_apply,sub_self,mul_zero]
    exact add_nonneg hz hr
  rw [indicator_of_notMem hg,sub_zero,mul_one]
  rcases le_or_gt b (|R p (price μ p) hH l s| / costScale μ p hH) with ht|ht
  · exact ht.trans (le_add_of_nonneg_left hz)
  obtain ⟨hl,hu⟩ := abs_lt.mp ((div_lt_iff₀ hA).mp ht)
  have hd : D * costScale μ p hH ≤
      H * deficit μ p ((↑(K H (l+1) s - K H l s).toNat:ℝ)/H) := by
    rw [← Int.cast_natCast,Int.toNat_of_nonneg (sub_nonneg.mpr (K_le hs hH l))]
    exact le_of_not_ge fun he => hg ⟨he,hu.le⟩
  have he : -(D * costScale μ p hH)/4 ≤ R p (price μ p) hH l s := by
    linarith only [hl,mul_le_mul_of_nonneg_right hD hA.le]
  rw [Z_eq_one (ρ := ρ) hw hd he,mul_one]
  exact le_add_of_nonneg_right hr

/-- The constants are fixed before the height, compact label, stationary
realization, and number of slabs are chosen. -/
theorem good_sum (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hC : 0 < C) :
    ∃ D F : ℝ, 1 ≤ D ∧ 1 ≤ F ∧ ∃ H₀ : ℤ, 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ q : ℕ, (q:ℝ)/2 ≤ ∑ l ∈ Finset.range q, (ν : Measure State).real (G μ p hH D F l) := by
  obtain ⟨N,hN,hn⟩ := variation_score_bound hμ hp₀ hI hC
  obtain ⟨b,hb,hcount⟩ := entropy_count hN
  obtain ⟨D₀,hD₀,hz⟩ := uniform_Z hμ hp₀ hI hα hB b
  let D := max D₀ (4*b)
  obtain ⟨H₀,hH₀,hz'⟩ := hz D (le_max_left ..)
  refine ⟨D,b,hD₀.trans (le_max_left ..),hb,H₀,hH₀,?_⟩
  intro p hp H hH hl hrec ν hν hd hmax q
  have hp' := hp₀.trans_le hp.1
  have hw : 0 < width μ p hH := widthAt_pos hμ hp' le_rfl
  have hA := costScale_pos hμ hp' hH
  obtain ⟨ρ,hρ⟩ := contacts_nonempty hμ hp'
  obtain ⟨hi,he⟩ := hn p hp ρ hρ hν hd hmax hH q
  have hmgf := hz' p hp hH hl hrec hν ρ
  let k (s : State) (i : Fin (q+1)) := index H ρ (width μ p hH) i.val s
  let z (i : Fin q) := Z μ p hH ρ D i.val
  have hm : ∀ i j, Measurable (z i j) := fun i j => measurable_Z μ p hH ρ D i.val j
  rw [← Fin.sum_univ_eq_sum_range]
  refine hcount (ν : Measure State) z k (fun i => G μ p hH D b i.val)
    (fun i => R p (price μ p) hH i.val) _ hm
    (joint_mgf (M := 2) (by norm_num) hm (iIndepFun_Z p hH ρ D hν)
      (fun i => hmgf i.val)) (fun s => index_zero ..)
    (fun i => measurableSet_G ..) hi he ?_
  filter_upwards [hd] with s hs
  exact fun i => bad_le_Z_score hw hA hb (le_max_right ..) ρ hs i.val

end LPP.Record
