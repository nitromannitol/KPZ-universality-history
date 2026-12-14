module

public import LPP.Connection.Reference
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The reference test from Lemma 7.2, pp. 106–107 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Connection
open Layer Priced Shape Slab LowerTail Directional Contact BlockDensity LocalKernel RewardTubes RewardTrial

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B Q : ℝ}

theorem robust_test (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hQ : 2 ≤ Q) :
    ∃ b r₀ : ℝ, 0 < b ∧ 0 < r₀ ∧ r₀ ≤ 1 ∧
      ∀ ξ ∈ Ioc (0:ℝ) 1, ∃ (ν : ℝ) (H₀ : ℤ), 0 < ν ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ {s t : ℤ}, t-s = H → ∀ {L : Side},
      L.Fits s t (fraction (ρ μ p)) (width μ p hH) Q ν →
      ∀ {r : ℝ}, r ≤ r₀ →
      Robust μ L s t (Shape.slope μ p) (price μ p) (costScale μ p hH) ξ b r := by
  obtain ⟨C,T₀,hC,h₀,hhalf⟩ := half_conditional hμ hp₀ hI hα hB hQ (le_refl 2)
  obtain ⟨r₀,hr₀,hr₁,hrc⟩ := small_limit hC
  obtain ⟨b,T₁,hb,_,hlow⟩ := lower_density hμ hp₀ hI hα hB hQ (le_refl 2)
  refine ⟨b/2,r₀,half_pos hb,hr₀,hr₁,?_⟩
  intro ξ hξ
  obtain ⟨ν,T₂,hν,_,hosc⟩ := oscillation_windows hμ hp₀ hI hα hB hQ (le_refl 2)
    (show 0 < ξ/3 by exact div_pos hξ.1 (by norm_num)) (show (0:ℝ) < 1/20 by norm_num)
  refine ⟨ν,max T₀ (max T₁ T₂),hν,h₀.trans_le (le_max_left ..),?_⟩
  intro p hp H hH ht hrec s t hst L hw r hr X hx E hE he hv A₀ A₁ ha₀ ha₁ hf₀ hf₁
  let F := costScale μ p hH
  let v := fraction (ρ μ p)
  let u : ℝ := width μ p hH
  let d := Shape.slope μ p
  let q := price μ p
  let D := normalizedTarget F E
  have hF : 0 < F := costScale_pos hμ (hp₀.trans_le hp.1) hH
  obtain ⟨hd,hD,hvD,hv'⟩ := normalizedTarget_spec hF hE he hv
  obtain ⟨_,_,c,x₀,x₁,hx₀,hx₁⟩ := hw
  have hi (i) (hi : i ∈ L.input) : inWindow v c u Q s H (site i s) :=
    ⟨by rw [layer_site],by rw [layer_site]; omega,(hx₀ _ hi).1⟩
  have hj (j) (hj : j ∈ L.output) : inWindow v c u Q s H (site j t) :=
    ⟨by rw [layer_site]; omega,by rw [layer_site]; omega,(hx₁ _ hj).1⟩
  have hX : X.InWindow v c u Q s H s t :=
    ⟨fun i h => hi i (hx.1 h),fun j h => hj j (hx.2 h)⟩
  have ht' : (H:ℝ)/Q ≤ (t:ℝ)-s := (div_le_self (Int.cast_nonneg hH.le)
    (one_le_two.trans hQ)).trans_eq (by rw [← Int.cast_sub,hst])
  have h₀' : T₀ ≤ H := by omega
  have h₁' : T₁ ≤ H := by omega
  have h₂' : T₂ ≤ H := by omega
  let Z := X.hit s t d q F D
  let G := {ω | X.CloseOnWindows μ p hH s s t c Q ν (ξ/3) x₀ x₁ ω}
  have hp₀' := (hhalf p hp hH h₀' hrec hX ht' hd hD hvD
    (G := A₀ᶜ) (.inl (reads_onLayers ⟨ha₀.1.compl,fun ω η ee => not_congr (ha₀.2 ω η ee)⟩))).2
  have hp₁' := (hhalf p hp hH h₀' hrec hX ht' hd hD hvD
    (G := A₁ᶜ) (.inr (reads_onLayers ⟨ha₁.1.compl,fun ω η ee => not_congr (ha₁.2 ω η ee)⟩))).2
  obtain ⟨hpos,hg⟩ := hosc p hp hH h₂' hrec hX ht' hd hD hvD x₀ x₁
    (fun i hi => (hx₀ i (hx.1 hi)).2) (fun j hj => (hx₁ j (hx.2 hj)).2)
  obtain ⟨hmeas,hb'⟩ := save_half (G := G) (H := Z) (X.measurableSet_closeOnWindows ..)
    (X.measurableSet_hit _ _ _ _ _ hd) ha₀.1 ha₁.1 hpos hg
    (hp₀'.trans (hrc hr _ hf₀)) (hp₁'.trans (hrc hr _ hf₁))
  refine ⟨_,hmeas,le_trans ?_ hb',?_⟩
  · have hh := hlow p hp hH h₁' hrec hX ht' D
    rw [smul_apply,smul_eq_mul,Measure.restrict_apply hd,inter_eq_self_of_subset_left hD,
      Prices.law_apply _ _ _ _ _ _ _ hd] at hh
    have hvh := ENNReal.toReal_mono (measure_ne_top _ _) hh
    rw [ENNReal.toReal_mul,ENNReal.toReal_ofReal hb.le] at hvh
    change b * volume.real (normalizedTarget F E) ≤ (iid μ).real Z at hvh
    rw [hv'] at hvh
    rw [div_mul_eq_mul_div]
    exact div_le_div_of_nonneg_right hvh (by norm_num)
  rintro ω ⟨⟨hG,hZ⟩,hA⟩
  refine ⟨⟨?_,?_⟩,hA⟩
  · have hh : F*((X.Vreal s t d q ω-X.m)/F) ∈ E := hZ.2
    rwa [mul_div_cancel₀ _ hF.ne'] at hh
  intro i h₁ j h₂
  obtain ⟨hij,habs⟩ := hG i j (hi i h₁) (hj j h₂) (hx₀ i h₁).2 (hx₁ j h₂).2
  refine ⟨hij,?_⟩
  change |K ω d q hij/F - X.Yreal s t d q F ω| ≤ ξ/3 at habs
  rw [Prices.Yreal,← sub_div,abs_div,abs_of_pos hF] at habs
  exact (div_le_iff₀ hF).mp habs

end LPP.Connection
