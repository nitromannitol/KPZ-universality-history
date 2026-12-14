module

public import LPP.Slab.StackBasic

/-! # Simultaneous low-score events in successive slabs, Lemma 6.4 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail Tube

variable {p b ρ R Z U F : ℝ} {H h : ℤ} {q M N : ℕ} {ω : Site → ℝ}

/-- A path leaving the tube is controlled by the exit test. Every path
remaining in the tube picks up the q shorter bounds and the remainder. -/
theorem stack_low (hH : 0 < H) (hh : 0 < h) (hq : (q:ℤ)*h < H)
    (_hR : 0 ≤ R) (hM : 2*R + 1 ≤ (M:ℝ)) (hsum : (q:ℝ)*Z + U ≤ F)
    (hex : ω ∈ exitLow p b ρ H N R F)
    (hrest : ω ∈ restLow p b ρ H ((q:ℤ)*h) R U)
    (hslabs : ∀ j : ℕ, j < q → ω ∈ lowStarts p b hh M Z
      (⌊ρ * (((j:ℤ)*h : ℤ):ℝ) - R⌋,(j:ℤ)*h)) :
    ω ∈ lowStarts p b hH N F 0 := by
  intro i hi k
  let y := (i:ℤ) + k
  have hy : ((↑i,0) : Site) ≤ (y,H-1) := ⟨by dsimp [y]; omega,by dsimp; omega⟩
  obtain ⟨a,ha⟩ := exists_optimal_piece ω p b hy
  have hlow : a.rowScore ω p b ≤ F := by
    by_cases hin : ∀ v, a.Visits v → |position ρ v| ≤ R
    · have hc := stack_inside hh hq hM hrest hslabs (Nat.zero_le q) a (by simp) rfl hin
      simp only [Nat.cast_zero,sub_zero] at hc
      exact hc.trans hsum
    · push Not at hin
      exact hex i hi y a hin
  rw [ha,rowValue_translate ω p b hH hy (by simp)] at hlow
  have ht : translate 0 ω = ω := by funext v; simp [translate]
  rw [ht]
  simpa only [y, add_sub_cancel_left] using hlow

/-- Positive association permits the two tube tests and all q shorter
tests to be imposed at once, even when their rows overlap. -/
theorem stack_probability (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hH : 0 < H) (hh : 0 < h) (hq : (q:ℤ)*h < H)
    (hR : 0 ≤ R) (hM : 2*R + 1 ≤ (M:ℝ)) (hsum : (q:ℝ)*Z + U ≤ F)
    {τ : ℝ} (hτ : 0 ≤ τ)
    (hex : 1/2 ≤ (iid μ).real (exitLow p b ρ H N R F))
    (hrest : 1/2 ≤ (iid μ).real (restLow p b ρ H ((q:ℤ)*h) R U))
    (hslabs : ∀ j : ℕ, j < q → τ ≤ (iid μ).real (lowStarts p b hh M Z
      (⌊ρ * (((j:ℤ)*h : ℤ):ℝ) - R⌋,(j:ℤ)*h))) :
    (1/2)*(1/2)*τ^q ≤ (iid μ).real (lowStarts p b hH N F 0) := by
  let E := exitLow p b ρ H N R F
  let G := restLow p b ρ H ((q:ℤ)*h) R U
  let D (j : ℕ) := lowStarts p b hh M Z (⌊ρ * (((j:ℤ)*h : ℤ):ℝ) - R⌋,(j:ℤ)*h)
  let A := {ω | ∀ j < q, ω ∈ D j}
  have he : MeasurableSet E := measurableSet_exitLow ..
  have hg : MeasurableSet G := measurableSet_restLow ..
  have hE : IsLowerSet E := isLowerSet_exitLow ..
  have hG : IsLowerSet G := isLowerSet_restLow ..
  have ha : MeasurableSet A := by
    have heq : A = ⋂ j : Iio q, D j.val := by ext; simp [A]
    rw [heq]
    exact MeasurableSet.iInter fun _ => measurableSet_lowStarts ..
  have hA : IsLowerSet A := fun _ _ h hω j hj => isLowerSet_lowStarts _ _ _ _ _ _ h (hω j hj)
  have h₁ := (mul_le_mul hex hrest (by norm_num) measureReal_nonneg).trans
    (harris_lower μ he hg hE hG)
  have h₂ : τ^q ≤ (iid μ).real A := harris_lower_all μ D hτ q fun j hj =>
    ⟨measurableSet_lowStarts ..,isLowerSet_lowStarts ..,hslabs j hj⟩
  refine (mul_le_mul h₁ h₂ (pow_nonneg hτ _) measureReal_nonneg).trans
    ((harris_lower μ (he.inter hg) ha (hE.inter hG) hA).trans (measureReal_mono ?_))
  rintro ω ⟨⟨h₃,h₄⟩,h₅⟩
  exact stack_low hH hh hq hR hM hsum h₃ h₄ h₅

end LPP.Slab
