module

public import LPP.BarrierLength.Test
public import LPP.BarrierTail.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Reduction of the infinite-line comparison to a finite, shifted test, pp. 166–168 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

theorem abs_star (hp : 0 < rho δ) (hp' : rho δ ≤ 1) : |star δ| ≤ 3*r0 δ := by
  have hr : 0 ≤ r0 δ := sq_nonneg _
  unfold star
  rw [abs_le]
  constructor
  · linarith only [mul_le_of_le_one_right hr (show rho δ^2 ≤ 1 from pow_le_one₀ hp.le hp')]
  · linarith only [hr,mul_nonneg hr (sq_nonneg (rho δ))]

theorem typical_bound (hW : IsBrownian W) (hP : Admissible W P) (hQ : Admissible W Q)
    (hν : T2 ν) (hτ : T2 τ) (hA : T2 A) (h₁ : T3 ν) (h₂ : T3 τ) (h₃ : T3 A)
    (ht : 0 < t) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ u ∈ Icc 0 t, ∀ v ∈ Icc 0 t,
      (law W P Q ν τ A).real {z | ¬Typical u v δ z} ≤ δ^8 := by
  filter_upwards [radius_eventually,scale_eventually,sound_bound hW hP hQ hν hτ h₁ h₂ h₃ ht,
    stable_bound hW hA,agree hW hν hτ hA hP hQ ht 10,cut hW hν hτ hA hP hQ ht 10,
    eventually_nhdsWithin_of_eventually_nhds (gt_mem_nhds (by norm_num : (0:ℝ) < 1/5))]
    with δ hd hs hsound hstable hagree hcut hδ
  intro u hu v hv
  obtain ⟨hd,hd',_,hp,hp',_⟩ := hd
  have h₄ := hagree u hu v hv
  have h₅ := hcut u hu v hv _ (abs_star hp hp')
  norm_num at h₄ h₅
  have h₃ : (law W P Q ν τ A).real {z | ¬Stable δ z.2} ≤ δ^10 :=
    (real_preimage_le measurePreserving_snd {w | ¬Stable δ w}).trans hstable
  have he : {z | ¬Typical u v δ z} ⊆ {z | ¬Sound u v δ (4*r0 δ*rho δ^2) (eta δ) z} ∪
      ({z | ¬Sound u v δ (δ^10) (δ^3) z} ∪ ({z | ¬Stable δ z.2} ∪ ({z | ¬Agrees u v δ z} ∪
        {z | δ⁻¹ < W0 u v δ z + |B z.2 (star δ)|}))) := by
    intro z hz
    by_contra he
    simp only [mem_union,mem_ofPred_eq,not_or,not_not,not_lt] at he
    exact hz ⟨he.1,he.2.1,he.2.2.1,he.2.2.2.1,he.2.2.2.2⟩
  refine (measureReal_mono he (measure_ne_top _ _)).trans ((measureReal_union_le ..).trans
    ((add_le_add (hsound hu.2 hv.2 hs.1) ((measureReal_union_le ..).trans
      (add_le_add (hsound hu.2 hv.2 hs.2) ((measureReal_union_le ..).trans
        (add_le_add h₃ ((measureReal_union_le ..).trans (add_le_add h₄ h₅))))))).trans ?_))
  have hle := pow_le_pow_of_le_one hd.le hd' (by decide : (9:ℕ) ≤ 10)
  linarith only [hle,mul_le_mul_of_nonneg_right (le_of_lt hδ)
    (show 0 ≤ δ^8 by positivity)]

theorem reduction (hW : IsBrownian W) (hP : Admissible W P) (hQ : Admissible W Q)
    (hν : T2 ν) (hτ : T2 τ) (hA : T2 A) (h₁ : T3 ν) (h₂ : T3 τ) (h₃ : T3 A)
    (ht : 0 < t) (hε : 0 < ε) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ u ∈ Icc 0 t, ∀ v ∈ Icc 0 t,
      Replacement.Close
        (Replacement.middle W τ ν A (Cylinder.test P) (R (Cylinder.test Q)) u v δ)
        (reduced W P Q ν τ A u v δ) (ENNReal.ofReal (ε*δ)) := by
  have hp : 0 < ε/2 := by positivity
  filter_upwards [radius_eventually,near_bound hW hP hQ hν hτ h₁ h₂ ht hp,
    discard hW hν hτ hA hP hQ ht hp,typical_bound hW hP hQ hν hτ hA h₁ h₂ h₃ ht,
    eventually_nhdsWithin_of_eventually_nhds (gt_mem_nhds (by positivity : 0 < ε/8))]
    with δ hd hn he hb hδ
  intro u hu v hv
  rw [equation_14_5 hW hP hQ hν hτ hA,reduced_eq]
  have ht' : (law W P Q ν τ A).real (toMeasurable (law W P Q ν τ A) {z | ¬Typical u v δ z}) ≤
      δ^8 := by
    simp only [measureReal_def,measure_toMeasurable]
    exact hb u hu v hv
  obtain ⟨hd,hd',hr,_,_,_⟩ := hd
  have hg : ENNReal.ofReal (4*δ^3) ≤ ENNReal.ofReal (ε/2*δ) := by
    refine ENNReal.ofReal_le_ofReal ?_
    have hle := pow_le_pow_of_le_one hd.le hd' (by decide : (2:ℕ) ≤ 3)
    linarith only [hle,mul_le_mul_of_nonneg_right (le_of_lt hδ) hd.le]
  have hc := compare_lengths _ (ae_B_zero hW P Q ν τ A) hd hr hg
    (hn hu.2 hv.2 A) (he u hu v hv _ ht')
  rw [← ENNReal.ofReal_add (by positivity) (by positivity),
    show ε/2*δ+ε/2*δ = ε*δ by ring] at hc
  exact hc

end LPP.BarrierLength

