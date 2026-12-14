module

public import LPP.ParabolicPoint.Geometry
public import LPP.StartLaw.Pair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Prescribed pair estimate translated to moving start sites -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.ParabolicPoint
open Landscape

open FieldLimit TightGrid Layer Shape Contact NeighborWidth
variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b s t x y R : ℝ} {ν : ProbabilityMeasure Landscape.Field}
  {k : ℕ → ℕ} {a z : ℕ → Site}

private theorem K_add (d b : ℝ) (ω : Site → ℝ) {a z : Site} (h : a ≤ z) (r : Site) :
    K (translate r ω) d b h = K ω d b (add_le_add h (le_refl r)) := by
  simp only [K,arrival_eq_passage,passage_translate,translate,layer,Prod.fst_add,Prod.snd_add,
    Int.cast_add]
  ring

theorem aligned_tail (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ q : ℝ, |q| ≤ R →
      ∀ {a z : Site} (h : a ≤ z) (ht : 0 < duration a z),
      (z.1:ℝ)-a.1 = velocity μ q * duration a z → ∀ y : ℝ, 0 ≤ y →
      (iid μ).real {ω | y*A μ q ht < |K ω q (intercept (simplex μ) q) h|} ≤
        C * Real.exp (-c*y) := by
  obtain ⟨C,c,hC,hc,h⟩ := StartLaw.pair_tail hμ hR 0
  refine ⟨C,c,hC,hc,?_⟩
  intro q hq a z haz ht hal y hy
  have hi : StartLaw.Feasible (duration a z) z.1 a.1 := by
    rw [StartLaw.feasible_iff,duration,layer,layer]
    rw [Prod.le_def] at haz
    omega
  refine le_trans (le_of_eq ?_) (h q hq ht hi (by rw [hal,sub_self,abs_zero,zero_mul]) y hy)

  let r := site 0 (layer a)
  have ha : site a.1 0 + r = a := by ext <;> simp [r,site,layer]
  have hz : site z.1 (duration a z) + r = z := by
    ext <;> simp [r,site,duration,layer]
    ring
  have hm : MeasurableSet {ω | y*A μ q ht < |K ω q (intercept (simplex μ) q) hi|} :=
    isOpen_lt continuous_const (continuous_K _ _ hi).abs |>.measurableSet
  unfold Measure.real
  rw [← (iid_translate μ r).measure_preimage hm.nullMeasurableSet]
  congr 2
  ext ω
  simp only [mem_preimage,mem_ofPred_eq,K_add]
  simp only [ha,hz]

end LPP.ParabolicPoint
