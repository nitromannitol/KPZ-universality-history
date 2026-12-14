module

public import LPP.Alternation.Mark
public import LPP.LocalKernel.Measurable

/-! # Comparison of restricted scores at fixed endpoints, p. 99 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Comparison
open Layer Priced BlockDensity LocalKernel Alternation

/-- The alternative maximum lies close to the original one, and one
optimizer stays in the inner second tube over the changed interval. -/
def agrees {ι : Type*} (X : Prices) (s t : ℤ) (d q A ε v c W r : ℝ)
    (m : ι → Mark) (i : ι) : Set ArrayEnv :=
  {ω | let S := allowed v c W r m (some i)
       let V := value X s t S d q ω
       |V/A - value X s t (allowed v c W r m none) d q ω/A| ≤ 3*ε ∧
       ∃ l ∈ X.input, ∃ j ∈ X.output, ∃ π : Path (site l s) (site j t),
         Stays S π ∧ V = X.P l + π.centeredArrival ω d q + X.Q j ∧
         ∀ u : Site, π.Visits u → layer u ∈ Icc (m i).start (m i).stop →
           |x v c W u - (m i).second| ≤ r/8}

end LPP.Comparison
