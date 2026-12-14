module

public import LPP.ReportMartingale.Frame
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Simultaneous center and offsets before the choice of the shift -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open ReportGrid Stationary ReportAges ReportRadius Frequency InnerBox
open Reports ReportLaw ReportMarks TestLayers BlockDensity Walk Profile

namespace Controls

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ V α K ξ a : ℝ}

theorem select (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hV : 0 < V)
    (hK : 1 ≤ K) (hξ : 0 < ξ) (ha : 0 < a) (l : ℕ) :
    ∃ (d : Controls) (I : ℕ), d.Ready l ∧ ∀ {n : ℕ}, 2 ≤ n → ∀ {v : ℝ}
      (r : Realization μ v), r.p ∈ Icc p₀ p₁ → r.C ≤ V →
      ∀ {P : Finset ℕ}, (∀ i ∈ P, I ≤ i ∧ i ≤ Nat.log 2 n ∧ i ∈ records μ r.p α) →
      a*Nat.log 2 n ≤ (P.card:ℝ) → ∀ (G : ℕ → Grid),
      (∀ i ∈ P, (G i).Valid ∧ (G i).T = 2^i) →
      ∀ {g : Grid}, g.Valid → 16*g.T ≤ n → ∀ k : ℕ,
      ∀ {H : ℕ → Cell → Set ArrayEnv},
      Rare μ r.ν g n k K 10 (levelFailure μ G P 1 (ξ/576) (Finer.missed H)) →
      ∀ b, Rare μ r.ν g n k K 10 (levelFailure μ G P 1 (ξ/576) (d.events μ r.p G H b)) := by
  obtain ⟨b,hb,hreg⟩ := PieceTest.regularity hμ hp₀ hI hα hV
  have hρ : (0:ℝ) < 1/2048 := by norm_num
  have hγ : 0 < b/100 := by linarith only [hb.1]
  have hx : 0 < ξ/576 := by positivity
  have hD : (0:ℝ) < 10 := by norm_num
  obtain ⟨C₀,h₀,I₀,h₀'⟩ := hreg hK hρ hγ (by norm_num : (1:ℝ) ≤ 3) zero_lt_one hx ha hD
  let R := max (4*((2:ℝ)^l+3)) (8*C₀/b)
  have hR : 4*((2:ℝ)^l+3) ≤ R := le_max_left ..
  have hR' : 8*C₀ ≤ b*R := (div_le_iff₀' hb.1).mp (le_max_right ..)
  obtain ⟨C₁,h₁,I₁,h₁'⟩ := hreg hK hρ hγ (by linarith only [hR,pow_pos (by norm_num : (0:ℝ)<2) l] : 1 ≤ R+3) zero_lt_one hx ha hD
  let d : Controls := ⟨b,b/100,R,1/2048,C₁,C₀⟩
  have hr : d.Ready l := ⟨rfl,hb.1,⟨hγ.le,le_rfl⟩,h₀.le,h₁.le,hR,
    show 2*C₀ ≤ b*(R/4) by linarith only [hR']⟩
  refine ⟨d,max I₀ I₁,hr,?_⟩
  intro n hn v r hp hv P hP hs G hg g hu ht k H hH
  refine d.rare hH ?_ ?_
  · exact h₁' hn r hp hv (fun i hi =>
      ⟨(max_le_iff.mp (hP i hi).1).2,(hP i hi).2⟩) hs G hg _ hu ht k
  intro u
  exact h₀' hn r hp hv (fun i hi =>
    ⟨(max_le_iff.mp (hP i hi).1).1,(hP i hi).2⟩) hs G hg _ hu ht k

end Controls
end LPP.ReportMartingale
