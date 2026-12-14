module

public import LPP.TwoSided.Integer
public import LPP.TwoSided.Increments
public import Mathlib.MeasureTheory.Measure.FiniteMeasurePi
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Independence of Brownian increments on disjoint real intervals -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal NNReal

namespace LPP.TwoSided
open BrownianGrid
open GaussianMax (normal)
open RecoveryBox (Index)

variable {n N : ℕ} {L r : ℝ} {ν : ProbabilityMeasure C(ℝ,ℝ)}

variable {ι : Type*}

theorem IsBrownian.disjoint_finite [Fintype ι] (h : IsBrownian ν) (a b : ι → ℝ)
    (ha : ∀ i, a i ≤ b i) (hd : Pairwise (fun i j => b i ≤ a j ∨ b j ≤ a i)) :
    iIndepFun (fun i (w : C(ℝ,ℝ)) => w (b i) - w (a i)) (ν : Measure C(ℝ,ℝ)) := by
  let low (n : ℕ) (x : ℝ) := ⌊(n:ℝ)*x⌋
  let u (n : ℕ) (i : ι) := ((low n (a i):ℝ)/n,(low n (b i):ℝ)/n)
  let t (i : ι) := (a i,b i)
  have ht (x : ℝ) : Tendsto (fun n => (low n x:ℝ)/n) atTop (𝓝 x) := by
    simpa only [LimitCut.layer_snap,id_eq,low] using
      LimitCut.tendsto_time (k:=id) tendsto_id (0:ℝ) 1 x 0
  have hu : Tendsto u atTop (𝓝 t) := tendsto_pi_nhds.mpr
    fun i => (ht _).prodMk_nhds (ht _)
  let X := fun (z : C(ℝ,ℝ) × (ι → ℝ × ℝ)) i => z.1 (z.2 i).2 - z.1 (z.2 i).1
  have hc (i : ι) : Continuous (fun z => X z i) :=
    (continuous_fst.eval ((continuous_apply i).comp continuous_snd).snd).sub
      (continuous_fst.eval ((continuous_apply i).comp continuous_snd).fst)
  have h₁ := moving_test (P:=fun _ => ν) (Q:=ν) (F:=X)
    tendsto_const_nhds hu (continuous_pi hc)
  have h₂ : Tendsto (fun n i => ν.map (fun w => X (w,u n) i))
      atTop (𝓝 (fun i => ν.map (fun w => X (w,t) i))) :=
    tendsto_pi_nhds.mpr fun i =>
      moving_test (P:=fun _ => ν) (Q:=ν) tendsto_const_nhds hu (hc i)
  have h₃ := (ProbabilityMeasure.continuous_pi.tendsto _).comp h₂
  have he := tendsto_nhds_unique_of_eventuallyEq h₁ h₃ (by
    filter_upwards [eventually_gt_atTop 0] with n hn
    have hl : Monotone (low n) := fun _ _ hx => Int.floor_mono
      (mul_le_mul_of_nonneg_left hx (Nat.cast_nonneg _))
    have hi : iIndepFun (fun i w => X (w,u n) i) (ν : Measure C(ℝ,ℝ)) :=
      h.integer_increments (Nat.cast_pos.mpr hn) (low n ∘ a) (low n ∘ b)
        (fun i => hl (ha i)) (fun _ _ hij => (hd hij).imp (@hl _ _) (@hl _ _))
    exact ProbabilityMeasure.toMeasure_injective
      (hi.map_fun_eq_pi_map (fun i =>
        ((hc i).comp (continuous_id.prodMk continuous_const)).measurable.aemeasurable)))
  rw [iIndepFun_iff_map_fun_eq_pi_map (by intro; fun_prop)]
  exact congrArg ProbabilityMeasure.toMeasure he

theorem IsBrownian.disjoint (h : IsBrownian ν) (a b : ι → ℝ)
    (ha : ∀ i, a i ≤ b i) (hd : Pairwise (fun i j => b i ≤ a j ∨ b j ≤ a i)) :
    iIndepFun (fun i (w : C(ℝ,ℝ)) => w (b i) - w (a i)) (ν : Measure C(ℝ,ℝ)) := by
  rw [iIndepFun_iff_finset]
  intro I
  exact h.disjoint_finite (fun i : I => a i) (fun i => b i) (fun i => ha i)
    (fun _ _ h' => hd (mt Subtype.ext h'))

end LPP.TwoSided
