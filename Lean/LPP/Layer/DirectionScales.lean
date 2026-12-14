module

public import LPP.Layer.StationaryBasic
public import LPP.Slab.RecordCompare
public import LPP.Frequency.ScaleRatios
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Cost, width, velocity and slope comparisons, equations (7.4) and (7.5) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape Slab LowerTail Directional Contact Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ a S L V : ℝ}

/-- All factors in (7.4), as well as the normalized slope change, cost
at most a uniform multiple of T/U. The selected width bound already
gives W/wU ≤ T/U. -/
theorem direction_scales (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (ha : (∫ x, x ∂μ) < a) (hS : 1 ≤ S) (hL : 0 < L) (hV : 0 < V) :
    ∃ E : ℝ, 1 ≤ E ∧ ∀ p ∈ Icc p₀ p₁, ∀ z : ℝ, a ≤ z →
      ∀ {T U : ℤ} (hT : 0 < T) (hU : 0 < U), U ≤ T →
        ((width μ p hT:ℝ)/T) ≤ (width μ p hU:ℝ)/U →
        |z-p| ≤ L*costPerWidth μ p hU →
        costScale μ z hU ≤ S*costScale μ p hU →
        (width μ p hU:ℝ) ≤ S*width μ z hU →
        |fraction (ρ μ z) - fraction (ρ μ p)| ≤ V*((width μ p hU:ℝ)/U) →
        ∀ D : ℝ, E*((T:ℝ)/U) ≤ D →
          ComparableScales μ p z hT hU D ∧
          |Shape.slope μ z - Shape.slope μ p| ≤ D * costScale μ p hT / width μ p hT := by
  obtain ⟨N,hN,hn⟩ := scales_of_height_le hμ hp₀ hI 1
  obtain ⟨J,hj⟩ := price_lipschitz_Ici hμ (lt_min ha hp₀)
  have hS' := zero_lt_one.trans_le hS
  have hN' := zero_lt_one.trans_le hN
  let E := max (max (S*N) (V*N)) ((1+(J:ℝ))*L*N)
  have h₁ : S*N ≤ E := (le_max_left ..).trans (le_max_left ..)
  have h₂ : V*N ≤ E := (le_max_right ..).trans (le_max_left ..)
  have h₃ : (1+(J:ℝ))*L*N ≤ E := le_max_right ..
  have h₄ : S ≤ E := (le_mul_of_one_le_right hS'.le hN).trans h₁
  have he := hS.trans h₄
  refine ⟨E,he,?_⟩
  intro p hp z hz T U hT hU hut hsel hlabel hc hw hv D hd
  have hp' := hp₀.trans_le hp.1
  have hA := costScale_pos hμ hp' hT
  have hW : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hw' : 0 < (width μ p hU:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hz' : 0 < (width μ z hU:ℝ) := Nat.cast_pos.mpr
    (widthAt_pos hμ (ha.trans_le hz) le_rfl)
  have ht : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hu : 0 < (U:ℝ) := Int.cast_pos.mpr hU
  have ht' : 1 ≤ (T:ℝ)/U := (one_le_div hu).mpr (Int.cast_le.mpr hut)
  have hu' := div_pos ht hu
  obtain ⟨hwN,haN⟩ := hn p hp hT hU (by rw [one_mul]; exact_mod_cast hut)
  have hratio : (width μ p hT:ℝ) / width μ p hU ≤ (T:ℝ)/U := by
    rw [div_le_div_iff₀ hw' hu,mul_comm (T:ℝ)]
    exact (div_le_div_iff₀ ht hu).mp hsel
  have hh {k : ℝ} (hk : k ≤ E) : k*((T:ℝ)/U) ≤ D :=
    (mul_le_mul_of_nonneg_right hk hu'.le).trans hd
  refine ⟨⟨hut,(le_mul_of_one_le_left hu'.le he).trans hd,?_,?_,?_⟩,?_⟩
  · refine le_trans ?_ (hh h₄)
    calc
      _ = ((width μ p hT:ℝ)/width μ p hU) * ((width μ p hU:ℝ)/width μ z hU) :=
        by field_simp
      _ ≤ (T:ℝ)/U*S := mul_le_mul hratio ((div_le_iff₀ hz').mpr hw)
        (by positivity) hu'.le
      _ = _ := mul_comm ..
  · refine le_trans ?_ ((le_mul_of_one_le_right (by positivity) ht').trans (hh h₁))
    rw [div_le_iff₀ hA,mul_assoc]
    exact hc.trans (mul_le_mul_of_nonneg_left haN hS'.le)
  · refine le_trans ?_ (hh h₂)
    have h := mul_le_mul_of_nonneg_left
      (div_le_div_of_nonneg_right hwN hu.le) hV.le
    exact (div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_right (hv.trans h) ht.le) hW.le).trans_eq (by field_simp)
  · have hprice := hj.dist_le_mul z ((min_le_left ..).trans hz)
      p ((min_le_right ..).trans hp.1)
    rw [Real.dist_eq,Real.dist_eq] at hprice
    have hs : |Shape.slope μ z - Shape.slope μ p| ≤ (1+(J:ℝ))*|z-p| := by
      unfold Shape.slope
      rw [sub_sub_sub_comm,add_mul,one_mul]
      exact (abs_sub _ _).trans (add_le_add le_rfl hprice)
    have hc' := (hh h₃)
    calc
      _ ≤ (1+(J:ℝ))*(L*(N*costScale μ p hT/width μ p hU)) :=
        hs.trans (mul_le_mul_of_nonneg_left (hlabel.trans (mul_le_mul_of_nonneg_left
          (div_le_div_of_nonneg_right haN hw'.le) hL.le)) (by positivity))
      _ = ((1+(J:ℝ))*L*N)*((width μ p hT:ℝ)/width μ p hU) *
          costScale μ p hT / width μ p hT := by field_simp
      _ ≤ _ := div_le_div_of_nonneg_right
        (mul_le_mul_of_nonneg_right ((mul_le_mul_of_nonneg_left hratio
          (by positivity)).trans hc') hA.le) hW.le

end LPP.Layer
