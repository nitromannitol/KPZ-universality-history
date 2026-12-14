module

public import LPP.HeightChange.Integrable
public import LPP.Landscape.Equilibrium

/-! # A reduced Brownian input criterion for T3 on p. 144 -/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Landscape
open Evolution TwoSided

/-- Only the two forward identities for a single standard two-sided
Brownian law, scaled to variance rate two by `input`. -/
def BrownianTests (ν : ProbabilityMeasure Field) : Prop :=
  ∀ {h : ℝ} (hh : 0 < h) (m : ℝ),
    ((law : Measure Curve).prod (ν : Measure Field)).map (increments hh m) =
      (law.map (input m) : Measure Curve) ∧
    (∫ z, Drift.atZero hh m z ∂((law : Measure Curve).prod (ν : Measure Field))) = h*m^2/4

variable {ν : ProbabilityMeasure Field}

/-- The extra localization, integrability, and transposed-kernel conclusions
in the internal version of T3 follow from T1, T2, and the two identities. -/
theorem t3_iff_tests (ht : T1 ν) (hp : ParabolicBox.T2 ν) : T3 ν ↔ BrownianTests ν := by
  constructor
  · intro h _ hh m
    have he := h.forward isBrownian_law hh m
    exact ⟨he.stationary,he.mean⟩
  · intro h
    apply t3_of_forward ht
    intro W hW t htime m
    have hw := hW.unique isBrownian_law
    subst W
    exact ⟨localized hp isBrownian_law htime m, (h htime m).1,
      HeightChange.integrable_zero isBrownian_law hp htime m, (h htime m).2⟩

end LPP.Landscape
