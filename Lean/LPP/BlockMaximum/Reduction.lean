module

public import LPP.BlockMaximum.Partition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Replacing the maximum by a maximum over selected coordinates -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal NNReal Classical Topology
namespace LPP.BlockMaximum
open Stationary Profile RecoveryBox GaussianMax

variable {ι β Ω : Type*} [Fintype ι] [Fintype β] [Nonempty ι] [Nonempty β]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {n k : ℕ} {s B A D d : ℝ} {X : ℤ → Ω → ℝ}

variable {c : Index n → ℝ} {r : β → Index n}

/-- We only use eighth moments in the reduction to a short vector. -/
structure Control (P : Measure Ω) (X : ℤ → Ω → ℝ) (B : ℝ) : Prop where
  nonneg : 0 ≤ B
  meas : ∀ i, Measurable (X i)
  int : ∀ i, Integrable (X i) P
  bound : ∀ (a : ℤ) (k : ℕ), ∃ U : Ω → ℝ,
    (∀ ω i, |i-a| ≤ (k:ℤ) → |X i ω-X a ω| ≤ U ω) ∧
    eLpNorm U (ENNReal.ofReal 8) P ≤ ENNReal.ofReal (B * Real.sqrt k)

def expect (P : Measure Ω) (X : ℤ → Ω → ℝ) (c : Index n → ℝ) : ℝ :=
  ∫ ω, peak c (fun i => X i.val ω) ∂P

def select (P : Measure Ω) (X : ℤ → Ω → ℝ) (c : Index n → ℝ) (r : β → Index n) : ℝ :=
  ∫ ω, peak (c ∘ r) (fun b => X (r b).val ω) ∂P

omit [MeasurableSpace Ω] in
theorem Covers.point (hr : Covers c r k) (ω : Ω) {U : β → Ω → ℝ}
    (h : ∀ a ω i, |i-(r a).val| ≤ (k:ℤ) → |X i ω-X (r a).val ω| ≤ U a ω) :
    ∃ b, |peak c (fun i => X i.val ω) - peak (c ∘ r) (fun a => X (r a).val ω)| ≤ U b ω := by
  obtain ⟨i,_,hi⟩ := Finset.exists_mem_eq_sup' Finset.univ_nonempty
    (fun i : Index n => X i.val ω + c i)
  obtain ⟨b,hb,hc⟩ := hr i
  have hle : peak (c ∘ r) (fun a => X (r a).val ω) ≤ peak c (fun i => X i.val ω) :=
    Finset.sup'_le _ _ fun a _ => Finset.le_sup'
      (f:=fun j : Index n => X j.val ω + c j) (Finset.mem_univ (r a))
  have hl : X (r b).val ω + c (r b) ≤ peak (c ∘ r) (fun a => X (r a).val ω) :=
    Finset.le_sup' (f:=fun a => X (r a).val ω + c (r a)) (Finset.mem_univ b)
  refine ⟨b,?_⟩
  rw [abs_of_nonneg (sub_nonneg.mpr hle)]
  have hx : peak c (fun i => X i.val ω) = X i.val ω + c i := hi
  linarith only [hx,hc,hl,(abs_le.mp (h b ω _ hb)).2]

theorem Control.error (hx : Control P X B) (hr : Covers c r k) :
    |expect P X c - select P X c r| ≤ (Fintype.card β:ℝ)^((1:ℝ)/8)*(B*Real.sqrt k) := by
  have hm : Measurable (fun ω => fun i : Index n => X i.val ω) :=
    Measurable.of_eval fun i => hx.meas i.val
  have hm' : Measurable (fun ω => fun b => X (r b).val ω) :=
    Measurable.of_eval fun b => hx.meas (r b).val
  rw [expect,select,← integral_sub (integrable_peak c hm (fun i => hx.int i.val))
    (integrable_peak (c ∘ r) hm' (fun b => hx.int (r b).val))]
  choose U hU hu using fun b => hx.bound (r b).val k
  exact max_mean (mul_nonneg hx.nonneg (Real.sqrt_nonneg _))
    (((measurable_peak c).comp hm).sub ((measurable_peak (c ∘ r)).comp hm'))
    (fun ω => hr.point ω hU) hu

end LPP.BlockMaximum
