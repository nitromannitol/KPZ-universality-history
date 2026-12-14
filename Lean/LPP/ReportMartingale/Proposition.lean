module

public import LPP.ReportMartingale.Fixed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The ordinary density upper bound on most principal levels, §10.4 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open ReportGrid Stationary ReportAges ReportRadius Frequency InnerBox
open Reports ReportLaw ReportMarks TestLayers BlockDensity Walk Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ V : ℝ}

/-- All constants in the polynomial estimate, including the positive exponent,
are chosen before the secondary band and its radius. -/
theorem ordinary_upper_above (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hV : 0 < V) :
    ∃ K₀ : ℝ, 4 < K₀ ∧ ∀ K ≥ K₀, ∃ θ ξ₀ : ℝ, θ ∈ Ioo (0:ℝ) (1/4) ∧
    0 < ξ₀ ∧ ∀ {α : ℝ}, α ∈ Ioo (0:ℝ) 1 → ∀ {γ ξ a : ℝ},
    γ ∈ Ioo (0:ℝ) θ → 0 < ξ → 0 < a → ∀ (l : ℕ) (Dmin : ℝ),
    ∃ j : ℕ, 4*(2:ℝ)^l+10 ≤ 8^j ∧ Dmin ≤ (8:ℝ)^j ∧ ∀ D ≥ (8:ℝ)^j,
    ∃ U M τ : ℝ, 0 < U ∧ 0 < M ∧ 0 < τ ∧ ∀ b : ℝ,
    10+20*(K+5) < b*(ξ₀/(1+ξ₀)) → ∀ {ζ : ℝ}, ζ ∈ Ioo (0:ℝ) (γ/16) →
    ∀ᶠ n : ℕ in atTop, ∀ {v : ℝ} (r : Realization μ v), r.p ∈ Icc p₀ p₁ → r.C ≤ V →
      ∀ {R θ' : ℝ} {P Q : Finset ℕ} {m J : ℕ},
        Bands μ r.p α γ ζ (Nat.log 2 n) m P Q → a*Nat.log 2 n ≤ (P.card:ℝ) →
        Hierarchy μ r.p P Q J l j D R θ' → θ' ≤ ξ/48 →
      ∀ k : ℕ, n ≤ k → k ≤ n^2 →
      let G := ordered μ r.p P J l j D R (velocity μ r.p)
      (r.ν : Measure State).real (highDensity μ r.p P G n k K ((n:ℝ)^(-b)) U ξ) ≤
        M*(n:ℝ)^(-τ) := by
  obtain ⟨K₀,B₀,hK₀,hB₀,hflag⟩ := retained_estimate hμ hp₀ hI hV
  refine ⟨K₀,hK₀,?_⟩
  intro K hK
  obtain ⟨θ,ξ₀,N,hθ,hξ₀,hN,ho⟩ := actual_good hμ hp₀ hI hV (hK₀.trans_le hK)
  refine ⟨θ,ξ₀,hθ,hξ₀,?_⟩
  intro α hα γ ξ a hγ hξ ha l Dmin
  obtain ⟨_,_,h₀⟩ := ho hα
  obtain ⟨L,hL,h₁⟩ := h₀ hγ (by positivity : 0 < ξ/48/2) ha
  let B := max (4*(2:ℝ)^l+10) (oldRadius l L)
  have hB : 4*(2:ℝ)^l+10 ≤ B := le_max_left ..
  have hB₁ : 1 ≤ B+2 := by linarith only [hB,pow_pos (by norm_num : (0:ℝ)<2) l]
  obtain ⟨C,hC,h₂⟩ := h₁ zero_lt_one hB₁
  have hs : 0 ≤ BoundaryData.bound C 1 (oldRadius l L) := by
    unfold BoundaryData.bound oldRadius
    positivity
  have hK' : 1 ≤ K := by linarith only [hK₀,hK]
  have hγ' : γ ∈ Ioc (0:ℝ) 1 := ⟨hγ.1,by linarith only [hγ.2,hθ.2]⟩
  obtain ⟨j,hj,hmin,hd⟩ := current_bound_above hμ hp₀ hI hV hK' hα hγ' hξ ha hB hs Dmin
  refine ⟨j,hj,hmin,?_⟩
  intro D hD
  obtain ⟨U,M,τ,hU,hM,hτ,hf⟩ := hd D hD
  refine ⟨U,B₀+N+M,min 10 τ,hU,by positivity,by positivity,?_⟩
  intro b hb ζ hζ
  filter_upwards [hf,h₂ b hb hζ,eventually_ge_atTop (2^8:ℕ)]
    with n hu hx hn v r hp hV' R θ' P Q m J hband hcard hh hloss k hk hk' G
  have hn' : 2 ≤ n := by omega
  have hn₁ : 1 ≤ (n:ℝ) := by exact_mod_cast (by omega : 1 ≤ n)
  have hℓ : 0 < (n:ℝ)^(-b) := by positivity
  have hP := Finset.card_pos.mpr hband.principal
  have hg : (G 0).Valid := hh.valid_at _ hP
  have ht : 16*(G 0).T ≤ n := level_small hn hγ'.2 hband
    (Finset.mem_union_left _ (level_mem hP)) _ _ _ _
  have hx' := hx r hp hV' k hk hk' hband P Finset.subset_union_left hcard hg ht
    (fun _ => J) (fun _ => l) (fun _ => B) (fun i hi =>
      ⟨previous_valid hh hi hB,show BoundaryData.radius (previous μ r.p J l B i) L ≤ B+2 by
        rw [previous_radius]
        linarith only [show oldRadius l L ≤ B from le_max_right ..],le_rfl⟩)
  have ht' := (hflag K hK r hp hV' n k hn' hk hk' (G 0)).1
  refine (hu r hp hV' hband hcard hh hloss k hℓ).trans
    ((add_le_add (add_le_add ht' hx') le_rfl).trans ?_)
  rw [add_mul (B₀+N),← add_mul]
  exact add_le_add (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow_of_exponent_le hn₁ (neg_le_neg (min_le_left ..))) (by positivity))
    (mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow_of_exponent_le hn₁ (neg_le_neg (min_le_right ..))) hM.le)

theorem ordinary_upper (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hV : 0 < V) :
    ∃ K₀ : ℝ, 4 < K₀ ∧ ∀ K ≥ K₀, ∃ θ ξ₀ : ℝ, θ ∈ Ioo (0:ℝ) (1/4) ∧
    0 < ξ₀ ∧ ∀ {α : ℝ}, α ∈ Ioo (0:ℝ) 1 → ∀ {γ ξ a : ℝ},
    γ ∈ Ioo (0:ℝ) θ → 0 < ξ → 0 < a → ∀ l : ℕ,
    ∃ j : ℕ, 4*(2:ℝ)^l+10 ≤ 8^j ∧ ∀ D ≥ (8:ℝ)^j,
    ∃ U M τ : ℝ, 0 < U ∧ 0 < M ∧ 0 < τ ∧ ∀ b : ℝ,
    10+20*(K+5) < b*(ξ₀/(1+ξ₀)) → ∀ {ζ : ℝ}, ζ ∈ Ioo (0:ℝ) (γ/16) →
    ∀ᶠ n : ℕ in atTop, ∀ {v : ℝ} (r : Realization μ v), r.p ∈ Icc p₀ p₁ → r.C ≤ V →
      ∀ {R θ' : ℝ} {P Q : Finset ℕ} {m J : ℕ},
        Bands μ r.p α γ ζ (Nat.log 2 n) m P Q → a*Nat.log 2 n ≤ (P.card:ℝ) →
        Hierarchy μ r.p P Q J l j D R θ' → θ' ≤ ξ/48 →
      ∀ k : ℕ, n ≤ k → k ≤ n^2 →
      let G := ordered μ r.p P J l j D R (velocity μ r.p)
      (r.ν : Measure State).real (highDensity μ r.p P G n k K ((n:ℝ)^(-b)) U ξ) ≤
        M*(n:ℝ)^(-τ) := by
  obtain ⟨K₀,hK₀,h⟩ := ordinary_upper_above hμ hp₀ hI hV
  refine ⟨K₀,hK₀,?_⟩
  intro K hK
  obtain ⟨θ,ξ₀,hθ,hξ₀,h'⟩ := h K hK
  refine ⟨θ,ξ₀,hθ,hξ₀,?_⟩
  intro α hα γ ξ a hγ hξ ha l
  obtain ⟨j,hj,_,hd⟩ := h' hα hγ hξ ha l 0
  exact ⟨j,hj,hd⟩

end LPP.ReportMartingale
