module

public import LPP.ProfileTight.Uniform
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Tightness of interpolated arrays with uniform block estimates -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ProfileTight

open Landscape Directional

theorem tight {Ω : ℕ → Type*} [∀ n,MeasurableSpace (Ω n)] {L : ℕ → ℝ}
    (P : ∀ n, Measure (Ω n)) [∀ n, IsProbabilityMeasure (P n)]
    (X : ∀ n, ℤ → Ω n → ℝ) (hL : ∀ n,0<L n) (hm : ∀ n i, Measurable (X n i))
    (hz : ∀ n ω,X n 0 ω=0) {C : ℝ} (hC : 0<C)
    (hb : ∀ n (a : ℤ) (k : ℕ), eLpNorm (maximal (fun i => X n (a+i)) k)
      (ENNReal.ofReal 8) (P n) ≤ ENNReal.ofReal (C * Real.sqrt k)) :
    IsTightMeasureSet (range fun n => (P n).map (fun ω => path (L n) (fun i => X n i ω))) := by
  apply isTightMeasureSet_iff_exists_isCompact_measure_compl_le.mpr
  intro ε hε
  obtain ⟨δ,hδ0,hδ⟩ := ENNReal.exists_pos_sum_of_countable hε.ne' (ℕ × ℕ)
  choose A h hh hu using fun j : ℕ × ℕ => uniform hC (windows.isCompact j.1)
    (show 0 < (δ j : ℝ) by exact_mod_cast hδ0 j) (tol_pos j.2)
  have hc := compact A hh
  refine ⟨_,hc,?_⟩
  rintro _ ⟨n,rfl⟩
  let F (ω : Ω n) := path (L n) (fun i => X n i ω)
  have hF : Measurable F := (measurable_path _).comp (Measurable.of_eval (hm n))
  rw [Measure.map_apply hF hc.isClosed.measurableSet.compl]
  let E (j : ℕ × ℕ) := {ω | ¬Bounds (windows j.1) (A j) (h j) (tol j.2) (F ω)}
  have hsub : F ⁻¹' (family A h)ᶜ ⊆ ⋃ j, E j := by
    intro ω hω
    by_contra he
    exact hω (fun j => Classical.byContradiction fun hj => he (mem_iUnion.mpr ⟨j,hj⟩))
  refine (measure_mono hsub).trans ((measure_iUnion_le _).trans ((tsum_le_tsum ?_).trans hδ.le))
  intro j
  exact (ENNReal.toReal_le_toReal (measure_ne_top (P n) (E j)) ENNReal.coe_ne_top).mp
    (by rw [ENNReal.coe_toReal]; exact hu j (hL n) (P n) (X n) (hz n) (hb n))

end LPP.ProfileTight
