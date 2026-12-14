module

public import LPP.Slab.DeficitBoundary
public import LPP.Slab.Deficit
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-! # Endpoints of a small positive deficit sublevel, (6.13), p. 77 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Shape LowerTail Directional

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p x l r s : ℝ}

/-- A positive deficit level cannot be attained in the open interval
between two of its points. The tangent there would have to be horizontal. -/
theorem deficit_lt_between (hμ : ConditionB μ) (hl : 0 ≤ l) (hs : 0 < s)
    (hl' : deficit μ p l ≤ s) (hr' : deficit μ p r ≤ s) (hx : x ∈ Ioo l r) :
    deficit μ p x < s := by
  have hx' := hl.trans_lt hx.1
  have hr := hx'.trans hx.2
  by_contra! h
  have hd : deriv (crossSection μ) x = p := by
    rcases lt_trichotomy (deriv (crossSection μ) x) p with hp | hp | hp
    · exfalso
      linarith only [h,hr',deficit_tangent_deriv hμ hx' p hr.le,
        mul_pos (sub_pos.mpr hp) (sub_pos.mpr hx.2)]
    · exact hp
    · exfalso
      linarith only [h,hl',deficit_tangent_deriv hμ hx' p hl,
        mul_pos (sub_pos.mpr hp) (sub_pos.mpr hx.1)]
  have hc := (deriv_crossSection_supports hμ (sublevel_estimates hμ) hx').contact hx'.le
  rw [hd] at hc
  exact hs.not_ge (h.trans hc.2.le)

/-- When the sublevel misses zero both endpoints have exactly the
specified deficit, by continuity on the positive half-line. -/
theorem deficit_points (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hs : 0 < s) (h₀ : 0 ∉ deficitSublevel μ p s) :
    ∃ l r : ℝ, 0 < l ∧ l < r ∧ deficit μ p l = s ∧ deficit μ p r = s ∧
      deficitSublevel μ p s = Icc l r := by
  obtain ⟨l,r,hlr,he,_⟩ := deficitSublevel_interval hμ hp hs.le
  have hl : l ∈ deficitSublevel μ p s := he.symm ▸ left_mem_Icc.mpr hlr
  have hr : r ∈ deficitSublevel μ p s := he.symm ▸ right_mem_Icc.mpr hlr
  have hl₀ := lt_of_le_of_ne hl.1 (fun h => h₀ (h.symm ▸ hl))
  have hc : ContinuousOn (deficit μ p) (Ici 0) :=
    ((continuousOn_const.mul continuousOn_id).add continuousOn_const).sub
      (continuousOn_crossSection hμ)
  have hleft : s ≤ deficit μ p 0 := le_of_not_gt fun h => h₀ ⟨le_rfl,h.le⟩
  have hright : s ≤ deficit μ p (r+1) := by
    by_contra! h
    have hh : r+1 ∈ deficitSublevel μ p s := ⟨hr.1.trans (lt_add_one r).le,h.le⟩
    rw [he] at hh
    exact (lt_add_one r).not_ge hh.2
  obtain ⟨u,hu,he₁⟩ := intermediate_value_Icc' hl.1
    (hc.mono Icc_subset_Ici_self) (show s ∈ Icc (deficit μ p l) (deficit μ p 0) from
      ⟨hl.2,hleft⟩)
  obtain ⟨v,hv,he₂⟩ := intermediate_value_Icc (lt_add_one r).le
    (hc.mono (fun _ hz => hr.1.trans hz.1))
    (show s ∈ Icc (deficit μ p r) (deficit μ p (r+1)) from ⟨hr.2,hright⟩)
  have hu' : u ∈ deficitSublevel μ p s := ⟨hu.1,he₁.le⟩
  have hv' : v ∈ deficitSublevel μ p s := ⟨hr.1.trans hv.1,he₂.le⟩
  rw [he] at hu' hv'
  rw [hu.2.antisymm hu'.1] at he₁
  rw [hv'.2.antisymm hv.1] at he₂
  obtain ⟨ρ,hρ⟩ := contacts_nonempty hμ hp
  have hmem : ρ ∈ deficitSublevel μ p s := ⟨hρ.1,hρ.2.le.trans hs.le⟩
  rw [he] at hmem
  have hlt : l < ρ := lt_of_le_of_ne hmem.1 fun h =>
    hs.ne (hρ.2.symm.trans (h ▸ he₁))
  exact ⟨l,r,hl₀,hlt.trans_le hmem.2,he₁,he₂,he⟩

end LPP.Slab
