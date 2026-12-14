module

public import LPP.ReportMartingale.Formula
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Removing the current-level hypotheses in the ordinary estimate -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open ReportGrid Stationary ReportAges ReportRadius Frequency InnerBox
open Reports ReportLaw ReportMarks TestLayers BlockDensity Walk Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ V K ξ a γ α : ℝ}
  {l : ℕ} {L γ₀ C B : ℝ}

/-- The principal controls are chosen before the outer cutoff D. All
the remaining constants precede ζ and the radius R on the fine band. -/
theorem current_bound_above (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hV : 0 < V) (hK : 1 ≤ K) (hα : α ∈ Ioo (0:ℝ) 1)
    (hγ : γ ∈ Ioc (0:ℝ) 1) (hξ : 0 < ξ) (ha : 0 < a) (hB : 4*(2:ℝ)^l+10 ≤ B)
    (hs : 0 ≤ BoundaryData.bound C γ₀ (oldRadius l L)) (Dmin : ℝ) :
    ∃ j : ℕ, 4*(2:ℝ)^l+10 ≤ 8^j ∧ Dmin ≤ (8:ℝ)^j ∧ ∀ D ≥ (8:ℝ)^j,
    ∃ U M τ : ℝ, 0 < U ∧ 0 < M ∧ 0 < τ ∧ ∀ᶠ n : ℕ in atTop,
      ∀ {v : ℝ} (r : Realization μ v), r.p ∈ Icc p₀ p₁ → r.C ≤ V →
      ∀ {ζ R θ : ℝ} {P Q : Finset ℕ} {m J : ℕ},
        Bands μ r.p α γ ζ (Nat.log 2 n) m P Q → a*Nat.log 2 n ≤ (P.card:ℝ) →
        Hierarchy μ r.p P Q J l j D R θ → θ ≤ ξ/48 →
      ∀ (k : ℕ) {ℓ : ℝ}, 0 < ℓ →
      let G := ordered μ r.p P J l j D R (velocity μ r.p)
      let X := oldTest μ r.p K ℓ L γ₀ C J l B n k
      (r.ν : Measure State).real (highDensity μ r.p P G n k K ℓ U ξ) ≤
        (r.ν : Measure State).real (flag (G 0) n k K) +
          (r.ν : Measure State).real (exceptional (G 0) n k K (ξ/48/2) P X) +
          M*(n:ℝ)^(-τ) := by
  obtain ⟨A,β,hA,hβ,hc⟩ := cost_units hμ hp₀ hI
  obtain ⟨d,I,hd,hreg⟩ := Controls.select hμ hp₀ hI hα hV hK hξ ha l
  let x := BoundaryData.bound C γ₀ (oldRadius l L)*A
  obtain ⟨D₀,ε,_,_,hu⟩ := Controls.strips hμ hp₀ hI hα hK hξ ha
    (show β ∈ Ico (0:ℝ) 1 from ⟨by linarith only [hβ.1],hβ.2⟩) d hd x
  obtain ⟨j,hj⟩ := pow_unbounded_of_one_lt (max (max D₀ Dmin) (4*(2:ℝ)^l+10))
    (by norm_num : (1:ℝ)<8)
  obtain ⟨hx,hj₂⟩ := max_lt_iff.mp hj
  obtain ⟨hj₁,hmin⟩ := max_lt_iff.mp hx
  have hj₀ : 0 < j := by
    by_contra! hz
    rw [show j = 0 by omega,pow_zero] at hj₂
    linarith only [hj₂,pow_pos (by norm_num : (0:ℝ)<2) l]
  refine ⟨j,hj₂.le,hmin.le,?_⟩
  intro D hD
  obtain ⟨U,T,hU,hstrip⟩ := hu D
  obtain ⟨q,hq,hq'⟩ := descendant_lag D (by norm_num : (0:ℝ)<1/1024)
  let τ := min 10 (exponent (ξ/2) (a/2) q)
  have hτ : 0 < τ := lt_min (by norm_num) (exponent_pos (half_pos hξ) (half_pos ha) hq)
  refine ⟨U,24+q,τ,hU,by positivity,hτ,?_⟩
  filter_upwards [eventually_ge_atTop (2^8:ℕ),uniform_lag hγ ha hξ (max I T) q,hstrip]
    with n hn hlag hu' v r hp hV' ζ R θ P Q m J hb hcard hh hθ k ℓ hℓ G X
  obtain ⟨h₁,h₂,hP⟩ := hlag hb hcard
  have hn' : 2 ≤ n := by omega
  have hP' : 0 < P.card := by omega
  let Z := grids μ r.p P J l j D R (velocity μ r.p)
  have hv := hh.valid_at (velocity μ r.p) hP'
  have ht : 16*(G 0).T ≤ n := level_small hn hγ.2 hb
    (Finset.mem_union_left _ (level_mem hP')) _ _ _ _
  have hg (i : ℕ) (hi : i ∈ P) : (Z i).Valid :=
    hh.valid _ _ (Finset.mem_union_left _ hi)
  have hd' (i : ℕ) (hi : i ∈ P) : (Z i).Valid ∧ (Z i).D ∈ Icc D₀ D :=
    ⟨hg i hi,Icc_subset_Icc_left hj₁.le (exponent_radius hh hD hi)⟩
  obtain ⟨H,hr,hm,ho⟩ := hu' r hp
    (fun i hi => ⟨(max_le_iff.mp (hP i hi).1).2,(hP i hi).2⟩)
    hcard J (radii (W μ r.p) P j D R) hd' hv ht k
  have hs' := hreg hn' r hp hV'
    (fun i hi => ⟨(max_le_iff.mp (hP i hi).1).1,(hP i hi).2⟩) hcard Z
    (fun i hi => ⟨hg i hi,rfl⟩) hv ht k hr
  refine (upper_tests (ε := ε) (U := U) (A := A) (β := β) hμ r hn' hK hℓ hh hθ hq hj₀
    hξ ha hcard h₁ h₂ hB hs hm ?_ ht hs' ?_).trans ?_
  · intro i hi hni
    have hu₀ : 0 < i := hj₀.trans_le (retained hi hni).1
    exact hc r.p hp hi hni (level_anti hi (show i-j < i by omega)).le
  · intro i hi hni c hcell
    have hi' : i < P.card := by omega
    have hu₀ : 0 < i := hj₀.trans_le (retained hi' hni).1
    obtain ⟨hf,E,he⟩ := ho _ (level_mem hi') c
      (inside_rank hh hn' hK hi' hu₀ ht c hcell)
    obtain ⟨ha',hw⟩ := hq' hh (velocity μ r.p) i hi
    exact ⟨d.frame μ r.p Z (level P i) c,E,rfl,hf,d.fits_frame,d.match_frame rfl rfl,ha',hw,he⟩
  have hn₁ : 1 ≤ (n:ℝ) := by exact_mod_cast (by omega : 1 ≤ n)
  have h₃ : (n:ℝ)^(-(10:ℝ)) ≤ (n:ℝ)^(-τ) :=
    Real.rpow_le_rpow_of_exponent_le hn₁ (neg_le_neg (min_le_left ..))
  have h₄ : (n:ℝ)^(-exponent (ξ/2) (a/2) q) ≤ (n:ℝ)^(-τ) :=
    Real.rpow_le_rpow_of_exponent_le hn₁ (neg_le_neg (min_le_right ..))
  linarith only [h₃,mul_le_mul_of_nonneg_left h₄ (Nat.cast_nonneg q)]

theorem current_bound (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hV : 0 < V) (hK : 1 ≤ K) (hα : α ∈ Ioo (0:ℝ) 1)
    (hγ : γ ∈ Ioc (0:ℝ) 1) (hξ : 0 < ξ) (ha : 0 < a) (hB : 4*(2:ℝ)^l+10 ≤ B)
    (hs : 0 ≤ BoundaryData.bound C γ₀ (oldRadius l L)) :
    ∃ j : ℕ, 4*(2:ℝ)^l+10 ≤ 8^j ∧ ∀ D ≥ (8:ℝ)^j,
    ∃ U M τ : ℝ, 0 < U ∧ 0 < M ∧ 0 < τ ∧ ∀ᶠ n : ℕ in atTop,
      ∀ {v : ℝ} (r : Realization μ v), r.p ∈ Icc p₀ p₁ → r.C ≤ V →
      ∀ {ζ R θ : ℝ} {P Q : Finset ℕ} {m J : ℕ},
        Bands μ r.p α γ ζ (Nat.log 2 n) m P Q → a*Nat.log 2 n ≤ (P.card:ℝ) →
        Hierarchy μ r.p P Q J l j D R θ → θ ≤ ξ/48 →
      ∀ (k : ℕ) {ℓ : ℝ}, 0 < ℓ →
      let G := ordered μ r.p P J l j D R (velocity μ r.p)
      let X := oldTest μ r.p K ℓ L γ₀ C J l B n k
      (r.ν : Measure State).real (highDensity μ r.p P G n k K ℓ U ξ) ≤
        (r.ν : Measure State).real (flag (G 0) n k K) +
          (r.ν : Measure State).real (exceptional (G 0) n k K (ξ/48/2) P X) +
          M*(n:ℝ)^(-τ) := by
  obtain ⟨j,hj,_,h⟩ := current_bound_above hμ hp₀ hI hV hK hα hγ hξ ha hB hs 0
  exact ⟨j,hj,h⟩

end LPP.ReportMartingale
