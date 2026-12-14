module

public import LPP.LocalKernel.Replacement
public import LPP.LocalKernel.BarrierBasic
public import LPP.Priced.StripDensity
public import LPP.Priced.Upper
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Conditional density estimate on one successful block, p. 95 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.LocalKernel
open Layer Priced BlockDensity Shape LowerTail Directional Contact Slab
open scoped Classical



variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p c₀ D δ Q A d q : ℝ}
    {s₀ s t u w h T : ℤ} {hT : 0 < T} {X : Prices} {E : Set ℝ}
    {U V : Set Site} {G H : Set ArrayEnv} {I J : Finset ℤ} {B : ℝ≥0∞}

theorem successful (hu : s ≤ u) (huw : u ≤ w) (hw : w ≤ t)
    (hI : ∀ l, site l u ∈ V → l ∈ I) (hJ : ∀ r, site r w ∈ V → r ∈ J)
    (hH : ScoreEvent u w H) (hg : ∀ η ∉ H, Good U u w I J η)
    (hG : Outside (layers u w) G) (hE : MeasurableSet E)
    (hlaw : ∀ (hi : (first X s u U I).Nonempty) (hj : (last X w t U J).Nonempty)
      (ω : ArrayEnv), (middle d q ω hi hj).law μ u w d q A ≤ B • volume) :
    iid μ (G ∩ (InnerHit X s t U V d q ((fun y => y/A) ⁻¹' E) \ H)) ≤
      B * volume E * iid μ G := by
  apply splice_le hG ((measurableSet_fixed _ _ _ _ _ _ _
    (hE.preimage (measurable_id.div_const A))).diff hH.1)
  intro ω _
  by_cases hp : (first X s u U I).Nonempty ∧ (last X w t U J).Nonempty
  · let L := middle d q ω hp.1 hp.2
    refine le_trans (measure_mono ?_)
      (Prices.hit_translate_le hE (L.m/A) (hlaw hp.1 hp.2 ω))
    rintro η ⟨hh,hη⟩
    obtain ⟨hi,hj,hf,hle⟩ := local_le_middle hu huw hw hI hJ hh
    have hgood := hg η fun he => hη ((hH.congr _ η
      (fun _ ha => ite_eq_left ha)).mpr he)
    have he : L.Vreal u w d q η = value X s t U d q (splice (layers u w) (ω,η)) :=
      le_antisymm (middle_le_local hgood hi hj hf) hle
    refine ⟨hf,?_⟩
    change L.Yreal u w d q A η + L.m/A ∈ E
    rw [Prices.Yreal,sub_div,sub_add_cancel,he]
    exact hh.1
  · refine le_trans (measure_mono (t := (∅ : Set ArrayEnv)) ?_) (by simp)
    rintro η ⟨hh,_⟩
    obtain ⟨hi,hj,_⟩ := local_le_middle hu huw hw hI hJ hh
    exact (hp ⟨hi,hj⟩).elim

def band (v c W D : ℝ) (u : ℤ) : Finset ℤ :=
  Finset.Icc ⌈v*u+c-D*W⌉ ⌊v*u+c+D*W⌋

theorem mem_band {v c W : ℝ} (hW : 0 < W) {i : ℤ} :
    i ∈ band v c W D u ↔ site i u ∈ tube v c W D := by
  rw [band,Finset.mem_Icc,Int.ceil_le,Int.le_floor,tube,mem_ofPred_eq,x,
    layer_site,abs_div,abs_of_pos hW,div_le_iff₀ hW,abs_le]
  simp only [site]
  constructor <;> rintro ⟨h₁,h₂⟩ <;> constructor <;> linarith only [h₁,h₂]

theorem good_of_not_bad {η : ArrayEnv} (hW : 0 < (width μ p hT:ℝ))
    (hh : η ∉ Bad μ p hT c₀ D δ u h) :
    let v := fraction (ρ μ p)
    let W := (width μ p hT:ℝ)
    Good (tube v c₀ W D) u (u+h) (band v c₀ W (D-δ) u) (band v c₀ W (D-δ) (u+h)) η := by
  intro v W i hi j hj π hπ z hz
  exact le_of_not_gt (fun he => hh ⟨_,_,layer_site ..,layer_site ..,
    (mem_band hW).mp hi,(mem_band hW).mp hj,π,hπ,z,hz,he⟩)

end LPP.LocalKernel
