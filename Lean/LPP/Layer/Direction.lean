module

public import LPP.Layer.DirectionGap
public import LPP.Layer.DirectionScales
public import LPP.Nearby.Lemma
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Choosing the comparison direction on either side, p. 90 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape Slab LowerTail Directional Contact Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- The comparison label is itself a record at the selected height. Its
velocity separates the windows on the scales W and w₄ₜ. The same
polynomial bounds (7.4) and the normalized change of slope. -/
theorem choose_direction_full (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ a b D C P : ℝ, (∫ x, x ∂μ) < a ∧ a ≤ b ∧ 1 ≤ D ∧ 1 ≤ C ∧ 1 ≤ P ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
        ∀ R : ℝ, 2 ≤ R → C*R^P ≤ (T:ℝ) → ∀ σ : ℝ, |σ| = 1 →
          ∃ p' ∈ Icc a b, ∃ U : ℤ, ∃ hU : 0 < U,
            IsRecord μ p' hU (α/2) D ∧ ComparableScales μ p p' hT hU (C*R^P) ∧
            (T:ℝ)/U + (width μ p hT:ℝ)/width μ p' hU +
              (width μ p' hU:ℝ)/width μ p hT + costScale μ p' hU/costScale μ p hT +
              |fraction (ρ μ p') - fraction (ρ μ p)| * T / width μ p hT ≤ 5*(C*R^P) ∧
            |Shape.slope μ p' - Shape.slope μ p| ≤ C*R^P * costScale μ p hT / width μ p hT ∧
            100*R*max (width μ p hT:ℝ)
              (width μ p' (mul_pos (show (0:ℤ)<4 by decide) hT):ℝ) ≤
              σ*(fraction (ρ μ p') - fraction (ρ μ p))*T/R := by
  obtain ⟨P₀,_,hsel⟩ := select_height hμ hp₀ hI hα hB
  obtain ⟨B',hB',hr⟩ := record_of_mem hμ hp₀ hI
  have hα' : α/2 ∈ Ioo (0:ℝ) 1 := ⟨half_pos hα.1,by linarith only [hα.2]⟩
  obtain ⟨a,b,ε,J,S,D,d,V,M,ha,hab,hε,hJ,hS,hD,hd,hV,hM,hz⟩ :=
    Nearby.lemma_6_12 hμ hp₀ hI hα' hB'
  obtain ⟨E,hE,hsc⟩ := direction_scales hμ hp₀ hI ha hS hJ hV
  obtain ⟨N,hN,hn⟩ := Growth.short_width_le hμ ha hab
  obtain ⟨N',_,hn'⟩ := Growth.short_width_le hμ hp₀ hI
  let F := max E (S*N')
  have heF : E ≤ F := le_max_left ..
  have hF := hE.trans heF
  have hτ : 4*ε ∈ Ioc (0:ℝ) 1 :=
    ⟨mul_pos (by norm_num) hε.1,by linarith only [hε.2]⟩
  obtain ⟨C,P,hC,hP,hpow⟩ := direction_power hd hF hτ (8*N*M) P₀
  refine ⟨a,b,D,C,P,ha,hab,hD,hC,hP,?_⟩
  intro p hp T hT hrec R hR ht σ hσ
  have hp' := hp₀.trans_le hp.1
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hR' : 0 < R := by linarith only [hR]
  obtain ⟨L,hL,h₁,h₂,h₃⟩ := hpow R hR
  have hL₁ : 1 ≤ L := by linarith only [hL]
  have hL' := zero_lt_one.trans_le hL₁
  have hs : 2*L^P₀ ≤ (T:ℝ) :=
    (le_mul_of_one_le_left (by positivity) hF).trans (h₃.trans ht)
  obtain ⟨k,hk,hlo,hhi,hwidth⟩ := hsel p hp hT hrec L hL hs
  let U := (2:ℤ)^k
  have hU : 0 < U := dyadic_pos k
  have hU' : 0 < (U:ℝ) := Int.cast_pos.mpr hU
  have he : (U:ℝ) = (2:ℝ)^k := by simp [U]
  have hupper : (U:ℝ) ≤ (T:ℝ)/L := he.le.trans hhi
  have hut : U ≤ T := Int.cast_le.mp (hupper.trans
    (div_le_self hT'.le hL₁))
  have hratio : (T:ℝ)/U ≤ 2*L^P₀ := by
    rw [div_le_iff₀ hU',mul_comm]
    exact (div_le_iff₀ (by positivity)).mp (hlo.trans he.ge)
  have hf := (mul_le_mul_of_nonneg_left hratio (zero_le_one.trans hF)).trans h₃
  have hd' := (mul_le_mul_of_nonneg_right heF (div_pos hT' hU').le).trans hf
  have hW : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hw : 0 < (width μ p hU:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hwidth' : L*((width μ p hT:ℝ)/T) ≤ (width μ p hU:ℝ)/U := by
    rw [he]
    exact hwidth
  obtain ⟨l,h₄,h₈⟩ := direction_index hU hut
  obtain ⟨z,hz'⟩ := hz p hp hU (hr p hp (Ioo_subset_Icc_self hα') hk) σ hσ
  obtain ⟨hz₀,hl,hrecord,hcost,_,hwid',hwid,hq,hq',_,hm⟩ := hz' l
  have hq₀ : 0 < σ * (fraction (ρ μ (z l)) - fraction (ρ μ p)) :=
    (mul_pos hd (div_pos hw hU')).trans_le hq
  have hv : |fraction (ρ μ (z l)) - fraction (ρ μ p)| ≤ V * ((width μ p hU:ℝ)/U) := by
    rw [← one_mul |fraction (ρ μ (z l)) - fraction (ρ μ p)|,← hσ,← abs_mul,abs_of_pos hq₀]
    exact hq'
  obtain ⟨hsc',hsl⟩ := hsc p hp (z l) hz₀.1 hT hU hut
    ((le_mul_of_one_le_left (div_pos hW hT').le hL₁).trans hwidth') hl hcost hwid hv _ hd'
  have hinv : (width μ (z l) hU:ℝ)/width μ p hT ≤ C*R^P := by
    have hF' := (le_mul_of_one_le_right (zero_le_one.trans hF)
      ((one_le_div hU').mpr (Int.cast_le.mpr hut))).trans hf
    refine le_trans ?_ ((le_max_right E (S*N')).trans hF')
    rw [div_le_iff₀ hW,mul_assoc]
    exact hwid'.trans (mul_le_mul_of_nonneg_left (hn' p hp hU hT hut) (zero_le_one.trans hS))
  refine ⟨z l,hz₀,U,hU,hrecord,hsc',?_,hsl,?_⟩
  · linarith only [hsc'.height,hsc'.width,hinv,hsc'.cost,hsc'.velocity]
  have hh := hn (z l) hz₀ (mul_pos (by decide : (0:ℤ) < 4) hT)
    (mul_pos (dyadic_pos l) hU) h₄
  have hpow' : ((2:ℝ)^l)^(-(4*ε)) = (2:ℝ)^(-4*ε*l) := by
    rw [← Real.rpow_natCast_mul (by norm_num : (0:ℝ) ≤ 2)]
    congr 1
    ring
  refine direction_gap (Y := (2:ℝ)^l) hR' hL' hT' hU' hW hw hN hM hd hτ.1
    h₁ h₂ hwidth' hupper (by exact_mod_cast h₄) (by exact_mod_cast h₈) hq ?_
  rw [hpow']
  exact hh.trans (mul_le_mul_of_nonneg_left hm hN.le)

/-- Form used by the stationary field estimate, retaining the four
individual scale comparisons together with the two separation bounds. -/
theorem choose_direction (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ a b D C P : ℝ, (∫ x, x ∂μ) < a ∧ a ≤ b ∧ 1 ≤ D ∧ 1 ≤ C ∧ 1 ≤ P ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
        ∀ R : ℝ, 2 ≤ R → C*R^P ≤ (T:ℝ) → ∀ σ : ℝ, |σ| = 1 →
          ∃ p' ∈ Icc a b, ∃ U : ℤ, ∃ hU : 0 < U,
            IsRecord μ p' hU (α/2) D ∧ ComparableScales μ p p' hT hU (C*R^P) ∧
            |Shape.slope μ p' - Shape.slope μ p| ≤ C*R^P * costScale μ p hT / width μ p hT ∧
            100*R*max (width μ p hT:ℝ)
              (width μ p' (mul_pos (show (0:ℤ)<4 by decide) hT):ℝ) ≤
              σ*(fraction (ρ μ p') - fraction (ρ μ p))*T/R := by
  obtain ⟨a,b,D,C,P,ha,hab,hD,hC,hP,h⟩ := choose_direction_full hμ hp₀ hI hα hB
  refine ⟨a,b,D,C,P,ha,hab,hD,hC,hP,?_⟩
  intro p hp T hT hrec R hR ht σ hσ
  obtain ⟨p',hp',U,hU,hr,hs,_,hd,hg⟩ := h p hp hT hrec R hR ht σ hσ
  exact ⟨p',hp',U,hU,hr,hs,hd,hg⟩

end LPP.Layer
