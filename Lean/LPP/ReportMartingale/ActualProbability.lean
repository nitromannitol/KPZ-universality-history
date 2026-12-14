module

public import LPP.ReportMartingale.Actual
import Mathlib.Tactic.Linarith

/-! # Probability of failure on the actual array, pp. 122–123 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open Reports ReportLaw ReportGrid Profile Stationary ReportAges
open BoundaryData Frequency Directional
open BoundaryTest (grid Inputs)
open SeparationLaw (Source point)
open ReportMarks (ordinaryDiff)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p K ℓ L ε γ₀ b₀ C B δ : ℝ}
    {α γ ζ : ℝ} {n k r m : ℕ} {X Y S : Finset ℕ} {u : Grid} {o : Source} {σ : State}
    {J l : ℕ → ℕ} {D : ℕ → ℝ}

open TestLayers
variable {v M : ℝ}

theorem original_failure (hμ : ConditionB μ) (r : Realization μ v)
    (hp : (∫ x,x ∂μ) < r.p)
    (hn : 2^8 ≤ n) (hk : n ≤ k) (hK : 1 ≤ K) (hγ : γ ∈ Ioc (0:ℝ) 1)
    (hζ : ζ ∈ Ioo (0:ℝ) (γ/16)) (hb : Bands μ r.p α γ ζ (Nat.log 2 n) m X Y)
    (hu : u.Valid) (ht : 16*u.T ≤ n) (hS : S ⊆ X ∪ Y)
    (hg : BoxChecks.Valid μ r.p B L J l D n S) (hl : δ*Nat.log 2 n ≤ ε/2*S.card)
    {V : ℝ} (hV : 0 ≤ V) (hA : ∀ i ∈ X ∪ Y, 2*(1+V) ≤ F μ r.p i)
    (hC : 0 ≤ C) (hγ₀ : 0 ≤ γ₀) (hℓ : 0 < ℓ)
    (he : (r.ν : Measure State).real {σ | ¬ Inputs μ r.p α γ L δ K V ℓ n k σ} ≤ M)
    (hf : Rare μ r.ν u n k K 10 (BoxChecks.failures μ r.p b₀ γ₀ C B 1 J l D S ε)) :
    (r.ν : Measure State).real (exceptional u n k K ε S (original μ r.p K ℓ L γ₀ C J l D n k)) ≤
      M+4*(n:ℝ)^(-(10:ℝ)) := by
  refine le_trans ?_ ((measureReal_union_le ..).trans (add_le_add he hf.1))
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  apply measure_mono_ae
  filter_upwards [SeparationLaw.regular_ae hμ r.law r.interior r.limit] with σ hs hh
  obtain ⟨o,hm,ho⟩ := not_not.mp hh.1
  by_contra h
  obtain ⟨ha,hb'⟩ := not_or.mp h
  exact hh.2.not_ge (actual_count (b₀ := b₀) hμ hp hn hk hK hγ hζ hb hu ht hS hg hl
    hV hA hC hγ₀ hℓ hs (not_not.mp ha) hm ho (fun hx => hb' ⟨o,hm,ho,hx⟩))

variable {p₀ p₁ U : ℝ}

/-- All constants for the unprojected estimates are independent of the
fine-band exponent ζ, even when the test radii are chosen separately. -/
theorem actual_good (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hU : 0 < U) (hK : 4 < K) :
    ∃ θ ξ M : ℝ, θ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < ξ ∧ 0 < M ∧
    ∀ {α : ℝ}, α ∈ Ioo (0:ℝ) 1 → ∃ b₀ ∈ Ioc (0:ℝ) 1,
    ∀ {γ ε a : ℝ}, γ ∈ Ioo (0:ℝ) θ → 0 < ε → 0 < a →
    ∃ L : ℝ, 0 < L ∧ ∀ {γ₀ B : ℝ}, 0 < γ₀ → 1 ≤ B →
    ∃ C : ℝ, 0 < C ∧ ∀ P : ℝ, 10+20*(K+5) < P*(ξ/(1+ξ)) →
    ∀ {ζ : ℝ}, ζ ∈ Ioo (0:ℝ) (γ/16) → ∀ᶠ n : ℕ in atTop, ∀ {v : ℝ} (r : Realization μ v), r.p ∈ Icc p₀ p₁ → r.C ≤ U →
    ∀ k : ℕ, n ≤ k → k ≤ n^2 → ∀ {m : ℕ} {X Y : Finset ℕ},
    Bands μ r.p α γ ζ (Nat.log 2 n) m X Y → ∀ S ⊆ X ∪ Y, a*Nat.log 2 n ≤ (S.card:ℝ) →
    ∀ {u : Grid}, u.Valid → 16*u.T ≤ n → ∀ (J l : ℕ → ℕ) (D : ℕ → ℝ),
    (∀ i ∈ S, let g := grid μ r.p J l D i
              g.Valid ∧ radius g L ≤ g.D+2 ∧ D i+2 ≤ B) →
    let ℓ := (n:ℝ)^(-P)
    (r.ν : Measure State).real (exceptional u n k K ε S
      (original μ r.p K ℓ L γ₀ C J l D n k)) ≤ M*(n:ℝ)^(-(10:ℝ)) := by
  obtain ⟨θ,hθ,hd⟩ := Deviation.lemma_9_1 hμ hp₀ hI
  obtain ⟨ξ,M,hξ,hM,hcut⟩ := StrictCut.strict_cut hμ hp₀ hI hU hK
    (show (1/2:ℝ) ∈ Ico (0:ℝ) 1 by constructor <;> norm_num)
  refine ⟨θ,ξ,(2060+M)+4,hθ,hξ,by positivity,?_⟩
  intro α hα
  obtain ⟨b₀,hb,hreg⟩ := PieceTest.regularity hμ hp₀ hI hα hU
  refine ⟨b₀,hb,?_⟩
  intro γ ε a hγ hε ha
  have hK' : 1 ≤ K := by linarith
  have hγ' : γ ∈ Ioc (0:ℝ) 1 := ⟨hγ.1,by linarith only [hθ.2,hγ.2]⟩
  obtain ⟨L,hL,hdev⟩ := hd hα (by linarith : 1 ≤ K+1) hγ (by positivity : 0 < ε/2*a)
    (by norm_num : 0 < (10:ℝ)) hU
  obtain ⟨V,hV,hprice⟩ := SeparationLaw.controlled_tail hμ hp₀ hI hU
    (by linarith : 0 ≤ K+2) (by linarith : 0 < 10+2*(K+1))
  refine ⟨L,hL,?_⟩
  intro γ₀ B hγ₀ hB
  obtain ⟨C,hC,I,hrare⟩ := hreg hK' (by norm_num : (0:ℝ) < 1/2) hγ₀ hB zero_lt_one
    (by positivity : 0 < ε/2) ha (by norm_num : (0:ℝ) < 10)
  refine ⟨C,hC,?_⟩
  intro P hP ζ hζ
  filter_upwards [hdev,hcut P hP,band_cost hμ hp₀ hI hα hγ.1 hζ hV,eventually_ge_atTop (2^16:ℕ),
    eventually_ge_atTop (2^⌈(I:ℝ)/ζ⌉₊:ℕ)] with n hd' hc' hcst hn hn'
  intro v r hp hU' k hk hk' m X Y hb S hS hs u hu ht J l D hg ℓ
  have hmin : (I:ℝ) ≤ ζ*Nat.log 2 n := by
    rw [mul_comm,← div_le_iff₀ hζ.1]
    exact (Nat.le_ceil _).trans (Nat.cast_le.mpr (Nat.le_log_of_pow_le (by decide) hn'))
  have hn₁ : 1 ≤ (n:ℝ) := by exact_mod_cast (by omega : 1 ≤ n)
  have hlog := Real.log_nonneg hn₁
  have he := BoundaryTest.inputs_le hn₁ (by linarith : 0 ≤ K+1)
    (hd' r.p hp r.law (ReportAges.directed hμ r) (r.maximal.mono hU') k hk)
    (hc' r.p hp r.law (ReportAges.directed hμ r) (r.maximal.mono hU')
      r.interior r.limit k hk hk') (hprice r.p hp (r.maximal.mono hU') hn₁ k)
  have hsc (i : ℕ) (hi : i ∈ S) :=
    BoxChecks.scale (J:=J) (l:=l) (D:=D) hn hγ'.2 hb (hS hi)
  rw [add_mul]
  refine original_failure (b₀ := b₀) (B := B) hμ r (hp₀.trans_le hp.1) (by omega) hk hK' hγ'
    hζ hb hu ht hS ?_ ?_ (by positivity : 0 ≤ V*(1+Real.log n))
    (hcst r.p hp hb) hC.le hγ₀.le (by unfold ℓ; positivity) he.1 ?_
  · exact fun i hi => ⟨(hg i hi).1,(hg i hi).2.1,(hg i hi).2.2,(hsc i hi).1⟩
  · rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left hs (by positivity)
  refine hrare (by omega) r hp hU' ?_ hs _ (fun i hi => ⟨(hg i hi).1,rfl⟩) _ hu ht k
  intro i hi
  have hh := hmin.trans (band_exponents hγ.1 hζ hb (hS hi)).1
  exact ⟨by exact_mod_cast hh,(hsc i hi).2,hb.record _ (hS hi)⟩

end LPP.ReportMartingale
