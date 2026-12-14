module

public import LPP.StripLaw.Resample
public import LPP.ParabolicBox.Basic
public import LPP.LimitCut.Point
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Agreement over a whole interval of starts, pp. 149–150 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.StripLaw

open Landscape TightGrid LimitCut

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b h r y : ℝ}
  {N : ℕ} {S : Finset ℝ}

open ParabolicBox

def Matches (hh : 0 < h) (r : ℝ) (y : S) (M : Family S) : Prop :=
  ∀ z : ℝ, |z| ≤ r/2 →
    kh hh (M none) (y+z,y) = kh hh (M (some y)) (y+z,y)

theorem continuous_kh (hh : 0 < h) : Continuous (kh hh) :=
  (continuous_scaleSheet _).comp (continuous_slice _)

theorem isClosed_matches (hh : 0 < h) (r : ℝ) (y : S) :
    IsClosed {M : Family S | Matches hh r y M} := by
  simp only [Matches,ofPred_forall]
  refine isClosed_iInter fun z => isClosed_iInter fun _ => isClosed_eq ?_ ?_
  · exact (continuous_eval_const _).comp ((continuous_kh hh).comp (continuous_apply _))
  exact (continuous_eval_const _).comp ((continuous_kh hh).comp (continuous_apply _))

def successful (N : ℕ) (v α β d b h r : ℝ) (y : S) (ω : Site → ℝ) : Prop :=
  agree N v α β d b h r y
    (array N v β h r (S:=S) none ω) (array N v β h r (some y) ω)

theorem successful_le {E : Set (Site → ℝ)} (hE : MeasurableSet E)
    (he : ∀ ω ∈ E, ∀ η ∈ E, EqOn ω η (strip N v β h r y) → agree N v α β d b h r y ω η)
    (a : S) (ha : (a:ℝ) = y) :
    (iid μ).real {ω | ¬ successful N v α β d b h r a ω} ≤ 2*(iid μ).real Eᶜ := by
  subst y
  let X (i : Option ↥S) := array N v β h r i
  have hd (i : Option ↥S) : (iid μ).real (X i ⁻¹' Eᶜ) = (iid μ).real Eᶜ :=
    (array_preserving μ N v β h r i).measureReal_preimage hE.compl.nullMeasurableSet
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans
    ((measureReal_union_le (X none ⁻¹' Eᶜ) (X (some a) ⁻¹' Eᶜ)).trans_eq
      (by rw [hd,hd,two_mul]))
  intro ω hω
  by_contra hn
  obtain ⟨h₁,h₂⟩ := not_or.mp hn
  exact hω (he (X none ω) (not_not.mp h₁) (X (some a) ω) (not_not.mp h₂) (array_eqOn ..))

theorem matches_of_tendsto {k : ℕ → ℕ} (hk : Tendsto k atTop atTop)
    (hβ : 0 < β) (hh : 0 < h) (y : S) {ω : ℕ → Site → ℝ} {M : Family S}
    (hs : ∀ n, successful (k n) v α β d b h r y (ω n))
    (ht : Tendsto (fun n => copies (k n) v α β d b h r S (ω n)) atTop (𝓝 M)) :
    Matches hh r y M := by
  intro z hz
  rw [kh_apply,kh_apply]
  apply congrArg (h^((-1:ℝ)/3) * ·)
  let x := h^(2/3:ℝ)*((y:ℝ)+z)
  let u := h^(2/3:ℝ)*(y:ℝ)
  have hu (i : Option ↥S) := tendsto_value
    (M:=M i) (A:=fun n => snap (k n) v β 0 x) (W:=fun n => snap (k n) v β h u)
    (α:=α) (d:=d) (b:=b) (f:=fun n => array (k n) v β h r i (ω n))
    hk hβ (tendsto_pi_nhds.mp ht i) hh
    (tendsto_time hk v β 0 x) (tendsto_time hk v β h u)
    (tendsto_pos hk hβ v 0 x) (tendsto_pos hk hβ v h u)
  exact tendsto_nhds_unique ((hu none).congr' (Eventually.of_forall
    fun n => hs n z hz)) (hu (some y))

end LPP.StripLaw
