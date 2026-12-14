module

public import LPP.BarrierTransfer.Compare
public import LPP.BarrierTransfer.Miss
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The replacement bound with explicit truncation costs -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierTransfer

open Evolution TwoSided Landscape ParabolicBox Cylinder HeightChange BrownianTilt

variable {W P Q : ProbabilityMeasure Curve} {ν τ : ProbabilityMeasure Landscape.Field}
    {h t v u x a c d : ℝ} {M : Landscape.Field} {w f g : Curve}
    {Ω : Type*} [MeasurableSpace Ω]

instance (W : ProbabilityMeasure Curve) (D : Measure Ω) [IsProbabilityMeasure D] :
    IsProbabilityMeasure (reference W D) := by unfold reference; infer_instance

theorem transfer (hW : IsBrownian W) (h₁ : T3 ν) (h₂ : T3 τ)
    (D : Measure Ω) [IsProbabilityMeasure D] {E : Set ((Curve × Curve) × Ω)}
    (hE : Local x E) (ha : 2 ≤ a) (c d u v : ℝ) :
    (trials W W ν τ D).real (putBoth c d ⁻¹' (observe u v ⁻¹' E)) ≤
      (trials W W ν τ D).real (miss (some c) (some d) x a u v) +
      Real.exp (5*a) * ((reference W D).real E +
        (trials W W ν τ D).real (miss none none x a u v)) ^ (5/6:ℝ) := by
  let G := trials W W ν τ D
  let A := miss (Ω:=Ω) (some c) (some d) x a u v
  let B := miss (Ω:=Ω) none none x a u v
  let S := clean u v ⁻¹' E ∪ B
  let H := toMeasurable G S
  have hs : putBoth c d ⁻¹' (observe u v ⁻¹' E) ⊆ A ∪ (moveBoth x a ⁻¹' H) := by
    intro z hz
    rcases em (z ∈ A) with h|h
    · exact Or.inl h
    right
    apply subset_toMeasurable G S
    rcases em (moveBoth x a z ∈ B) with hb|hb
    · exact Or.inr hb
    left
    have h₀ : confined (some c) x a u z.1.1 ∧ confined (some d) x a v z.1.2 :=
      ⟨Classical.byContradiction fun hn => h (Or.inl hn),Classical.byContradiction fun hn => h (Or.inr hn)⟩
    have h₃ : confined none x a u (moveInput x a z.1.1) ∧
        confined none x a v (moveInput x a z.1.2) :=
      ⟨Classical.byContradiction fun hn => hb (Or.inl hn),Classical.byContradiction fun hn => hb (Or.inr hn)⟩
    exact hE _ _ _ _ z.2 (agreement ha (w:=z.1.1.1) (M:=z.1.1.2) (c:=c) (h:=u) h₀.1 h₃.1)
      (agreement ha (w:=z.1.2.1) (M:=z.1.2.2) (c:=d) (h:=v) h₀.2 h₃.2).neg hz
  have hp : G.real H ≤ (reference W D).real E + G.real B := by
    have he : G.real H = G.real S := by
      rw [measureReal_def,measureReal_def,show H = toMeasurable G S from rfl,measure_toMeasurable]
    rw [he]
    exact (measureReal_union_le ..).trans (add_le_add
      (real_preimage_le (clean_preserving hW h₁ h₂ u v D) E) le_rfl)
  refine (measureReal_mono hs (measure_ne_top _ _)).trans ((measureReal_union_le ..).trans
    (add_le_add le_rfl ?_))
  exact (moved hW ν τ D (by linarith : 0 ≤ a) x (measurableSet_toMeasurable G S)).trans
    (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow measureReal_nonneg hp (by norm_num))
      (Real.exp_pos _).le)

theorem raw (hW : IsBrownian W) (hP : Admissible W P) (hQ : Admissible W Q)
    (hν : T2 ν) (hτ : T2 τ) (h₁ : T3 ν) (h₂ : T3 τ) (ht : 0 < t) :
    ∃ D C e : ℝ, 0 < D ∧ 0 < C ∧ 0 < e ∧
      ∀ {u v : ℝ}, u ≤ t → v ≤ t → ∀ (x a : ℝ), 2 ≤ a →
      ∀ {Ω : Type*} [MeasurableSpace Ω] (H : Measure Ω) [IsProbabilityMeasure H]
      {E : Set ((Curve × Curve) × Ω)}, Local x E →
      (trials P Q ν τ H).real (observe u v ⁻¹' E) ≤
        D * (C * Real.exp (-e*a^2) + Real.exp (5*a) *
          ((reference W H).real E + C * Real.exp (-e*a^2)) ^ (5/6:ℝ)) := by
  obtain ⟨c,d,D,hD,h⟩ := domination hP hQ
  obtain ⟨C,e,hC,he,hb⟩ := miss_bound hW hν hτ ht
  refine ⟨D,C,e,hD,hC,he,?_⟩
  intro u v hu hv x a ha Ω m H hH E hE
  refine (h ν τ H _).trans (mul_le_mul_of_nonneg_left
    ((transfer hW h₁ h₂ H hE ha c d u v).trans ?_) hD.le)
  exact add_le_add (hb _ _ hu hv x a ha H)
    (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow (by positivity)
      (add_le_add le_rfl (hb _ _ hu hv x a ha H)) (by norm_num)) (Real.exp_pos _).le)

end LPP.BarrierTransfer
