module

public import LPP.ProfileCompare.Sites
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # The two rescaled grid laws and the comparison of their expected maxima, p. 150 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.ProfileCompare
open GaussianMax RecoveryBox Profile Stationary
open BrownianGrid (Edge)
open Shape (simplex)

variable {ι κ Ω : Type} [Fintype ι] [Fintype κ] [Nonempty ι] [Nonempty κ]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {μ : Measure ℝ} [IsProbabilityMeasure μ] {v d L R u C γ : ℝ} {n : ℕ}

open ProfileIdentify
open TwoSided (grid)
open BlockMaximum (brownian)
open ReportRatio (D)

def stat (n : ℕ) (d : ℝ) (s : State) (i : Index n) := Z d i.val s

def gauss (n : ℕ) (a : ℝ) (x : Edge n → ℝ) (i : Index n) := brownian n a i.val x

theorem stat_measurable (n : ℕ) (d : ℝ) : Measurable (stat n d) :=
  Measurable.of_eval fun i => measurable_Z d i.val

theorem gauss_measurable (n : ℕ) (a : ℝ) : Measurable (gauss n a) :=
  Measurable.of_eval fun i => (BrownianGrid.measurable_W n i.val).const_mul _

def scaled (W : Law) (a : ℝ) : Law := W.map (fun w => Real.sqrt a • w)

theorem stat_law (hL : 0 < L) (r : Realization μ v) (d : ℝ) (n : ℕ) :
    (ProfileTight.law L d r.ν : Measure Curve).map (grid L n) =
    (r.ν : Measure State).map (rescale L (stat n d)) := by
  rw [ProfileTight.law,ProbabilityMeasure.toMeasure_map,Measure.map_map
    (TwoSided.measurable_grid ..) (ProfileTight.measurable_profile ..)]
  exact congrArg (r.ν : Measure State).map (funext fun s => funext fun i =>
    ProfileTight.profile_grid hL d s i.val)

theorem gauss_law {W : Law} (hW : TwoSided.IsBrownian W) (hL : 0 < L) (a : ℝ) (n : ℕ) :
    (scaled W a : Measure Curve).map (grid L n) =
    (normal (Edge n)).map (rescale L (gauss n a)) := by
  let g (x : Index n → ℝ) := Real.sqrt a • x
  have hg : Measurable g := by unfold g; fun_prop
  have hm : Measurable (fun w : Curve => Real.sqrt a • w) :=
    by fun_prop
  rw [scaled,ProbabilityMeasure.toMeasure_map,Measure.map_map (TwoSided.measurable_grid ..) hm]
  change (W : Measure Curve).map (g ∘ grid L n) = _
  rw [← Measure.map_map hg (TwoSided.measurable_grid ..),hW hL,
    Measure.map_map hg (TwoSided.measurable_walk ..)]
  refine congrArg (normal (Edge n)).map (funext fun x => funext fun i => ?_)
  change Real.sqrt a * (BrownianGrid.W n i.val x / Real.sqrt L) =
    Real.sqrt a * BrownianGrid.W n i.val x / Real.sqrt L
  ring

theorem stat_zero (n : ℕ) (d : ℝ) (s : State) : stat n d s (origin n) = 0 := Z_zero ..

theorem gauss_zero (n : ℕ) (a : ℝ) (x : Edge n → ℝ) : gauss n a x (origin n) = 0 := by
  simp [gauss,brownian,origin]

theorem pay_bound {W : Law} (hW : TwoSided.IsBrownian W) (hL : 0 < L)
    (r : Realization μ v) (d : ℝ)
    (h : ∀ c : Index n → ℝ, |BlockMaximum.expect (r.ν : Measure State) (Z d) c -
      BlockMaximum.expect (normal (Edge n)) (brownian n (D μ d)) c| ≤ C)
    (p : ι → Index n) (b : ι → ℝ) (u : ℝ) :
    let P := (ProfileTight.law L d r.ν : Measure Curve)
    let Q := (scaled W (D μ d) : Measure Curve)
    Integrable (pay (sites L p) b u) P ∧ Integrable (pay (sites L p) b u) Q ∧
      |(∫ M, pay (sites L p) b u M ∂P) - (∫ M, pay (sites L p) b u M ∂Q)| ≤
        C / Real.sqrt L := by
  have hx (j : Index n) : Integrable (fun s => stat n d s j) (r.ν : Measure State) :=
    integrable_Z r.integrable d j.val
  have hy (j : Index n) :
      Integrable (fun x => gauss n (D μ d) x j) (normal (Edge n)) :=
    (BrownianGrid.integrable_W n j.val).const_mul _
  obtain ⟨hi,he⟩ := integral_pay hL (stat_measurable n d) hx (stat_zero n d)
    (stat_law hL r d n) p b u
  obtain ⟨hj,hf⟩ := integral_pay hL (gauss_measurable n (D μ d)) hy (gauss_zero n (D μ d))
    (gauss_law hW hL (D μ d) n) p b u
  refine ⟨hi,hj,?_⟩
  rw [he,hf,← sub_div,abs_div,abs_of_nonneg (Real.sqrt_nonneg _)]
  exact div_le_div_of_nonneg_right (compare (stat_measurable n d) hx
    (gauss_measurable n (D μ d)) hy h (slots p) (fun i => weights b u i * Real.sqrt L))
    (Real.sqrt_nonneg _)

end LPP.ProfileCompare
