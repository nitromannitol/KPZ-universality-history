module

public import LPP.StrictCut.Tail
public import LPP.StrictCut.Strict
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Strict comparisons at the top face, §9.3 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.StrictCut
open Profile Stationary SeparationLaw

open Layer ReportGrid Directional Filter

/-- This event does not require fixing the family of retained cells in advance.
The admissible time scale can be any fixed sublinear power. -/
def AllCuts (μ : Measure ℝ) (k n : ℕ) (K β ℓ : ℝ) (σ : State) : Prop :=
  ∀ g : Grid, g.Valid → (g.T:ℝ) ≤ (n:ℝ)^β →
    ∀ o : Source, (o.1:ℝ) ≤ (n:ℝ)^K →
    ∀ c : Cell, point o ∈ g.cell c →
      (meeting k o σ → Strict μ k (cut g c) none ℓ σ) ∧
      (success μ k o σ → Strict μ k (cut g c) (some o) ℓ σ)

theorem displaced_age_finite (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (ν : ProbabilityMeasure State) (k : ℕ) {Y : ℝ} (hY : 0 ≤ Y) (E : Set State) :
    displaced μ ν k {r | (r.1.1:ℝ) ≤ Y ∧ r.2 ∈ E} ≠ ∞ := by
  have he : {r : Sample | (r.1.1:ℝ) ≤ Y ∧ r.2 ∈ E} = {r | r.1.1 ≤ ⌊Y⌋₊ ∧ r.2 ∈ E} := by
    ext r
    simp only [mem_ofPred,Nat.le_floor_iff hY]
  rw [he]
  exact ne_top_of_le_ne_top (ENNReal.mul_ne_top (by finiteness) (measure_ne_top _ _))
    (age_bound μ ν k ⌊Y⌋₊ E)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C K₀ β : ℝ}

/-- Equation (9.9). The result is uniform both in the input direction and
the choice of a terminal gap k in [n,n²]. In the displaced measure the age
bound is applied before comparing to the original probability measure. -/
theorem strict_cut (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hC : 0 < C) (hK : 4 < K₀) (hβ : β ∈ Ico (0:ℝ) 1) :
    ∃ η M : ℝ, 0 < η ∧ 0 < M ∧
    ∀ P : ℝ, 10+20*(K₀+5) < P*(η/(1+η)) →
    ∀ᶠ n : ℕ in atTop, ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State},
      RecoveringLaw (iidLaw μ) ν → (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) →
      MaxBound μ p ν C → ∀ {u : ℝ}, u ∈ Ioo (0:ℝ) 1 → DirectionalLimit ν u →
      ∀ k : ℕ, n ≤ k → k ≤ n^2 →
        let E := {σ | ¬ AllCuts μ k n (K₀+1) β ((n:ℝ)^(-P)) σ}
        (ν : Measure State).real E ≤ M*(n:ℝ)^(-(10:ℝ)) ∧
          (displaced μ ν k).real {r | (r.1.1:ℝ) ≤ (n:ℝ)^(K₀+1) ∧ r.2 ∈ E} ≤
            M*(n:ℝ)^(-(10:ℝ)) := by
  obtain ⟨η,U,hη,hU,hb⟩ := smallBall hμ
  obtain ⟨ω,B,hω,hB,hw⟩ := Contact.sublinear hμ hp₀ hI
  have hK' : 0 ≤ K₀+1 := by linarith
  obtain ⟨ε,_,hmarg⟩ := margins_eventually hμ hp₀ hI (half_pos hω.1) hβ
  refine ⟨η,4*(13+512*U),hη,by positivity,?_⟩
  intro P hP
  obtain ⟨L,hL,hready⟩ := ready_tail hμ hp₀ hI hC hK' hω.1 hB
    (fun p hp _ ht => (hw p hp ht).1) (half_lt_self hω.1) hU hb
    (show 0 < (10:ℝ) by norm_num) (show 10+7*(K₀+1) ≤ P*(η/(1+η)) by linarith)
  filter_upwards [eventually_ge_atTop (2:ℕ),hmarg,hready] with n hn hε h
  intro p hp ν hν hd hm u hu hlim k hk hk' E
  have hn' : 1 ≤ (n:ℝ) := by exact_mod_cast (by omega : 1 ≤ n)
  have hn₀ := zero_lt_one.trans_le hn'
  have hh : 0 ≤ (n:ℝ)^(K₀+1) := by positivity
  have hH : k ≤ ⌊(n:ℝ)^(K₀+1)⌋₊ := by
    rw [Nat.le_floor_iff hh]
    apply le_trans _ (Real.rpow_le_rpow_of_exponent_le hn' (show (2:ℝ) ≤ K₀+1 by linarith))
    norm_num
    exact_mod_cast hk'
  have he : E ⊆ {σ | ¬ Ready μ k n ⌊(n:ℝ)^(K₀+1)⌋₊
      (fraction (Contact.ρ μ p)) (ω/2) L ((n:ℝ)^(-P)) σ} := by
    intro σ hf hr
    apply hf
    intro g hg hg' o ho c hc
    have ht := (Nat.le_floor_iff hh).mpr ho
    exact ⟨hr.meeting hn hk hL hg (hε p hp g hg') hc ht,
      hr.success hn hk hH hg (hε p hp g hg') hc ht⟩
  obtain ⟨h₁,h₂⟩ := h p hp hν hd hm hu hlim k
  refine ⟨(measureReal_mono he).trans (h₁.trans
      (mul_le_mul_of_nonneg_right (by linarith only [hU]) (by positivity))),
    le_trans ?_ h₂⟩
  refine measureReal_mono ?_ (displaced_age_finite μ ν k hh _)
  exact fun _ hr => ⟨hr.1,he hr.2⟩

end LPP.StrictCut
