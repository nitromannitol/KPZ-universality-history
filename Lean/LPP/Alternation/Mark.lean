module

public import LPP.Alternation.Basic

/-! # The competing deterministic tube restrictions for Lemma 7.6 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical

namespace LPP.Alternation
open Layer LocalKernel

/-- The two grid centers over a closed interval of layers. -/
structure Mark where
  start : ℤ
  stop : ℤ
  first : ℝ
  second : ℝ

/-- The original maximum uses the first tube throughout. The alternative
indexed by i uses the second tube only on interval i. -/
def allowed {ι : Type*} (v c W r : ℝ) (m : ι → Mark) (j : Option ι) : Set Site :=
  {z | ∀ i, layer z ∈ Icc (m i).start (m i).stop →
    |x v c W z - (if j = some i then (m i).second else (m i).first)| ≤ r/4 ∧
    (layer z = (m i).start →
      |x v c W z - (if j = some i then (m i).second else (m i).first)| ≤ r/50)}

end LPP.Alternation
