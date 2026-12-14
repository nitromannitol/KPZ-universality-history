module

public import LPP.DVWindow.Basic
import Mathlib.Tactic.Linarith

/-! # From countable compact tests to arbitrary moving lattice endpoints -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology

namespace LPP.DV
open FieldLimit LimitCut Window
variable {ν : ProbabilityMeasure Landscape.Field} {p : Sample}
  {k : ℕ → ℕ} {a z : ℕ → Site} {x y s t : ℝ}

private theorem choose_window (ha : Approaches k (1/2) 1 a (s,x))
    (hz : Approaches k (1/2) 1 z (t,y))
    (hf : ∀ᶠ n in atTop, a n ≤ z n ∧ layer (a n) < layer (z n)) {d : ℝ} (hd : 0 < d) :
    ∃ m, tol m < d ∧ ∀ᶠ n in atTop, Window.feasible m (k n) (a n) (z n) := by
  have large (u : ℝ) : ∀ᶠ m : ℕ in atTop, |u| < (m : ℝ) :=
    tendsto_natCast_atTop_atTop.eventually (eventually_gt_atTop _)
  obtain ⟨m,hm,hs,hx,ht,hy⟩ := ((tendsto_tol.eventually (gt_mem_nhds hd)).and
    ((large s).and ((large x).and ((large t).and (large y))))).exists
  refine ⟨m,hm,?_⟩
  filter_upwards [hf,ha.1.abs.eventually (gt_mem_nhds hs),ha.2.abs.eventually (gt_mem_nhds hx),
    hz.1.abs.eventually (gt_mem_nhds ht),hz.2.abs.eventually (gt_mem_nhds hy)]
    with n h h₁ h₂ h₃ h₄
  exact ⟨h.1,h.2,⟨le_of_lt h₁,le_of_lt h₂⟩,le_of_lt h₃,le_of_lt h₄⟩

/-- Once the countable tests hold, the sequences here need not be
deterministic or strictly increasing. No further exceptional set is used. -/
theorem Windows.converges (hp : Windows p) : Converges p.1 p.2 where
  ordered := by
    intro k a z s t x y hk hst ha hz hf
    obtain ⟨m,hm,h⟩ := choose_window ha hz hf (sub_pos.mpr hst)
    have ht := (hz.1.sub ha.1).eventually (lt_mem_nhds hm)
    have hg := (p.2.continuous.tendsto _).comp (tendsto_gridPoint hst ha.1 hz.1 ha.2 hz.2)
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    obtain ⟨r,hr⟩ := (tendsto_tol.eventually (gt_mem_nhds (half_pos hε))).exists
    filter_upwards [h,ht,hk.eventually (hp.1 m r),Metric.tendsto_nhds.mp hg _ (half_pos hε)]
      with n hn htn hbound hnear
    refine lt_of_le_of_lt (dist_triangle _ _ _) (lt_of_lt_of_eq
      (add_lt_add ?_ hnear) (add_halves ε))
    rw [Real.dist_eq]
    exact (hbound _ _ hn (le_of_lt htn)).trans_lt hr
  horizontal := by
    intro k a z s x y hk hxy ha hz hf
    obtain ⟨m,hm,h⟩ := choose_window ha hz hf (abs_pos.mpr (sub_ne_zero.mpr hxy.symm))
    have hx := (hz.2.sub ha.2).abs.eventually (lt_mem_nhds hm)
    apply tendsto_atBot.2
    intro b
    obtain ⟨r,hr⟩ := exists_nat_gt (-b)
    obtain ⟨l,hl⟩ := hp.2 m r
    have ht := (hz.1.sub ha.1).eventually
      (gt_mem_nhds (show s - s < tol l by rw [sub_self]; exact tol_pos _))
    filter_upwards [h,hx,ht,hk.eventually hl] with n hn hxn htn hbound
    exact (hbound _ _ hn (le_of_lt hxn) (le_of_lt htn)).trans (by linarith)

theorem WindowInput.input (h : WindowInput ν) : Input ν := by
  obtain ⟨P,hω,hM,hw⟩ := h
  exact ⟨P,hω,hM,hw.mono fun _ hp => hp.converges⟩

/-- Push the coupling forward from any probability space. Only the countable
test is transferred through the map, before deriving sequential convergence. -/
theorem windowInput_of_coupling {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {ω : Ω → ℕ → Site → ℝ} {M : Ω → Landscape.Field}
    (hω : Measurable ω) (hM : Measurable M)
    (he : ∀ n, P.map (fun u => ω u n) = iid weights)
    (hl : P.map M = (ν : Measure Landscape.Field))
    (hw : ∀ᵐ u ∂P, Windows (ω u, M u)) : WindowInput ν := by
  let f : Ω → Sample := fun u => (ω u, M u)
  have hf : Measurable f := hω.prodMk hM
  refine ⟨⟨P.map f,(Measure.isProbabilityMeasure_map_iff hf.aemeasurable).mpr inferInstance⟩,
    ?_,?_,?_⟩
  · intro n
    change (P.map f).map (fun p => p.1 n) = _
    rw [Measure.map_map (show Measurable (fun p : Sample => p.1 n) from
      (measurable_pi_apply n).comp measurable_fst) hf]
    exact he n
  · change (P.map f).map Prod.snd = _
    rw [Measure.map_map measurable_snd hf]
    exact hl
  · exact (ae_map_iff hf.aemeasurable measurableSet_windows).mpr hw

end LPP.DV
