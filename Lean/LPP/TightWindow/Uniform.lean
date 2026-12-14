module

public import LPP.TightWindow.Initial
public import LPP.TightGrid.Modulus
public import LPP.Landscape.Regularity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Bounds and moduli in probability on a fixed compact set, p. 146 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.TightWindow
open Landscape TightGrid Contact Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b R θ B η δ ε : ℝ}
    {ω : Site → ℝ} {N : ℕ} {a z : Site} {p q : Domain} {K : Set Domain}

theorem asymptotic (hμ : ConditionB μ) (hα : 0 < α) (hβ : 0 < β) (d : ℝ)
    (hK : IsCompact K) (hε : 0 < ε) (hδ : 0 < δ) :
    ∃ B η : ℝ, 0 < η ∧ ∀ᶠ N : ℕ in atTop,
      (iid μ).real {ω | ¬Bounds K B η δ (interpolant N (velocity μ d) α β d
        (intercept (simplex μ) d) ω)} ≤ ε := by
  obtain ⟨R,hm⟩ := margin hK
  have hr := DualRatio.local_ratio hμ
  obtain ⟨θ,ψ,c,_,_,_,hf⟩ := fixed_short hμ hr hα hβ d hm.large
  obtain ⟨B,_,hh⟩ := hf _ (half_pos hε)
  obtain ⟨η,hη,he⟩ := TightGrid.modulus hμ hr hα hβ d hm.large (half_pos hε) hδ
  refine ⟨B,η/3,by positivity,?_⟩
  filter_upwards [hh,he,eventually_small (velocity μ d) hβ hm.large hη] with N h₁ h₂ h
  refine le_trans ?_ (le_trans (measureReal_union_le _ _)
    ((add_le_add h₁ h₂).trans_eq (by ring)))
  refine measureReal_mono fun ω hω => ?_
  by_contra hnot
  have hu := not_or.mp hnot
  have hx := (not_not.mp hu.1).1
  have hy := not_not.mp hu.2
  exact hω ⟨fun _ hp => bounded h.toFine hm hp hx,fun _ hp _ hq he =>
    modulus h hm hp hq hy he⟩

theorem uniform (hμ : ConditionB μ) (hα : 0 < α) (hβ : 0 < β) (d : ℝ)
    (hK : IsCompact K) (hε : 0 < ε) (hδ : 0 < δ) :
    ∃ B η : ℝ, 0 < η ∧ ∀ N : ℕ,
      (iid μ).real {ω | ¬Bounds K B η δ (interpolant N (velocity μ d) α β d
        (intercept (simplex μ) d) ω)} ≤ ε := by
  obtain ⟨B,η,hη,h⟩ := asymptotic hμ hα hβ d hK hε hδ
  obtain ⟨m,hm⟩ := eventually_atTop.mp h
  obtain ⟨A,u,hu,hi⟩ := initial hK hδ m (velocity μ d) α β d (intercept (simplex μ) d)
  refine ⟨max A B,min u η,lt_min hu hη,fun N => ?_⟩
  rcases lt_or_ge N m with hN|hN
  · have hh := hμ.ae_weights.mono fun ω hω =>
      (hi N hN ω hω).mono (le_max_left A B) (min_le_left u η)
    rw [Measure.real,ae_iff.mp hh,ENNReal.toReal_zero]
    exact hε.le
  refine le_trans ?_ (hm N hN)
  exact measureReal_mono fun ω hω hh => hω (Bounds.mono hh
    (le_max_right A B) (min_le_right u η))

end LPP.TightWindow
