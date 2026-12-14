module

public import LPP.HeightChange.Absorb
public import LPP.HeightChange.Cover
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Uniform control in the unscaled physical windows, p. 165 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.HeightChange

open Evolution TwoSided Landscape ParabolicBox

variable {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {h x y u l z C c : ℝ} {hh : 0 < h} {M : Landscape.Field} {f w : Curve} {K : Sheet}

variable {t d z' d' a : ℝ}

theorem Fits.mono (hf : Fits h f M y z d) (hz : z ≤ z') (hd : d ≤ d') :
    Fits h f M y z' d' :=
  ⟨hf.1.trans hz,fun hh => ⟨(hf.2 hh).1,fun i hi => ((hf.2 hh).2 i hi).trans hd⟩⟩

theorem uniform_tail (hW : IsBrownian W) (hT : T2 ν) (ht : 0 < t) (hl : 0 ≤ l) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ (o : Bool) {h : ℝ}, h ≤ t →
      ∀ {f : Curve}, Lipschitz l f → ∀ (x z : ℝ), 1 ≤ z →
        (WK W ν).real (fail o h f (x-1) 2 z (Real.sqrt z/2)) ≤
          C * Real.exp (-c*z) := by
  obtain ⟨C,c,hC,hc,hp⟩ := cover_tail hW hT t hl
  obtain ⟨K,d,hK,hd,ha⟩ := absorb hC hc (show 0 < t^(1/3:ℝ) by positivity)
  refine ⟨K,d,hK,hd,?_⟩
  intro o h hh f hf x z hz
  by_cases h₀ : 0 < h
  · let r := h^(1/3:ℝ)
    have hr : 0 < r := by unfold r; positivity
    obtain ⟨b,hb,h₁,h₂,hu⟩ := ha r z hr (Real.rpow_le_rpow h₀.le hh (by norm_num)) hz
    refine le_trans (measureReal_mono ?_) ((hp o h₀ hh hf x b hb).trans hu)
    rintro p ⟨y,hy,he⟩
    exact ⟨y,hy,fun h => he (h.mono h₁ h₂)⟩
  have he : fail o h f (x-1) 2 z (Real.sqrt z/2) = ∅ := by
    apply eq_empty_of_forall_notMem
    rintro p ⟨y,_,hbad⟩
    exact hbad ⟨by simpa only [evolve,dite_eq_right h₀,sub_self,abs_zero]
        using (zero_le_one.trans hz),fun hv => (h₀ hv).elim⟩
  rw [he,measureReal_empty]
  positivity

/-- The starts lie in the enlarged window. The zero-duration case simply uses the
input itself. -/
def Inside (x a h : ℝ) (f : Curve) (M : Landscape.Field) : Prop :=
  ∀ hh : 0 < h, Localized hh f M ∧ ∀ y ∈ Icc (x-1) (x+1), ∀ s,
    score hh f M s y = value hh f M y → s ∈ Icc (x-a) (x+a)

theorem exit_tail (hW : IsBrownian W) (hT : T2 ν) (ht : 0 < t) (hl : 0 ≤ l) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ (o : Bool) {h : ℝ}, h ≤ t →
      ∀ {f : Curve}, Lipschitz l f → ∀ (x a : ℝ), 2 ≤ a →
        (WK W ν).real {p | ¬ Inside x a h (input 0 p.1 + f) (orient o h p.2)} ≤
          C * Real.exp (-c*a^2) := by
  obtain ⟨C,c,hC,hc,hp⟩ := uniform_tail hW hT ht hl
  refine ⟨C,c,hC,hc,?_⟩
  intro o h hh f hf x a ha
  refine le_trans (measureReal_mono ?_) (hp o hh hf x (a^2) (by nlinarith))
  intro p hbad
  unfold fail
  rw [show x-1+2 = x+1 by ring,Real.sqrt_sq (by linarith : 0 ≤ a)]
  by_contra he
  have hb (y : ℝ) (hy : y ∈ Icc (x-1) (x+1)) :
      Fits h (input 0 p.1 + f) (orient o h p.2) y (a^2) (a/2) := by
    by_contra h'
    exact he ⟨y,hy,h'⟩
  apply hbad
  intro h₀
  refine ⟨((hb x ⟨by linarith,by linarith⟩).2 h₀).1,?_⟩
  intro y hy s hs
  have hu := abs_le.mp (((hb y hy).2 h₀).2 s hs)
  constructor <;> linarith only [hy.1,hy.2,ha,hu]

end LPP.HeightChange
