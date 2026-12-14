module

public import LPP.BarrierTransfer.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The two simultaneous confinement tests for a pair of barriers -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierTransfer

open Evolution TwoSided Landscape ParabolicBox Cylinder HeightChange BrownianTilt

variable {W P Q : ProbabilityMeasure Curve} {ν τ : ProbabilityMeasure Landscape.Field}
    {h t v u x a c d : ℝ} {M : Landscape.Field} {w f g : Curve}
    {Ω : Type*} [MeasurableSpace Ω]

abbrev Seed (c : Option ℝ) : Curve → Curve := match c with
  | some d => initial d
  | none => input 0

def confined (c : Option ℝ) (x a h : ℝ) (z : Input) :=
  Inside x a h (Seed c z.1) (transpose h z.2)

def miss (c d : Option ℝ) (x a u v : ℝ) : Set (Data Ω) :=
  {z | ¬ confined c x a u z.1.1 ∨ ¬ confined d x a v z.1.2}

theorem seed_lipschitz (c : Option ℝ) :
    ∃ f : Curve, Lipschitz 1 f ∧ ∀ w, Seed c w = input 0 w + f := by
  rcases c with _|c
  · exact ⟨0,fun s t => by simp,fun w => (add_zero _).symm⟩
  refine ⟨⟨fun t => c - |t|,by fun_prop⟩,?_,?_⟩
  · intro s t
    change |c - |s| - (c - |t|)| ≤ 1*|s-t|
    rw [sub_sub_sub_cancel_left,one_mul,abs_sub_comm]
    exact abs_abs_sub_abs_le _ _
  intro w
  ext t
  change input 0 w t - |t| + c = input 0 w t + (c - |t|)
  ring

theorem confinement (hW : IsBrownian W) (hT : T2 ν) (ht : 0 < t) :
    ∃ C e : ℝ, 0 < C ∧ 0 < e ∧ ∀ (c : Option ℝ) {h : ℝ}, h ≤ t →
      ∀ (x a : ℝ), 2 ≤ a →
      (WK W ν).real {z | ¬confined c x a h z} ≤ C * Real.exp (-e*a^2) := by
  obtain ⟨C,e,hC,he,h⟩ := exit_tail hW hT ht zero_le_one
  refine ⟨C,e,hC,he,?_⟩
  intro c h' hh x a ha
  obtain ⟨f,hf,hc⟩ := seed_lipschitz c
  simp only [confined,hc]
  exact h true hh hf x a ha

theorem miss_bound (hW : IsBrownian W) (hν : T2 ν) (hτ : T2 τ) (ht : 0 < t) :
    ∃ C e : ℝ, 0 < C ∧ 0 < e ∧ ∀ (c d : Option ℝ) {u v : ℝ}, u ≤ t → v ≤ t →
      ∀ (x a : ℝ), 2 ≤ a → ∀ {Ω : Type*} [MeasurableSpace Ω] (D : Measure Ω)
        [IsProbabilityMeasure D],
      (trials W W ν τ D).real (miss c d x a u v) ≤ C * Real.exp (-e*a^2) := by
  obtain ⟨C,e,hC,he,h⟩ := confinement hW hν ht
  obtain ⟨K,b,hK,hb,k⟩ := confinement hW hτ ht
  refine ⟨C+K,min e b,by positivity,by positivity,?_⟩
  intro c d u v hu hv x a ha Ω m D hD
  let F : Data Ω → Input := fun z => z.1.1
  let G : Data Ω → Input := fun z => z.1.2
  have hf : MeasurePreserving F (trials W W ν τ D) (WK W ν) :=
    measurePreserving_fst.comp measurePreserving_fst
  have hg : MeasurePreserving G (trials W W ν τ D) (WK W τ) :=
    measurePreserving_snd.comp measurePreserving_fst
  change (trials W W ν τ D).real
    ((F ⁻¹' {z | ¬confined c x a u z}) ∪ (G ⁻¹' {z | ¬confined d x a v z})) ≤ _
  rw [add_mul]
  refine (measureReal_union_le ..).trans (add_le_add ?_ ?_)
  · refine (real_preimage_le hf _).trans ((h c hu x a ha).trans ?_)
    exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr
      (mul_le_mul_of_nonneg_right (neg_le_neg (min_le_left ..)) (sq_nonneg _))) hC.le
  refine (real_preimage_le hg _).trans ((k d hv x a ha).trans ?_)
  exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr
    (mul_le_mul_of_nonneg_right (neg_le_neg (min_le_right ..)) (sq_nonneg _))) hK.le

end LPP.BarrierTransfer
