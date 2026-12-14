module

public import LPP.BarrierLength.Scale
public import LPP.ThreeBrownian.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Geometric restriction of the admissible interval near a barrier contact -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

open ThreeBrownian (close)

def Osc (S : Set ℝ) (h z : ℝ) (f : Curve) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, |x-y| ≤ h → |f x-f y| ≤ z

def Apart (δ : ℝ) (l g : Curve) : Prop := ∀ x ∈ J δ, 10*eta δ ≤ g x - l x

def NearTest (δ : ℝ) (l g b a : Curve) : Prop :=
  Osc (wide δ) (4*r0 δ * rho δ^2) (eta δ) l ∧
  Osc (wide δ) (4*r0 δ * rho δ^2) (eta δ) g ∧
  (∀ x ∈ wide δ, |a x-b x| ≤ eta δ) ∧ ¬ Apart δ l g

def nearEvent (u v δ : ℝ) : Set Sample :=
  {z | NearTest δ (L u z.1) (U v z.1) (B z.2) (output δ z.2)}

def hit (u v δ : ℝ) : Set Sample :=
  ⋃ x ∈ grid (r0 δ) (rho δ^2),
    {z | ((L u z.1,U v z.1),B z.2) ∈ close x (13*eta δ)}

theorem measurable_hit (u v δ : ℝ) : MeasurableSet (hit u v δ) :=
  Finset.measurableSet_biUnion _ (fun x _ => (ThreeBrownian.closed_close x _).measurableSet.preimage
    ((((measurable_L u).prodMk (measurable_U v)).comp measurable_fst).prodMk
      (measurable_B.comp measurable_snd)))

theorem near_grid (hr : 1 ≤ r0 δ) (hp : 0 < rho δ) (h : NearTest δ l g b a) :
    ∃ x ∈ grid (r0 δ) (rho δ^2), x ∈ J δ ∧ g x - l x < 12*eta δ := by
  have hn := h.2.2.2
  simp only [Apart,not_forall,not_le] at hn
  obtain ⟨y,hy,hn⟩ := hn
  have hq : 0 < rho δ^2 := by positivity
  obtain ⟨x,hx,ht⟩ := grid_near hq hy
  have hJ : x ∈ J δ := grid_subset (zero_le_one.trans hr) hq hx
  have hi : J δ ⊆ wide δ := Icc_subset_Icc (by linarith) (by linarith)
  have hd := ht.trans (le_mul_of_one_le_left (sq_nonneg _) (by linarith : 1 ≤ 4*r0 δ))
  exact ⟨x,hx,hJ,by linarith only [hn,(abs_le.mp (h.1 _ (hi hy) _ (hi hJ) hd)).2,
    (abs_le.mp (h.2.1 _ (hi hy) _ (hi hJ) hd)).1]⟩

theorem near_deterministic {x : ℝ} (hx : x ∈ J δ) (hg : g x - l x < 12*eta δ)
    (hh : ∀ s ∈ wide δ, |a s-b s| ≤ eta δ) :
    length univ l g b a ≤ ENNReal.ofReal (13*eta δ) ∧
    ((heights univ l g b a).Nonempty → ((l,g),b) ∈ close x (13*eta δ)) := by
  have hi : Icc (x-1) (x+1) ⊆ wide δ :=
    Icc_subset_Icc (by linarith [hx.1]) (by linarith [hx.2])
  have hb := (abs_le.mp (hh x (hi ⟨by linarith,by linarith⟩))).1
  refine ⟨(length_le (mem_univ x)).trans (ENNReal.ofReal_le_ofReal (by linarith)),?_⟩
  rintro ⟨c,hc⟩ s hs
  have h₁ := hc s (mem_univ _)
  have h₂ := hc x (mem_univ _)
  have h₃ := (abs_le.mp (hh s (hi hs))).1
  change - (13*eta δ) ≤ (b s-b x) - (l s-l x) ∧ - (13*eta δ) ≤ (g s-g x) - (b s-b x)
  constructor <;> linarith only [hg,hb,h₁.1,h₁.2,h₂.1,h₂.2,h₃]

theorem near_integral (hr : 1 ≤ r0 δ) (hp : 0 < rho δ) (u v : ℝ) (μ : Measure Sample) :
    (∫⁻ z, (nearEvent u v δ).indicator (value univ u v δ) z ∂μ) ≤
      ENNReal.ofReal (13*eta δ) * μ (hit u v δ) := by
  have hh : MeasurableSet (hit u v δ) := measurable_hit ..
  rw [← setLIntegral_const,← lintegral_indicator hh]
  apply lintegral_mono
  intro z
  by_cases hz : z ∈ nearEvent u v δ
  · rw [indicator_of_mem hz]
    obtain ⟨x,hx,hJ,hg⟩ := near_grid hr hp hz
    have hd := near_deterministic hJ hg hz.2.2.1
    rcases (heights univ (L u z.1) (U v z.1) (B z.2) (output δ z.2)).eq_empty_or_nonempty with
      he|he
    · simp only [value,length,he,measure_empty,zero_le]
    rw [indicator_of_mem (show z ∈ hit u v δ from mem_iUnion₂.mpr ⟨x,hx,hd.2 he⟩)]
    exact hd.1
  rw [indicator_of_notMem hz]
  exact zero_le

end LPP.BarrierLength

