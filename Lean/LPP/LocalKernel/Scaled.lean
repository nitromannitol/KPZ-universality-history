module

public import LPP.LocalKernel.Last
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Density of the tube maximum on an inner optimum, pp. 94–95 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.LocalKernel
open Layer Priced BlockDensity Shape LowerTail Directional Contact Slab
open scoped Classical


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R D δ : ℝ}

/-- First freeze both exterior lists. A single fresh full array suffices,
since the tested blocks have disjoint sets of counted layers. -/
theorem scaled_density (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hR : 2 ≤ R) (hδ : 0 < δ) (hD : δ < D) :
    ∃ (C : ℝ) (T₀ : ℤ), 0 < C ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {s₀ s t : ℤ} {c₀ : ℝ} {X : Prices},
      X.InWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s₀ T s t →
      (T:ℝ)/R ≤ (t:ℝ)-s → ∀ {E : Set ℝ}, MeasurableSet E →
      iid μ (scaledHit μ p hT c₀ D δ s t X E) ≤ ENNReal.ofReal C * volume E := by
  obtain ⟨k,hk⟩ := BlockDensity.exists_regular hμ
  obtain ⟨C,P,hC,hP,hupper⟩ := upper_density hμ hp₀ hI hα hB hk
  obtain ⟨M,hM,hend⟩ := last_cost hμ hp₀ hk hR
  obtain ⟨ℓ,L,T₁,hℓ,hL,hT₁,hsched⟩ := schedule hP k (hR.trans (le_max_left R D))
  obtain ⟨N,T₂,hN,hT₂,hbad⟩ := bad_probability hμ hp₀ hI hα hB hδ hD hℓ
  let Z := max (C*max 1 N) (M*N)
  have hZ : 0 < Z := (mul_pos hM hN).trans_le (le_max_right ..)
  refine ⟨Z*L,max T₁ T₂,by positivity,hT₁.trans_le (le_max_left ..),?_⟩
  intro p hp T hT ht hr s₀ s t c₀ X hw hg E hE
  have hW : 0 < (width μ p hT:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hR' : 0 < R := by linarith
  have hg' := (div_le_div_of_nonneg_left hT'.le hR' (le_max_left R D)).trans hg
  obtain ⟨hs,hend'⟩ := hw.ends
  obtain ⟨J,u,h,Q,hJ,hb,had,hk',hsum⟩ :=
    hsched hT ((le_max_left ..).trans ht) hg' (by omega)
  let F (i : ℕ) := Bad μ p hT c₀ D δ (u i) (h i)
  have he (i : ℕ) : ScoreEvent (u i) (u i+h i) (F i) := scoreEvent_bad ..
  have hf (i : ℕ) (hi : i < J) : (iid μ).real (F i) ≤ N*((h i:ℝ)/T)^ℓ := by
    obtain ⟨h₁,h₂,_,h₃,_⟩ := hb i hi
    exact hbad p hp hT ((le_max_right ..).trans ht) hr h₂ (by omega) _ _
  have hlast : J-1 < J := by omega
  have hpow (i : ℕ) (hi : i < J) : 0 ≤ ((h i:ℝ)/T)^ℓ :=
    Real.rpow_nonneg (div_nonneg (Int.cast_pos.mpr (hb i hi).2.1).le hT'.le) _
  have hpast (i : ℕ) (hi : i < J) :
      (0:ℝ) ≤ if i=0 then 1 else ((h (i-1):ℝ)/T)^ℓ := by
    split
    · exact zero_le_one
    · exact hpow _ (by omega)
  have hQ (i : ℕ) (hi : i < J) : 2 ≤ Q i :=
    (hR.trans (le_max_left R D)).trans (hb i hi).2.2.2.2.1
  have hQ' (i : ℕ) (hi : i < J) : 0 ≤ Q i ^ P :=
    Real.rpow_nonneg (by linarith only [hQ i hi]) _
  refine first_success (F:=F) hJ ?_ ?_ hZ.le (mul_nonneg (sq_nonneg _) (hpow _ hlast))
    (fun i hi => mul_nonneg (hQ' i hi) (hpast i hi)) hsum
  · intro i hi
    obtain ⟨hu,hh,hlen,hend'',hd,hg''⟩ := hb i hi
    obtain ⟨hout,hpr⟩ := previous_bad hN he had hf i hi
    have hlaw (Y : Prices) (hy : Y.InWindow (fraction (ρ μ p)) c₀
        (width μ p hT) (Q i) s₀ T (u i) (u i+h i)) :=
      hupper p hp hT hr _ (hQ i hi) hy (by simpa only [Int.cast_add,add_sub_cancel_left] using hg'')
        (by omega)
    have h₁ := successful_block hW hw hu hh hend''
      ((sub_le_self D hδ.le).trans ((le_max_right R D).trans hd)) hout hE hlaw
    rw [← mul_assoc Z]
    refine keep_probability h₁ hpr (mul_nonneg (zero_le_one.trans hC) (hQ' i hi))
      (hpast i hi) ?_
    rw [mul_right_comm]
    exact mul_le_mul_of_nonneg_right (le_max_left ..) (hQ' i hi)
  · have hout : Outside (block s k) (F (J-1)) :=
      outside_of_scoreEvent (he _) (Or.inr hk')
    have h₁ := (hb 0 (by omega)).2.2.1
    have h₂ := (hb 0 (by omega)).2.2.2.1
    have h₃ := (hb 0 (by omega)).1
    have hc := hend p hp.1 hT hw (by omega) (D:=D) (δ:=δ) hE hout
    rw [← mul_assoc Z]
    refine keep_probability hc (hf _ hlast) (by positivity) (hpow _ hlast) ?_
    rw [mul_right_comm]
    exact mul_le_mul_of_nonneg_right (le_max_right ..) (sq_nonneg _)

end LPP.LocalKernel
