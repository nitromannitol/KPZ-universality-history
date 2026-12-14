module

public import LPP.FixedSlope.Variance
public import LPP.GaussianProjection.Proposition
public import LPP.Truncated.Loss
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Integrating the comparison over the independent slab, p. 141 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal NNReal Classical Topology
namespace LPP.FixedSlope
open Stationary Profile RecoveryBox GaussianMax BlockMaximum

variable {ι β Ω : Type*} [Fintype ι] [Fintype β] [Nonempty ι] [Nonempty β]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {a k : ℕ} {s B A D d : ℝ} {X : ℤ → Ω → ℝ}

open BrownianGrid (Edge)
open Shape (simplex)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v e p r R C n γ K F : ℝ}
    {j T : ℤ}

variable {Ω' : Type*} [MeasurableSpace Ω'] {P' : Measure Ω'} [IsProbabilityMeasure P']
    {Y : ℤ → Ω' → ℝ} {u : Ω → Index a → ℝ}

theorem int_expect (h : Control P' Y B) (hu : Measurable u)
    (hi : ∀ i, Integrable (fun ω => u ω i) P) :
    Integrable (fun ω => expect P' Y (u ω)) P := by
  have hx : Measurable (fun z : Ω × Ω' => fun i : Index a => Y i.val z.2 + u z.1 i) :=
    Measurable.of_eval fun i =>
      ((h.meas i.val).comp measurable_snd).add (((measurable_pi_apply i).comp hu).comp measurable_fst)
  have ht := integrable_peak (P:=P.prod P') 0 hx
    (fun i => ((h.int i.val).comp_snd _).add ((hi i).comp_fst _))
  have he (ω : Ω) (x : Ω') :
      peak (0 : Index a → ℝ) (fun i => Y i.val x + u ω i) =
      peak (u ω) (fun i => Y i.val x) := by simp [peak]
  simpa only [expect,he] using ht.integral_prod_left

theorem average (hx : Control P X B) (hy : Control P' Y A)
    {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀} [IsProbabilityMeasure P₀]
    {u : Ω₀ → Index a → ℝ} (hu : Measurable u) (hi : ∀ i, Integrable (fun ω => u ω i) P₀)
    (h : ∀ c : Index a → ℝ, |expect P X c - expect P' Y c| ≤ K) :
    |(∫ ω, expect P X (u ω) ∂P₀) - (∫ ω, expect P' Y (u ω) ∂P₀)| ≤ K := by
  refine (integral_error (int_expect hx hu hi) (int_expect hy hu hi) (integrable_const K)
    (ae_of_all _ fun _ => h _)).trans ?_
  simp

open Truncated (Fits offset)

def base (μ : Measure ℝ) [IsProbabilityMeasure μ] (d r : ℝ) (hf : Fits T j a)
    (ω : Site → ℝ) : Index a → ℝ := fun i => r*offset μ d d hf ω i

theorem base_measurable (μ : Measure ℝ) [IsProbabilityMeasure μ] (d r : ℝ) (hf : Fits T j a) :
    Measurable (base μ d r hf) :=
  Measurable.of_eval fun i => (Truncated.measurable_offset_apply μ d d hf i).const_mul _

theorem base_integrable (hμ : ConditionB μ) (d r : ℝ) (hT : 0 < T) (hf : Fits T j a)
    (i : Index a) : Integrable (fun ω => base μ d r hf ω i) (iid μ) :=
  (Truncated.integrable_offset hμ d d hT hf i).const_mul _

theorem scaled_peak (hr : 0 < r) (u y : ι → ℝ) :
    peak (fun i => r*u i) (fun i => r*y i) = r * peak u y := by
  simpa only [div_inv_eq_mul, mul_comm _ r] using peak_div u y (inv_pos.mpr hr)

theorem gaussian_eq (μ : Measure ℝ) [IsProbabilityMeasure μ] (d p : ℝ)
    (hr : 0 < r) (hn : r^2*n=1) (hf : Fits T j a) :
    GaussianProjection.F (iid μ) (base μ d r hf) r (ReportRatio.D μ d) n p =
      r * (∫ ω, expect (normal (Edge a)) (brownian a (ReportRatio.D μ d))
        (offset μ d (d+r*p) hf ω) ∂iid μ) := by
  have hn' : n ≠ 0 := by intro h; rw [h,mul_zero] at hn; exact zero_ne_one hn
  rw [GaussianProjection.F,← integral_const_mul]
  refine integral_congr_ae (ae_of_all _ fun ω => ?_)
  dsimp only
  rw [expect,← integral_const_mul]
  refine integral_congr_ae (ae_of_all _ fun x => ?_)
  dsimp only
  rw [← scaled_peak hr,GaussianProjection.value]
  congr 1
  · funext i
    simp only [base,offset]
    field_simp
    linear_combination -(p*(i.val:ℝ)) * hn
  funext i
  simp only [brownian,mul_assoc]

end LPP.FixedSlope
