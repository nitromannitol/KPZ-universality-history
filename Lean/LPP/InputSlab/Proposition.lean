module

public import LPP.InputSlab.Limit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Joint convergence to an independent input and limiting slab, p. 151 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal

namespace LPP.InputSlab
open Landscape Layer TightGrid Stationary Profile
open StartLaw (array)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {N : ℕ}
  {v α β d b h v' : ℝ} {i j : ℤ} {ω η : Site → ℝ}

variable {ν : ProbabilityMeasure Landscape.Field} {k : ℕ → ℕ}
  {P : ProbabilityMeasure C(ℝ,ℝ)}

theorem joint_limit {u : ℕ → ℝ} (r : ∀ n, Realization μ (u n))
    {F : ℕ → State → C(ℝ,ℝ)} (hm : ∀ n, Measurable (F n))
    (hf : ∀ n s t, H 0 s = H 0 t → F n s = F n t)
    (hF : Tendsto (fun n => (r n).ν.map (F n)) atTop (𝓝 P))
    (hk : Tendsto k atTop atTop) (hh : 0 < h)
    (hν : Tendsto (fun n => fieldLaw μ v α β d b (k n)) atTop (𝓝 ν)) :
    Tendsto (fun n => (r n).ν.map (fun s => (F n s,slab (k n) v α β d b h (array s))))
      atTop (𝓝 (P.prod (ν.map (slice hh)))) := by
  have ht := (ProbabilityMeasure.continuous_prod.tendsto _).comp
    (hF.prodMk_nhds (slab_limit hk hh hν))
  exact ht.congr' (Eventually.of_forall fun n => (joint_law (r n) (k n) v α β d b h
    (hm n) (hf n)).symm)

end LPP.InputSlab
