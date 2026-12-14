module

public import LPP.Alternation.Segment
import Mathlib.Tactic.Linarith

/-! # Confinement and a common modulus for all 4-optimal paths -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Alternation
open Layer Shape Directional LowerTail Contact BlockDensity

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p X d Y ξ c θ B M : ℝ}
    {T : ℤ} {hT : 0 < T} {ω : ArrayEnv}

theorem regular_of_pairs (hA : 0 < costScale μ p hT) (hB : 1 ≤ B)
    (hθ : 0 < θ) (hd : 0 < d) (hX : 0 ≤ X)
    (hu : Upper μ p hT 0 c θ d X ω)
    (hl : UniformPairs μ p hT 0 c (B+1) ξ Y ω)
    (hM : 0 ≤ M) (h₁ : reach (B+1) X Y d ≤ M)
    (h₂ : modulus (B+1) X Y d ≤ M) :
    Regular ω (Shape.slope μ p) (price μ p) (costScale μ p hT)
      (fraction (ρ μ p)) c (width μ p hT) B M θ T := by
  intro a b π ha hb hax hbx hπ
  let v := fraction (ρ μ p)
  let W : ℝ := width μ p hT
  let R := reach (B+1) X Y d
  have ht : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hw : inWindow v c W (B+1) 0 T a := ⟨ha.ge,by omega,hax⟩
  have hw' : inWindow v c W (B+1) 0 T b := ⟨by omega,by omega,hbx⟩
  have hg : (T:ℝ)/(B+1) ≤ (layer b:ℝ) - layer a := by
    rw [ha,hb,Int.cast_zero,sub_zero]
    exact div_le_self ht.le (by linarith)
  have h : -(Y+4) ≤ π.centeredArrival ω (Shape.slope μ p) (price μ p) /
      costScale μ p hT := by
    rw [le_div_iff₀ hA]
    unfold Near at hπ
    linarith only [hπ,(abs_le.mp (hl.score a b hw hw' hg π.le)).1]
  have hx {z} (hz : π.Visits z) : |x v c W z| ≤ R :=
    (confined_of_pairs hA hθ hd hX hu hl π hw hw' hg (.inr h) hz).2.2
  have hv {t : ℤ} (ht : t ∈ Icc (0:ℤ) T) :
      π.Visits (site (station π t) t) := visits_station π (ha.le.trans ht.1) (ht.2.trans hb.ge)
  have hh (t u : ℤ) (ht' : t ∈ Icc (0:ℤ) T) (hu' : u ∈ Icc (0:ℤ) T) (htu : t < u) :
      |pos v c W π u - pos v c W π t| ≤ M*(|(u:ℝ)-t|/T)^θ := by
    have htu' : layer (site (station π t) t) < layer (site (station π u) u) := by
      rwa [layer_site,layer_site]
    obtain ⟨l,m,r,he⟩ := split_visits (hv ht') (hv hu') htu'.le
    have he' := segment_diameter hθ hd hX hu ha hb hax hbx h he htu' (hx (hv ht'))
    rw [layer_site,layer_site,Int.cast_sub] at he'
    refine (abs_sub_le_diam v c W m m.visits_end m.visits_start).trans (he'.trans ?_)
    have hsub := sub_nonneg.mpr (Int.cast_le.mpr htu.le : (t:ℝ) ≤ u)
    rw [abs_of_nonneg hsub]
    exact mul_le_mul_of_nonneg_right h₂ (by positivity)
  refine ⟨fun _ ht => (hx (hv ht)).trans h₁,?_⟩
  intro t ht' u hu'
  rcases lt_trichotomy t u with hlt|rfl|hlt
  · exact hh t u ht' hu' hlt
  · rw [sub_self,abs_zero]
    positivity
  rw [abs_sub_comm,abs_sub_comm (u:ℝ)]
  exact hh u t hu' ht' hlt

theorem measurableSet_regular (d q A v c W B M θ : ℝ) (T : ℤ) :
    MeasurableSet {ω | Regular ω d q A v c W B M θ T} := by
  unfold Regular
  simp only [ofPred_forall]
  repeat' (apply MeasurableSet.iInter; intro)
  rename_i a b π ha hb hax hbx
  have hm : MeasurableSet {ω | Near ω d q A 4 π} :=
    measurableSet_le ((measurable_K ..).sub measurable_const)
      ((π.measurable_arrival.sub measurable_const).sub measurable_const)
  have himp (P : Prop) : MeasurableSet {ω | Near ω d q A 4 π → P} := by
    by_cases hp : P
    · simp [hp]
    simp only [hp,imp_false]
    exact hm.compl
  exact himp _

end LPP.Alternation
