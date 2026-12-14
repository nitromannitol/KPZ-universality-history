module

public import LPP.Evolution.Growth
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-! # Uniform localization for families with a common upper bound and a lower test point -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

theorem KernelGrowth.uniform_window (hg : KernelGrowth hh M) (C D x₀ R : ℝ) :
    ∃ L : ℝ, 1 ≤ L ∧ ∀ f : Curve, (∀ x : ℝ, f x ≤ C*(1+|x|)) → -D ≤ f x₀ →
      ∀ y : ℝ, |y| ≤ R → ∀ x : ℝ, L ≤ |x| →
        score hh f M x y ≤ score hh f M x₀ y - 1 := by
  let g : Curve := ⟨fun z => (|C|+1)*(1+|z|),by fun_prop⟩
  have hlin : LinearGrowth g := ⟨|C|+1,by positivity,fun _ => le_rfl⟩
  obtain ⟨L,hL,hl⟩ := (localized_of_growth hlin hg).window R
  let K (y : ℝ) := score hh g M 0 y - slice hh M (x₀,y)
  have hc : Continuous K := by
    unfold K
    exact (continuous_score hh continuous_const continuous_const continuous_const
      continuous_id).sub ((slice hh M).continuous.comp (continuous_const.prodMk continuous_id))
  obtain ⟨A,hA⟩ := (isCompact_Icc (a:=-R) (b:=R)).bddAbove_image hc.continuousOn
  refine ⟨max L (A+D),hL.trans (le_max_left ..),?_⟩
  intro f hf hd y hy x hx
  have h₁ := hl y hy x ((le_max_left ..).trans hx)
  have h₂ : score hh g M 0 y - slice hh M (x₀,y) ≤ A :=
    hA (mem_image_of_mem K (abs_le.mp hy))
  have h₃ := (le_max_right ..).trans hx
  have h₄ : f x ≤ g x - |x| := by
    change f x ≤ (|C|+1)*(1+|x|)-|x|
    linarith only [hf x,mul_le_mul_of_nonneg_right (le_abs_self C)
      (show 0 ≤ 1+|x| by positivity)]
  unfold score at *
  linarith only [h₁,h₂,h₃,h₄,hd]

theorem KernelGrowth.uniform_attainment (hg : KernelGrowth hh M) (C D x₀ R : ℝ) :
    ∃ L : ℝ, 1 ≤ L ∧ ∀ f : Curve, (∀ x : ℝ, f x ≤ C*(1+|x|)) → -D ≤ f x₀ →
      ∀ y : ℝ, |y| ≤ R →
        (∃ x ∈ Icc (-L) L, score hh f M x y = out hh f M y) ∧
        (∀ x, score hh f M x y ≤ out hh f M y) ∧
        ∀ x, L ≤ |x| → score hh f M x y ≤ out hh f M y - 1 := by
  obtain ⟨L,hL,h⟩ := hg.uniform_window C D x₀ R
  refine ⟨L,hL,?_⟩
  intro f hf hd y hy
  have hlin : LinearGrowth f :=
    ⟨|C|+1,by positivity,fun x => (hf x).trans (mul_le_mul_of_nonneg_right
      ((le_abs_self C).trans (le_add_of_nonneg_right zero_le_one)) (by positivity))⟩
  have hl := localized_of_growth hlin hg
  rw [hl.out_apply]
  obtain ⟨⟨x,hx⟩,hu⟩ := hl.exists_max y
  have ho (z : ℝ) (hz : L ≤ |z|) : score hh f M z y ≤ value hh f M y - 1 :=
    (h f hf hd y hy z hz).trans (sub_le_sub_right (hu x₀) _)
  refine ⟨⟨x,abs_le.mp ?_,hx⟩,hu,ho⟩
  by_contra! hb
  linarith only [hx,ho x hb.le]

end LPP.Evolution
