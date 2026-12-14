module

public import LPP.LocalKernel.Basic
public import LPP.LowScore.Proposition
public import LPP.Priced.PositiveKernel
public import LPP.Growth.BoostIndependent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Kernel events on disjoint tubes, p. 97 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Deficit
open Layer LocalKernel Shape Directional LowerTail Slab Contact

variable {a b : Site} {T : ℤ} {v c W D R A : ℝ}

def origin (v : ℝ) (a : Site) : ℝ := (a.1:ℝ)-v*layer a

theorem x_origin (v W : ℝ) (a : Site) : x v (origin v a) W a = 0 := by
  simp only [x,origin,sub_self,zero_div]

theorem pair_windows (hT : 0 < T) (hR : 0 < R) (hW : 0 < W)
    (he : layer b-layer a = T) (hx : |((b.1:ℝ)-a.1)-v*T| ≤ R*W) :
    inWindow v (origin v a) W R (layer a) T a ∧
    inWindow v (origin v a) W R (layer a) T b := by
  refine ⟨⟨le_rfl,by omega,by rw [x_origin,abs_zero]; exact hR.le⟩,by omega,by omega,?_⟩
  rw [x,origin,abs_div,abs_of_pos hW,div_le_iff₀ hW]
  rwa [show (b.1:ℝ)-v*layer b-((a.1:ℝ)-v*layer a) = ((b.1:ℝ)-a.1)-v*T
    by rw [← he,Int.cast_sub]; ring]

theorem shift_station (a : Site) (i : ℤ) : layer (a + site i 0) = layer a := by
  simp [site,layer]
  ring

theorem shift_disp (a b : Site) (i : ℤ) :
    ((b + site i 0).1:ℝ)-(a + site i 0).1 = (b.1:ℝ)-a.1 := by
  simp [site]

theorem disjoint_tubes (v : ℝ) (a : Site) (hW : 0 < W) (hD : 0 < D) :
    Disjoint (tube v (origin v a) W D)
      (tube v (origin v (a + site ⌈(3*D)*W⌉ 0)) W D) := by
  let i := ⌈(3*D)*W⌉
  have hc : origin v (a+site i 0) = origin v a + i := by
    rw [origin,shift_station,origin]
    simp only [Prod.fst_add,site,Int.cast_add]
    ring
  refine Set.disjoint_left.mpr ?_
  intro z hz hz'
  change |x v (origin v a) W z| ≤ D at hz
  change |x v (origin v (a+site i 0)) W z| ≤ D at hz'
  rw [x,abs_le,le_div_iff₀ hW,div_le_iff₀ hW] at hz
  rw [hc,x,abs_le,le_div_iff₀ hW,div_le_iff₀ hW] at hz'
  have hi : 3*D*W ≤ i := Int.le_ceil _
  linarith only [hz.2,hz'.1,hi,mul_pos hD hW]

/-- This event avoids assigning a real value to an infeasible tube. -/
def reaches (U : Set Site) (a b : Site) (d q A t : ℝ) : Set (Site → ℝ) :=
  {ω | ∃ π : Path a b, Stays U π ∧ t ≤ π.centeredArrival ω d q/A}

theorem measurableSet_reaches (U : Set Site) (a b : Site) (d q A t : ℝ) :
    MeasurableSet (reaches U a b d q A t) := by
  simp only [reaches,ofPred_exists,ofPred_and]
  refine MeasurableSet.iUnion fun π => (measurableSet_setOfPred.mpr measurable_const).inter ?_
  exact measurableSet_le measurable_const
    (((π.measurable_arrival.sub measurable_const).sub measurable_const).div_const A)

theorem reaches_congr {U : Set Site} (a b : Site) (d q A t : ℝ)
    (ω η : Site → ℝ) (he : ∀ z ∈ U, ω z = η z) :
    ω ∈ reaches U a b d q A t ↔ η ∈ reaches U a b d q A t := by
  simp only [reaches,mem_ofPred_eq]
  refine exists_congr fun π => and_congr_right fun h => ?_
  have hi : π.arrival ω = π.arrival η := by
    rw [arrival_sum,arrival_sum]
    exact Finset.sum_congr rfl fun r hr => he _ (h (visits_station π
      (Finset.mem_Ioc.mp hr).1.le (Finset.mem_Ioc.mp hr).2))
  rw [Path.centeredArrival,Path.centeredArrival,hi]

theorem reaches_le {U : Set Site} {d q t : ℝ} {ω : Site → ℝ} (h : a ≤ b)
    (hA : 0 < A) (he : ω ∈ reaches U a b d q A t) : t ≤ K ω d q h/A := by
  obtain ⟨π,_,hπ⟩ := he
  exact hπ.trans (div_le_div_of_nonneg_right (centeredArrival_le_K ω d q π) hA.le)

end LPP.Deficit
