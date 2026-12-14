module

public import LPP.StationaryOutput.Moment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Tight maximizing starts for a finite set of terminal coordinates -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.StationaryOutput

open TightGrid Shape Contact Landscape StartLaw NeighborWidth LowerTail
open Profile (Z H Realization)
open Layer (K layerAlarm measurableSet_layerAlarm layer_tail)
open Stationary (State Update)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β v d b e m h y : ℝ} {N : ℕ} {T i j : ℤ}

variable {z D R a c C u : ℝ} {w : ℕ} {s : State}

theorem start_tight (hμ : ConditionB μ) (hα : 0 < α) (hβ : 0 < β) (hh : 0 < h)
    (d m y : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ D : ℝ, 0 < D ∧ ∀ᶠ N : ℕ in atTop,
      ∀ (r : Realization μ (velocity μ (tilt N α β d m))),
        (r.ν : Measure State).real {s |
          D * space N β < |(start ⌊(N:ℝ)*h⌋ (terminal N (velocity μ d) β h y) s:ℝ)|} ≤ ε := by
  obtain ⟨B,hB,hb⟩ := aligned hμ hα hβ hh d m y
  have hR : 0 ≤ |d|+1 := by positivity
  obtain ⟨C,hC,hreal⟩ := Profile.uniform_realizations hμ hR
  obtain ⟨F,c,_,hc,ht⟩ := start_tail hμ hR hC
  have hlim : Tendsto (fun z : ℝ => F*Real.exp (-c*Real.sqrt z)) atTop (𝓝 0) := by
    simpa only [Function.comp_def,neg_mul,mul_zero] using
      (Real.tendsto_exp_neg_atTop_nhds_zero.comp
        (Real.tendsto_sqrt_atTop.const_mul_atTop hc)).const_mul F
  obtain ⟨z,hz,hz'⟩ := ((eventually_gt_atTop 0).and (hlim.eventually (ge_mem_nhds hε))).exists
  refine ⟨(z+B)*B,by positivity,?_⟩
  filter_upwards [hb,(tilt_tendsto α β d m).abs.eventually
    (ge_mem_nhds (show |d| < |d|+1 by linarith))] with N ha he
  intro r
  let e := tilt N α β d m
  let j := terminal N (velocity μ d) β h y
  let T := ⌊(N:ℝ)*h⌋
  have hder := Curvature.deriv_simplex_velocity hμ e
  obtain ⟨r',hr',_,hC'⟩ := hreal r (by rw [r.slope_eq,hder]; exact he)
  have hp := ht r' hC'.le e hder he ha.positive j z hz.le
  rw [hr'] at hp
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans (hp.trans hz')
  intro s hs
  let i := (start T j s:ℝ)
  have ht' : (z+B)*B*space N β < |i| := hs
  have hn := abs_sub_abs_le_abs_sub i (center (velocity μ e) T j)
  change z * W μ e ha.positive < |i-center (velocity μ e) T j|
  have ha' : |center (velocity μ e) T j| ≤ B * W μ e ha.positive := ha.center
  linarith only [ht',ha',hn,mul_le_mul_of_nonneg_left ha.width (add_pos hz hB).le]

variable {ι : Type*} [Fintype ι]

theorem starts_tight (hμ : ConditionB μ) (hα : 0 < α) (hβ : 0 < β) (hh : 0 < h)
    (d m : ℝ) (y : ι → ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ D : ℝ, 0 < D ∧ ∀ᶠ N : ℕ in atTop,
      ∀ (r : Realization μ (velocity μ (tilt N α β d m))),
        (r.ν : Measure State).real {s | ∃ i : ι,
          D * space N β < |(start ⌊(N:ℝ)*h⌋ (terminal N (velocity μ d) β h (y i)) s:ℝ)|} ≤ ε := by
  let δ := ε/((Fintype.card ι:ℝ)+1)
  have hδ : 0 < δ := by dsimp [δ]; positivity
  choose D hD hd using fun i => start_tight hμ hα hβ hh d m (y i) hδ
  let E := 1+∑ i, D i
  have he : 0 ≤ ∑ i, D i := Finset.sum_nonneg fun i _ => (hD i).le
  refine ⟨E,by dsimp [E]; positivity,?_⟩
  filter_upwards [eventually_all.mpr hd,eventually_gt_atTop 0] with N hn hN
  intro r
  let A (i : ι) := {s | D i * space N β <
    |(start ⌊(N:ℝ)*h⌋ (terminal N (velocity μ d) β h (y i)) s:ℝ)|}
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans
    ((measureReal_iUnion_fintype_le A).trans ((Finset.sum_le_sum (fun i _ => hn i r)).trans ?_))
  · rintro s ⟨i,hi⟩
    have hi' : D i ≤ E :=
      (Finset.single_le_sum (fun j _ => (hD j).le) (Finset.mem_univ i)).trans
        (le_add_of_nonneg_left zero_le_one)
    exact mem_iUnion.mpr ⟨i,lt_of_le_of_lt
      (mul_le_mul_of_nonneg_right hi' (space_pos hN hβ).le) hi⟩
  rw [Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  exact (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one) hδ.le).trans_eq
    (mul_div_cancel₀ _ (by positivity))

end LPP.StationaryOutput
