module

public import LPP.Deficit.Chain
public import LPP.Growth.BoostIndependent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Independence across the counted layers, p. 97 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Deficit
open Layer Priced Shape LowerTail Directional Contact Slab
open scoped Classical


open ProbabilityTheory
variable {a b : Site} (d q A : ℝ) (h : a ≤ b)

theorem score_local {ω η : Site → ℝ}
    (he : ∀ x, layer x ∈ Ioc (layer a) (layer b) → ω x = η x) :
    score d q A h ω = score d q A h η := by
  refine congrArg (· / A) (K_congr h ?_)
  intro π
  rw [Path.centeredArrival,Path.centeredArrival,arrival_sum,arrival_sum]
  congr 2
  refine Finset.sum_congr rfl fun r hr => he _ ?_
  simpa only [layer_site,mem_Ioc,Finset.mem_Ioc] using hr

theorem same_layer {z : Site} (hz : layer z = 0) (n : ℕ) :
    layer (point a b z n) = layer (point a b 0 n) := by
  rw [point_translate]
  simp only [layer,Prod.fst_add,Prod.snd_add] at hz ⊢
  omega

theorem total_local {z : Site} (hz : layer z = 0) (n : ℕ) {ω η : Site → ℝ}
    (he : ∀ x, layer x ≤ layer (point a b 0 n) → ω x = η x) :
    total d q A h z n ω = total d q A h z n η := by
  refine Finset.sum_congr rfl fun i hi => score_local d q A (step_le h z i) fun x hx => he x ?_
  have hl := layer_mono (monotone_nat_of_le_succ (step_le h z) (show i+1 ≤ n from Finset.mem_range.mp hi))
  rw [same_layer hz n] at hl
  exact hx.2.trans hl

theorem next_local {z : Site} (hz : layer z = 0) (n : ℕ) {ω η : Site → ℝ}
    (he : ∀ x, layer (point a b 0 n) < layer x → ω x = η x) :
    oneScore d q A h z n ω = oneScore d q A h z n η := by
  apply score_local
  intro x hx
  apply he
  rw [← same_layer hz]
  exact hx.1

theorem indep_next (μ : Measure ℝ) [IsProbabilityMeasure μ] {z : Site} (hz : layer z = 0)
    (n : ℕ) : IndepFun (fun ω => total d q A h 0 n ω - total d q A h z n ω)
    (fun ω => oneScore d q A h 0 n ω - oneScore d q A h z n ω) (iid μ) := by
  refine indepFun_iff_measure_inter_preimage_eq_mul.mpr ?_
  intro F E hF hE
  have he := Growth.iid_inter_disjoint_sites μ
    (S := {x | layer x ≤ layer (point a b 0 n)}) (T := {x | layer (point a b 0 n) < layer x})
    (Set.disjoint_left.mpr fun x hx hy => not_lt_of_ge (show layer x ≤ layer (point a b 0 n) from hx) hy)
    (hF.preimage ((measurable_total d q A h 0 n).sub (measurable_total d q A h z n)))
    (hE.preimage ((measurable_score d q A (step_le h 0 n)).sub
      (measurable_score d q A (step_le h z n))))
    (fun ω η hh => by
      simp only [mem_preimage,Pi.sub_apply,total_local d q A h (z:=0) rfl n hh,total_local d q A h hz n hh])
    (fun ω η hh => by
      have h₁ := next_local d q A h (z:=0) rfl n hh
      have h₂ := next_local d q A h hz n hh
      unfold oneScore at h₁ h₂
      simp only [mem_preimage,Pi.sub_apply,h₁,h₂])
  have hh := congrArg ENNReal.ofReal he
  rwa [ENNReal.ofReal_mul measureReal_nonneg,ofReal_measureReal,
    ofReal_measureReal,ofReal_measureReal] at hh

end LPP.Deficit
