module

public import LPP.Comparison.Geometry
public import LPP.LocalKernel.Scaled
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # One conditional comparison, with prescribed exposed weights -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical ENNReal

namespace LPP.Comparison
open Layer Priced BlockDensity LocalKernel Alternation

variable {ι : Type*} {v c W r d q A ε C Q : ℝ} {m : ι → Mark} {i : ι}
  {X : Prices} {T : ℤ} {ω η : ArrayEnv}

theorem spliced_agrees (hW : 0 < W) (hsep : r/2 < |(m i).first-(m i).second|)
    (h : splice (region v c W r (m i)) (ω,η) ∈ agrees X 0 T d q A ε v c W r m i) :
    let Z := value X 0 T (allowed v c W r m none) d q ω/A
    let V := tube v (center c W (m i)) W (r/4-r/8)
    splice (region v c W r (m i)) (ω,η) ∈ InnerHit X 0 T (allowed v c W r m (some i))
      (over (m i).start (m i).stop V) d q ((fun y => y/A) ⁻¹' Icc (Z-3*ε) (Z+3*ε)) := by
  have hav := avoids v c hW hsep (j := none) (by simp)
  have hv : value X 0 T (allowed v c W r m none) d q (splice (region v c W r (m i)) (ω,η)) =
      value X 0 T (allowed v c W r m none) d q ω :=
    value_congr X 0 T d q (fun z hz => ite_eq_right (Set.disjoint_left.mp hav hz))
  obtain ⟨ha,hb⟩ := agrees_iff.mp h
  rw [hv,abs_le] at ha
  rw [inner_eq_over v c r hW] at hb
  refine ⟨?_,hb.2⟩
  rw [mem_preimage,mem_Icc]
  constructor <;> linarith only [ha.1,ha.2]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {G : Set ArrayEnv}

/-- The reference value is frozen under the resampling. The conditional
window for the alternative value has length exactly 6 ε. -/
theorem single (hW : 0 < W) (hr : 0 < r) (hQ : r/4 ≤ Q)
    (hC : 0 < C)
    (hu : 0 ≤ (m i).start) (huw : (m i).start ≤ (m i).stop) (hw : (m i).stop ≤ T)
    (hsep : r/2 < |(m i).first-(m i).second|)
    (hd : ∀ j, i ≠ j → Disjoint (Icc (m i).start (m i).stop) (Icc (m j).start (m j).stop))
    (hG : Outside (region v c W r (m i)) G)
    (hlaw : ∀ Y : Prices, Y.InWindow v (center c W (m i)) W Q 0 T (m i).start (m i).stop →
      ∀ {E : Set ℝ}, MeasurableSet E →
      iid μ (InnerHit Y (m i).start (m i).stop (tube v (center c W (m i)) W (r/4))
        (tube v (center c W (m i)) W (r/4-r/8)) d q ((fun y => y/A) ⁻¹' E)) ≤
          ENNReal.ofReal C * volume E) :
    iid μ (G ∩ agrees X 0 T d q A ε v c W r m i) ≤ ENNReal.ofReal (6*C*ε) * iid μ G := by
  apply splice_le hG (measurableSet_agrees ..)
  intro ω _
  let u := (m i).start
  let w := (m i).stop
  let a := center c W (m i)
  let S := allowed v c W r m (some i)
  let U := tube v a W (r/4)
  let V := tube v a W (r/4-r/8)
  let Z := value X 0 T (allowed v c W r m none) d q ω/A
  let E := Icc (Z-3*ε) (Z+3*ε)
  let I := band v a W (r/4-r/8) u
  let J := band v a W (r/4-r/8) w
  have hV : V ⊆ U := by
    intro z hz
    exact le_trans (show |x v a W z| ≤ r/4-r/8 from hz) (by linarith only [hr])
  have hη (η : ArrayEnv) (h : splice (region v c W r (m i)) (ω,η) ∈
      agrees X 0 T d q A ε v c W r m i) :
      ∃ (hi : (first X 0 u S I).Nonempty) (hj : (last X w T S J).Nonempty),
        η ∈ InnerHit (middle d q ω hi hj) u w U V d q ((fun y => y/A) ⁻¹' E) :=
    Comparison.split hu huw hw (fun _ => (mem_band hW).mpr) (fun _ => (mem_band hW).mpr)
      hV (region_subset v c r hW hd) (spliced_agrees hW hsep h)
  by_cases hp : (first X 0 u S I).Nonempty ∧ (last X w T S J).Nonempty
  · let Y := middle d q ω hp.1 hp.2
    have hbound : r/4-r/8 ≤ Q := (sub_le_self _ (by positivity)).trans hQ
    have hwin : Y.InWindow v a W Q 0 T u w := by
      constructor
      · intro l hl
        have hl' : l ∈ I := (Finset.mem_filter.mp hl).1
        have hx : |x v a W (site l u)| ≤ r/4-r/8 := (mem_band hW).mp hl'
        exact ⟨by rw [layer_site]; exact hu,by rw [layer_site,zero_add]; exact huw.trans hw,
          hx.trans hbound⟩
      · intro j hj
        have hj' : j ∈ J := (Finset.mem_filter.mp hj).1
        have hx : |x v a W (site j w)| ≤ r/4-r/8 := (mem_band hW).mp hj'
        exact ⟨by rw [layer_site]; exact hu.trans huw,by rw [layer_site,zero_add]; exact hw,
          hx.trans hbound⟩
    refine (measure_mono ?_).trans ((hlaw Y hwin (E := E) measurableSet_Icc).trans ?_)
    · intro η he
      obtain ⟨_,_,h⟩ := hη η he
      exact h
    · unfold E
      rw [Real.volume_Icc,← ENNReal.ofReal_mul hC.le]
      exact le_of_eq (congrArg ENNReal.ofReal (by ring))
  · refine le_trans (measure_mono (t := (∅ : Set ArrayEnv)) ?_) (by simp)
    intro η he
    obtain ⟨hi,hj,_⟩ := hη η he
    exact (hp ⟨hi,hj⟩).elim

end LPP.Comparison
