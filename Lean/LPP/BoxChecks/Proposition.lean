module

public import LPP.BoxChecks.Laws
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Most reports admit (10.2), (9.9) and a good fresh filling -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.BoxChecks
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

open Frequency TestLayers Priced RewardTubes ReportGrid
open ReportAges Reports ReportLaw BoundaryData
open BoundaryTest (grid)
open Profile (Realization)
open SeparationLaw (Source Sample point)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p b₀ γ₀ C B η ε L ℓ K : ℝ}
    {J l : ℕ → ℕ} {D : ℕ → ℝ} {i k n : ℕ} {g u : Grid} {c : Cell} {σ : State}

variable {p₀ p₁ V : ℝ}

/-- The same observable test works for the ordinary and the truncated
displaced measures, on either band or any sufficiently large subcollection.
The threshold L is chosen before the upper bound on the radii. All constants precede the fine exponent ζ. -/
theorem proposition (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hV : 0 < V) (hK : 4 < K) :
    ∃ θ ξ M : ℝ, θ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < ξ ∧ 0 < M ∧
    ∀ {α : ℝ}, α ∈ Ioo (0:ℝ) 1 → ∃ b₀ ∈ Ioc (0:ℝ) 1,
    ∀ {γ ε a : ℝ}, γ ∈ Ioo (0:ℝ) θ → 0 < ε → 0 < a →
    ∃ L : ℝ, 0 < L ∧ ∀ {γ₀ B η : ℝ}, 0 < γ₀ → 1 ≤ B → 0 < η →
    ∃ C : ℝ, 0 < C ∧ ∀ P : ℝ, 10+20*(K+5) < P*(ξ/(1+ξ)) →
    ∀ {ζ : ℝ}, ζ ∈ Ioo (0:ℝ) (γ/16) → ∀ᶠ n : ℕ in atTop, ∀ {v : ℝ} (r : Realization μ v), r.p ∈ Icc p₀ p₁ → r.C ≤ V →
    ∀ k : ℕ, n ≤ k → k ≤ n^2 → ∀ {m : ℕ} {X Y : Finset ℕ},
    Bands μ r.p α γ ζ (Nat.log 2 n) m X Y → ∀ S ⊆ X ∪ Y, a*Nat.log 2 n ≤ (S.card:ℝ) →
    ∀ {u : Grid}, u.Valid → 16*u.T ≤ n → ∀ (J l : ℕ → ℕ) (D : ℕ → ℝ),
    (∀ i ∈ S, let g := grid μ r.p J l D i
              g.Valid ∧ radius g L ≤ g.D+2 ∧ D i+2 ≤ B) →
    let ℓ := (n:ℝ)^(-P)
    cost μ r.ν u n k K ℓ (poor μ r.p b₀ γ₀ C B η L ℓ J l D n k K S ε)
      (M*(n:ℝ)^(-(10:ℝ))) := by
  obtain ⟨θ,ξ,M,hθ,hξ,hM,hh⟩ := BoundaryTest.boundary_test hμ hp₀ hI hV hK
  refine ⟨θ,ξ,M+4,hθ,hξ,by positivity,?_⟩
  intro α hα
  obtain ⟨b₀,hb,hreg⟩ := PieceTest.regularity hμ hp₀ hI hα hV
  refine ⟨b₀,hb,?_⟩
  intro γ ε a hγ hε ha
  obtain ⟨L,hL,hbnd⟩ := hh hα hγ (by positivity : 0 < ε/2*a)
  have hK' : 1 ≤ K := by linarith
  have hγ' : γ ≤ 1 := by linarith only [hθ.2,hγ.2]
  refine ⟨L,hL,?_⟩
  intro γ₀ B η hγ₀ hB hη
  obtain ⟨C,hC,I,hrare⟩ := hreg hK' (by norm_num : (0:ℝ) < 1/2) hγ₀ hB hη
    (by positivity : 0 < ε/2) ha (by norm_num : (0:ℝ) < 10)
  refine ⟨C,hC,?_⟩
  intro P hP ζ hζ
  filter_upwards [hbnd P hP hζ,eventually_ge_atTop (2^16:ℕ),
    eventually_ge_atTop (2^⌈(I:ℝ)/ζ⌉₊:ℕ)] with n h₁ hn hn'
  intro v r hp hV' k hk hk' m X Y hb S hS hs u hu ht J l D hg ℓ
  have hmin : (I:ℝ) ≤ ζ*Nat.log 2 n := by
    rw [mul_comm,← div_le_iff₀ hζ.1]
    exact (Nat.le_ceil _).trans (Nat.cast_le.mpr (Nat.le_log_of_pow_le (by decide) hn'))
  have he := h₁ r.p hp r.law (ReportAges.directed hμ r) (r.maximal.mono hV')
    r.interior r.limit k hk hk' hb hu ht (Shape.slope μ r.p) (Shape.price μ r.p)
    b₀ hγ₀.le hC.le J l D
  have hsc (i : ℕ) (hi : i ∈ S) :=
    scale (J:=J) (l:=l) (D:=D) hn hγ' hb (hS hi)
  have hn₂ : 2 ≤ n := by omega
  rw [add_mul]
  refine combine hμ r hn₂ hK' hu ht ?_ hS ?_ he ?_
  · exact fun i hi => ⟨(hg i hi).1,(hg i hi).2.1,(hg i hi).2.2,(hsc i hi).1⟩
  · rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left hs (by positivity)
  refine hrare hn₂ r hp hV' ?_ hs _ (fun i hi => ⟨(hg i hi).1,rfl⟩) _ hu ht k
  intro i hi
  have hh := hmin.trans (band_exponents hγ.1 hζ hb (hS hi)).1
  exact ⟨by exact_mod_cast hh,(hsc i hi).2,hb.record _ (hS hi)⟩

end LPP.BoxChecks
