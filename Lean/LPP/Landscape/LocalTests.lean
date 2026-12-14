module

public import LPP.Landscape.BrownianTests
public import LPP.Landscape.Universality
public import LPP.StripLaw.Lift

/-! # Theorem 14.1 using only local functions in T4 and the two forward Brownian tests -/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Landscape

variable {ν : ProbabilityMeasure Field} {airy : ProbabilityMeasure Sheet}

/-- T1 and T2 supply the remainder of T3. The independent completion of
the local functions realizes the full-field formulation of T4. -/
theorem limitProperties_iff_local :
    LimitProperties ν ↔ T1 ν ∧ ParabolicBox.T2 ν ∧ BrownianTests ν ∧ StripLaw.LocalT4 ν :=
  ⟨fun h => ⟨h.t1,h.t2,(t3_iff_tests h.t1 h.t2).mp h.t3,h.t4.local_functions⟩,
    fun ⟨ht,hp,h3,h4⟩ => ⟨ht,hp,(t3_iff_tests ht hp).mpr h3,h4.full_fields⟩⟩

/-- Theorem 14.1 for an arbitrary continuous random field. -/
theorem theorem14_1_local (hDOV : DOVInput airy)
    (hb : LandscapeBounds.Bounds hDOV.reference) (hi : DV.Input hDOV.reference)
    (hDZ : DZInput hDOV) (ht : T1 ν) (hp : ParabolicBox.T2 ν)
    (h3 : BrownianTests ν) (h4 : StripLaw.LocalT4 ν) : ν = hDOV.reference :=
  theorem14_1 hDOV hb hi hDZ (limitProperties_iff_local.mpr ⟨ht,hp,h3,h4⟩)

end LPP.Landscape
