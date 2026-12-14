module

public import LPP.BarrierLength.Modulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Oscillations of the four curves on both meshes, condition (i) on p. 166 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

variable {h x z : ℝ}

def Sound (u v δ h z : ℝ) (p : Sample) : Prop :=
  Osc (wide δ) h z (L u p.1) ∧ Osc (wide δ) h z (U v p.1) ∧
  Osc (wide δ) h z (B p.2) ∧ Osc (wide δ) h z (output δ p.2)

theorem osc_of_local (hh : 0 < h) (hf : ∀ a ∈ grid (r0 δ+2) h, l ∉ excess (a+h) h z) :
    Osc (wide δ) h z l := by
  intro x hx y hy hd
  by_contra! hm
  rcases le_total x y with ht|ht
  · obtain ⟨a,ha,h₁,h₂⟩ := cover_grid hh hx
    apply hf a ha
    exact ⟨x,⟨by linarith,by linarith⟩,y,⟨by linarith,by linarith [(abs_le.mp hd).1]⟩,hm⟩
  obtain ⟨a,ha,h₁,h₂⟩ := cover_grid hh hy
  apply hf a ha
  exact ⟨x,⟨by linarith,by linarith [(abs_le.mp hd).2]⟩,y,⟨by linarith,by linarith⟩,hm⟩

theorem sound_cover (hh : 0 < h) (u v δ z : ℝ) :
    {p | ¬Sound u v δ h z p} ⊆ ⋃ a ∈ grid (r0 δ+2) h,
      observe u v ⁻¹' fault δ (a+h) h z := by
  intro p hp
  by_contra hf
  have he (a : ℝ) (ha : a ∈ grid (r0 δ+2) h) :
      ¬ (L u p.1 ∈ excess (a+h) h z ∨ U v p.1 ∈ excess (a+h) h z ∨
      B p.2 ∈ excess (a+h) h z ∨ output δ p.2 ∈ excess (a+h) h z) :=
    fun he => hf (mem_iUnion₂.mpr ⟨a,ha,he⟩)
  apply hp
  exact ⟨osc_of_local hh (fun a ha e => he a ha (.inl e)),
    osc_of_local hh (fun a ha e => he a ha (.inr (.inl e))),
    osc_of_local hh (fun a ha e => he a ha (.inr (.inr (.inl e)))),
    osc_of_local hh (fun a ha e => he a ha (.inr (.inr (.inr e))))⟩

theorem osc_arithmetic (hd : 0 < δ) (hd' : δ ≤ 1/2) :
    δ^(23:ℝ) + δ^(-(1:ℝ)) * (δ^(36:ℝ))^(5/6:ℝ) ≤ δ^(22:ℝ) := by
  rw [← Real.rpow_mul hd.le,← Real.rpow_add hd]
  refine (add_le_add le_rfl (Real.rpow_le_rpow_of_exponent_ge hd
    (hd'.trans (by norm_num)) (by norm_num : (23:ℝ) ≤ -1+36*(5/6)))).trans ?_
  rw [show (23:ℝ) = 22 + 1 by norm_num,Real.rpow_add_one hd.ne']
  linarith only [mul_le_mul_of_nonneg_left hd' (show 0 ≤ δ^(22:ℝ) by positivity)]

theorem sound_bound (hW : IsBrownian W) (hP : Admissible W P) (hQ : Admissible W Q)
    (hν : T2 ν) (hτ : T2 τ) (h₁ : T3 ν) (h₂ : T3 τ) (hA : T3 A) (ht : 0 < t) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ {u v : ℝ}, u ≤ t → v ≤ t →
      ∀ {h z : ℝ}, Scale δ h z →
      (law W P Q ν τ A).real {p | ¬Sound u v δ h z p} ≤ δ^10 := by
  filter_upwards [self_mem_nhdsWithin,eventually_nhdsWithin_of_eventually_nhds
    (gt_mem_nhds (by norm_num : (0:ℝ) < 1/2)),big_grid,
    exp_small (by norm_num : (0:ℝ) < 1/128) (by norm_num : (0:ℝ) < 16) 36,
    equation_14_6 hW hP hQ hν hτ h₁ h₂ ht zero_lt_one 23] with δ hd hd' hg he hb
  change 0 < δ at hd
  intro u v hu hv h z hs
  have hh : 0 < h := (show 0 < δ^10 by positivity).trans_le hs.lower
  have hh' (x : ℝ) : (law W P Q ν τ A).real (observe u v ⁻¹' fault δ x h z) ≤ δ^(22:ℝ) := by
    refine (hb hu hv x _ (local_fault δ x z hs.upper)).trans (le_trans ?_ (osc_arithmetic hd hd'.le))
    refine add_le_add le_rfl (mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow measureReal_nonneg ?_ (by norm_num)) (by positivity))
    refine (fault_tail hW hA hd _ hh hs.pos.le).trans ((mul_le_mul_of_nonneg_left
      (Real.exp_le_exp.mpr ?_) (by norm_num : (0:ℝ) ≤ 16)).trans he)
    rw [div_le_iff₀ (by positivity : 0 < 32*h)]
    linarith only [hs.size]
  refine (measureReal_mono (sound_cover hh u v δ z) (measure_ne_top _ _)).trans ((measureReal_biUnion_finset_le _ _).trans
    ((Finset.sum_le_sum (fun a _ => hh' (a+h))).trans ?_))
  rw [Finset.sum_const,nsmul_eq_mul]
  refine (mul_le_mul_of_nonneg_right (hg h hs.lower hs.upper) (by positivity)).trans_eq ?_
  rw [← Real.rpow_add hd]
  norm_num

end LPP.BarrierLength

