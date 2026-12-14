module

public import LPP.LocalKernel.Measurable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Freezing the two outer parts of a path, p. 94 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.LocalKernel
open Layer Priced BlockDensity
open scoped Classical


variable {X : Prices} {s t u w i j l r : ℤ} {U V : Set Site} {d q : ℝ} {ω η : ArrayEnv}

def toCut (X : Prices) (l : ℤ) : Prices where
  input := X.input
  output := {l}
  input_ne := X.input_ne
  output_ne := Finset.singleton_nonempty _
  P := X.P
  Q := fun _ => 0

def fromCut (X : Prices) (r : ℤ) : Prices where
  input := {r}
  output := X.output
  input_ne := Finset.singleton_nonempty _
  output_ne := X.output_ne
  P := fun _ => 0
  Q := X.Q

theorem prefix_attained (h : Reach (toCut X l) s u U) (d q : ℝ) (ω : ArrayEnv) :
    ∃ i ∈ X.input, ∃ π : Path (site i s) (site l u), Stays U π ∧
      value (toCut X l) s u U d q ω = X.P i + π.centeredArrival ω d q := by
  obtain ⟨i,hi,j,hj,π,hπ,he⟩ := h.attained d q ω
  have hj' : j = l := Finset.mem_singleton.mp hj
  subst j
  exact ⟨i,hi,π,hπ,by simpa only [toCut,add_zero] using he⟩

theorem suffix_attained (h : Reach (fromCut X r) w t U) (d q : ℝ) (ω : ArrayEnv) :
    ∃ j ∈ X.output, ∃ π : Path (site r w) (site j t), Stays U π ∧
      value (fromCut X r) w t U d q ω = π.centeredArrival ω d q + X.Q j := by
  obtain ⟨i,hi,j,hj,π,hπ,he⟩ := h.attained d q ω
  have hi' : i = r := Finset.mem_singleton.mp hi
  subst i
  exact ⟨j,hj,π,hπ,by simpa only [fromCut,zero_add] using he⟩

theorem prefix_le (d q : ℝ) (ω : ArrayEnv) (hi : i ∈ X.input)
    {π : Path (site i s) (site l u)} (hπ : Stays U π) :
    X.P i + π.centeredArrival ω d q ≤ value (toCut X l) s u U d q ω := by
  simpa only [toCut,add_zero] using le_value (X:=toCut X l) d q ω hi
    (Finset.mem_singleton_self l) hπ

theorem suffix_le (d q : ℝ) (ω : ArrayEnv) (hj : j ∈ X.output)
    {π : Path (site r w) (site j t)} (hπ : Stays U π) :
    π.centeredArrival ω d q + X.Q j ≤ value (fromCut X r) w t U d q ω := by
  simpa only [fromCut,zero_add] using le_value (X:=fromCut X r) d q ω
    (Finset.mem_singleton_self r) hj hπ

def first (X : Prices) (s u : ℤ) (U : Set Site) (I : Finset ℤ) : Finset ℤ :=
  I.filter fun l => Reach (toCut X l) s u U

def last (X : Prices) (w t : ℤ) (U : Set Site) (J : Finset ℤ) : Finset ℤ :=
  J.filter fun r => Reach (fromCut X r) w t U

variable {I J : Finset ℤ}

/-- Both lists only retain stations admitting an outer piece. -/
def middle (d q : ℝ) (ω : ArrayEnv) (hi : (first X s u U I).Nonempty)
    (hj : (last X w t U J).Nonempty) : Prices where
  input := first X s u U I
  output := last X w t U J
  input_ne := hi
  output_ne := hj
  P l := value (toCut X l) s u U d q ω
  Q r := value (fromCut X r) w t U d q ω

theorem prefix_splice (d q : ℝ) (ω η : ArrayEnv)
    (π : Path (site i s) (site l u)) :
    π.centeredArrival (splice (layers u w) (ω,η)) d q = π.centeredArrival ω d q := by
  have h : Stays Set.univ π := fun _ _ => trivial
  refine h.score d q fun a _ ha => ite_eq_right ?_
  exact fun hx => ha.2.not_gt hx.1

theorem suffix_splice (d q : ℝ) (ω η : ArrayEnv) (π : Path (site r w) (site j t)) :
    π.centeredArrival (splice (layers u w) (ω,η)) d q = π.centeredArrival ω d q := by
  have h : Stays Set.univ π := fun _ _ => trivial
  refine h.score d q fun a _ ha => ite_eq_right ?_
  exact fun hx => hx.2.not_gt ha.1

theorem middle_splice (d q : ℝ) (ω η : ArrayEnv) (π : Path (site l u) (site r w)) :
    π.centeredArrival (splice (layers u w) (ω,η)) d q = π.centeredArrival η d q := by
  have h : Stays Set.univ π := fun _ _ => trivial
  exact h.score d q fun _ _ ha => ite_eq_left ha

end LPP.LocalKernel
