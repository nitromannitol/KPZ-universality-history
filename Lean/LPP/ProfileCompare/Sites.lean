module

public import LPP.ProfileCompare.Restrict
public import LPP.ProfileTight.Basic
public import LPP.TwoSided.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Profile tests at a finite list of grid points and the origin, p. 150 -/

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

def origin (n : ℕ) : Index n := ⟨0,Finset.mem_Icc.mpr (by omega)⟩

def slots (p : ι → Index n) : Option ι → Index n
  | none => origin n
  | some i => p i

def weights (b : ι → ℝ) (u : ℝ) : Option ι → ℝ
  | none => u
  | some i => -b i

def payoff (p : ι → Index n) (b : ι → ℝ) (u : ℝ) (x : Index n → ℝ) : ℝ :=
  max u (peak (fun i => -b i) (x ∘ p))

theorem measurable_payoff (p : ι → Index n) (b : ι → ℝ) (u : ℝ) :
    Measurable (payoff p b u) :=
  measurable_const.max ((measurable_peak _).comp
    (Measurable.of_eval (fun i => measurable_pi_apply (p i))))

theorem payoff_eq (p : ι → Index n) (b : ι → ℝ) (u : ℝ) {x : Index n → ℝ}
    (hx : x (origin n) = 0) :
    payoff p b u x = peak (weights b u) (x ∘ slots p) := by
  apply le_antisymm
  · refine max_le ?_ (peak_le _ _ fun i => le_peak (weights b u) (x ∘ slots p) (some i))
    simpa only [Function.comp_apply,slots,hx,weights,zero_add] using
      le_peak (weights b u) (x ∘ slots p) none
  · refine peak_le _ _ ?_
    rintro (_|i)
    · change x (origin n) + u ≤ _
      rw [hx,zero_add]
      exact le_max_left ..
    · exact (le_peak (fun j => -b j) (x ∘ p) i).trans (le_max_right ..)

def sites (L : ℝ) (p : ι → Index n) (i : ι) : ℝ := ((p i).val:ℝ) / L

def rescale (L : ℝ) (X : Ω → Index n → ℝ) (ω : Ω) (j : Index n) := X ω j / Real.sqrt L

theorem measurable_rescale (L : ℝ) {X : Ω → Index n → ℝ} (hm : Measurable X) :
    Measurable (rescale L X) :=
  Measurable.of_eval fun i => ((measurable_pi_apply i).comp hm).div_const _

omit [MeasurableSpace Ω] in
theorem payoff_rescale (hL : 0 < L) (p : ι → Index n) (b : ι → ℝ) (u : ℝ)
    {X : Ω → Index n → ℝ} (hx : ∀ ω, X ω (origin n) = 0) (ω : Ω) :
    payoff p b u (rescale L X ω) =
      peak (fun i => weights b u i * Real.sqrt L) (X ω ∘ slots p) / Real.sqrt L := by
  have hs := Real.sqrt_pos.mpr hL
  rw [payoff_eq (x:=rescale L X ω) _ _ _ (by simp [rescale,hx]),← BlockMaximum.peak_div _ _ hs]
  simp only [mul_div_cancel_right₀ _ hs.ne']
  rfl

theorem integral_pay {ν : Law} {X : Ω → Index n → ℝ}
    (hL : 0 < L) (hm : Measurable X) (hi : ∀ j, Integrable (fun ω => X ω j) P)
    (hx : ∀ ω, X ω (origin n) = 0)
    (hg : (ν : Measure Curve).map (grid L n) = P.map (rescale L X))
    (p : ι → Index n) (b : ι → ℝ) (u : ℝ) :
    Integrable (pay (sites L p) b u) (ν : Measure Curve) ∧
      (∫ M, pay (sites L p) b u M ∂(ν : Measure Curve)) =
      (∫ ω, peak (fun i => weights b u i * Real.sqrt L) (X ω ∘ slots p) ∂P) / Real.sqrt L := by
  have mf := measurable_payoff p b u
  have mg := TwoSided.measurable_grid L n
  have mr := measurable_rescale L hm
  have he : pay (sites L p) b u = payoff p b u ∘ grid L n := rfl
  have hs : payoff p b u ∘ rescale L X = fun ω =>
      peak (fun i => weights b u i * Real.sqrt L) (X ω ∘ slots p) / Real.sqrt L :=
    funext (payoff_rescale hL p b u hx)
  rw [he]
  constructor
  · rw [← integrable_map_measure mf.aestronglyMeasurable mg.aemeasurable,
      hg,integrable_map_measure mf.aestronglyMeasurable mr.aemeasurable,hs]
    exact (integrable_peak (Y:=fun ω => X ω ∘ slots p) _
      (Measurable.of_eval fun i => (measurable_pi_apply _).comp hm)
      (fun i => hi _)).div_const _
  · rw [show (∫ M, (payoff p b u ∘ grid L n) M ∂(ν : Measure Curve)) =
          ∫ x, payoff p b u x ∂(ν : Measure Curve).map (grid L n) from
        (integral_map mg.aemeasurable mf.aestronglyMeasurable).symm,
      hg,integral_map mr.aemeasurable mf.aestronglyMeasurable,← integral_div]
    exact integral_congr_ae (ae_of_all _ (payoff_rescale hL p b u hx))

end LPP.ProfileCompare
