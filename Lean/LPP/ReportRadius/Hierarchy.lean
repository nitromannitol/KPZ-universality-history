module

public import LPP.ReportRadius.Nested
import Mathlib.Tactic.Linarith

/-! # Simultaneous assignment of radii to both bands -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter

namespace LPP.ReportRadius
open ReportGrid Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α γ R ξ : ℝ} {l j : ℕ}

/-- Choose the cutoff before fixing the location of the fine band. This
keeps both the principal loss and the principal count uniform in ζ. -/
theorem nested_uniform (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) (1/3)) (hγ : 0 < γ) (hξ : 0 < ξ) :
    ∃ (L : ℕ) (a : ℝ), 3 ≤ L ∧ 0 < a ∧ ∀ {l j : ℕ}, 1 ≤ l → 4*(2:ℝ)^l+10 ≤ 8^j →
    ∃ D : ℝ, 8^j ≤ D ∧ ∀ ζ ∈ Ioo (0:ℝ) (γ/16),
      ∃ c : ℝ, 0 < c ∧ ∀ {R : ℝ}, 4*(2:ℝ)^l+10 ≤ R → ∀ᶠ N : ℕ in atTop, ∀ p ∈ Icc p₀ p₁,
      ∃ P Q : Finset ℕ, a*N ≤ (P.card:ℝ) ∧ c*N ≤ (Q.card:ℝ) ∧
        Bands μ p α γ ζ N L P Q ∧ ∃ J ∈ P, (∀ i ∈ P, J ≤ i) ∧
        Hierarchy μ p P Q J l j D R ξ := by
  obtain ⟨L,hL,a,ha,hg⟩ := observation_grids hμ hp₀ hI hα hγ
  refine ⟨L,a,hL,ha,?_⟩
  intro l j hl hj
  obtain ⟨D,hd,_,hD⟩ := principal_choice hμ hp₀ hI hγ ha hξ j 0
  have hD' : 8^j ≤ D := (max_le_iff.mp hd).2
  refine ⟨D,hD',?_⟩
  intro ζ hζ
  obtain ⟨c,hc',K,hu⟩ := hg ζ hζ
  refine ⟨c,hc',?_⟩
  intro R hR
  have hR' : 0 < R := lt_of_lt_of_le (by positivity) hR
  have hc := cross_bands hμ hp₀ hI
    (show α ∈ Ioo (0:ℝ) 1 from ⟨hα.1,by linarith only [hα.2]⟩) hγ hR'
  filter_upwards [hD,hc,eventually_ge_atTop K] with N hn hh hN p hp
  obtain ⟨P,Q,hP,hQ,b,J,hJ,hJ',hf⟩ := hu N hN p hp
  have hw : Band (W μ p ∘ level P) P.card := by
    apply actual_band hμ (hp₀.trans_le hp.1)
    intro i hi
    have hx := (hf 0 l (fun _ => R) hl (fun _ _ => hR)).2.2
    exact (hx _ (Finset.mem_union_left _ (level_mem hi))
      _ (Finset.mem_union_left _ (level_mem (show i < P.card by omega)))
      (level_anti hi (by omega))).1
  let d := radii (W μ p) P j D R
  have hd₀ : ∀ i ∈ P ∪ Q, 4*(2:ℝ)^l+10 ≤ d i := by
    intro i hi
    rcases Finset.mem_union.mp hi with hi|hi
    · exact hj.trans (radii_lower hw hD' hi)
    rwa [show d i = R from radii_fine b hL j D R hi]
  refine ⟨P,Q,hP,hQ,b,J,hJ,hJ',hw,
    time_band b hL (fun _ => level_mem) (fun _ hi => level_anti hi (by omega)),
    hn p hp b hP (fun _ => level_mem) hw,fun v => (hf v l d hl hd₀).1,
    fun v => (hf v l d hl hd₀).2.1,?_⟩
  intro v i hi k hk hik
  obtain ⟨h₁,_,h₂⟩ := (hf v l d hl hd₀).2.2 i hi k hk hik
  have h₃ : 8*W μ p i ≤ W μ p k := by
    unfold W
    exact_mod_cast h₁
  have h₄ : 8*(d i*W μ p i) ≤ d k*W μ p k :=
    across_mono b hL hw hD' hR' (hh p hp ζ hζ b) hi hk hik h₃
  apply h₂
  change 4*(d i*W μ p i) ≤ d k*W μ p k
  have h₅ : 0 < d i := lt_of_lt_of_le (by positivity) (hd₀ i hi)
  linarith only [h₄,mul_pos h₅ (W_pos hμ (hp₀.trans_le hp.1) i)]

theorem nested_grids (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) (1/3)) (hγ : 0 < γ) (hξ : 0 < ξ)
    (hl : 1 ≤ l) (hj : 4*(2:ℝ)^l+10 ≤ 8^j) (hR : 4*(2:ℝ)^l+10 ≤ R) :
    ∃ (L : ℕ) (a D : ℝ), 3 ≤ L ∧ 0 < a ∧ 8^j ≤ D ∧ ∀ ζ ∈ Ioo (0:ℝ) (γ/16),
      ∃ c : ℝ, 0 < c ∧ ∀ᶠ N : ℕ in atTop, ∀ p ∈ Icc p₀ p₁,
      ∃ P Q : Finset ℕ, a*N ≤ (P.card:ℝ) ∧ c*N ≤ (Q.card:ℝ) ∧
        Bands μ p α γ ζ N L P Q ∧ ∃ J ∈ P, (∀ i ∈ P, J ≤ i) ∧
        Hierarchy μ p P Q J l j D R ξ := by
  obtain ⟨L,a,hL,ha,h⟩ := nested_uniform hμ hp₀ hI hα hγ hξ
  obtain ⟨D,hD,hs⟩ := h hl hj
  refine ⟨L,a,D,hL,ha,hD,?_⟩
  intro ζ hζ
  obtain ⟨c,hc,hc'⟩ := hs ζ hζ
  exact ⟨c,hc,hc' hR⟩

end LPP.ReportRadius
