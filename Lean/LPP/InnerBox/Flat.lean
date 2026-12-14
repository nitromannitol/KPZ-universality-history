module

public import LPP.InnerBox.Basic
public import LPP.Rectangles.Probability
public import LPP.Slab.RecordCompare
public import LPP.Slab.RecordLarge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Additivity on the inner rectangle from (7.12) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.InnerBox
open Layer Contact LowerTail Shape Directional Slab BlockDensity Rectangles

private def strip (v c W δ : ℝ) (s : ℤ) : Finset ℤ :=
  Finset.Icc ⌈v*s+c-3*δ*W⌉ ⌊v*s+c+3*δ*W⌋

variable {v c W δ : ℝ} {s t : ℤ}

private theorem mem_strip (hW : 0 < W) {a : Site} (hs : layer a = s) :
    a.1 ∈ strip v c W δ s ↔ |x v c W a| ≤ 3*δ := by
  rw [strip,Finset.mem_Icc,Int.ceil_le,Int.le_floor,x,hs,abs_div,abs_of_pos hW,div_le_iff₀ hW,
    abs_le]
  constructor <;> rintro ⟨h₁,h₂⟩ <;> constructor <;> linarith only [h₁,h₂]

private theorem strip_bounds {w R : ℝ} (hw : 0 < w) (hW : 0 < W)
    (hδ : δ ∈ Ioo (0:ℝ) (1/4)) (hz : 1 ≤ δ*W) (hr : W ≤ R*w) (v c : ℝ) (s : ℤ) :
    (strip v c W δ s).Nonempty ∧ (strip v c W δ s : Set ℤ).OrdConnected ∧
    (strip v c W δ s : Set ℤ) ⊆ stations v c w R s ∧
    ((strip v c W δ s).card:ℝ) ≤ 7*δ*W := by
  have hn : (strip v c W δ s).Nonempty := by
    refine ⟨⌊v*s+c⌋, Finset.mem_Icc.mpr ⟨Int.ceil_le.mpr ?_,Int.le_floor.mpr ?_⟩⟩
    · linarith only [Int.sub_one_lt_floor (v*s+c),hz]
    · linarith only [Int.floor_le (v*s+c),hz]
  refine ⟨hn,?_,?_,?_⟩
  · rw [strip,Finset.coe_Icc]
    exact ordConnected_Icc
  · intro i hi
    have h := (mem_strip (v:=v) (c:=c) (δ:=δ) (a:=site i s) hW (layer_site ..)).mp hi
    change |x v c w (site i s)| ≤ R
    rw [x,abs_div,abs_of_pos hW,div_le_iff₀ hW] at h
    rw [x,abs_div,abs_of_pos hw,div_le_iff₀ hw]
    exact h.trans ((mul_le_of_le_one_left hW.le (by linarith only [hδ.2])).trans hr)
  · obtain ⟨i,hi⟩ := hn
    obtain ⟨hl,hu⟩ := Finset.mem_Icc.mp hi
    rw [strip,Int.card_Icc,← Int.cast_natCast,Int.toNat_of_nonneg (by omega),
      Int.cast_sub,Int.cast_add,Int.cast_one]
    linarith only [Int.floor_le (v*s+c+3*δ*W),Int.le_ceil (v*s+c-3*δ*W),hz]

private theorem flat_of_additive {ω : ArrayEnv} {d q : ℝ} (hw : 0 < W)
    (h : AdditiveOn ω d q s t (strip v c W δ s) (strip v c W δ t)) :
    Flat (x v c W) s t δ ω := by
  obtain ⟨A,B,h⟩ := h
  have he (a b : Site) (ha : layer a = s) (hb : layer b = t)
      (hx : |x v c W a| ≤ 3*δ) (hy : |x v c W b| ≤ 3*δ) (he : a ≤ b) :
      K ω d q he = A a.1+B b.1 := by
    have hl := (mem_strip hw ha).mpr hx
    have hr := (mem_strip hw hb).mpr hy
    have hh := h a.1 hl b.1 hr
    rw [← ha,← hb,site_layer,site_layer] at hh
    exact hh he
  intro a b u y ha hb hu hy h₁ h₂ h₃ h₄ k₁ k₂ k₃ k₄
  have e := he _ _ ha hu h₁ h₃ k₁
  have f := he _ _ ha hy h₁ h₄ k₂
  have g := he _ _ hb hu h₂ h₃ k₃
  have k := he _ _ hb hy h₂ h₄ k₄
  unfold K at e f g k
  linarith only [e,f,g,k]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- Choose the two spatial windows before fixing the short end lengths. -/
theorem flat_probability (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ (δ : ℝ) (T₀ : ℤ), δ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
        ∀ {s t : ℤ}, t-s ≤ T → T ≤ 32*(t-s) → ∀ c : ℝ,
        (iid μ).real {ω | ¬ Flat (x (fraction (ρ μ p)) c (width μ p hT)) s t δ ω} ≤ 1/20 := by
  obtain ⟨R,hR,hs⟩ := scales_of_height_le hμ hp₀ hI 32
  obtain ⟨D,hD,hr⟩ := record_comparable hμ hp₀ hI hα.1.le hB 32
  obtain ⟨C,N,hC,hN,ha⟩ := additive_probability hμ hp₀ hI hα hD hR
  have hR' := zero_lt_one.trans_le hR
  let δ := min (1/8 : ℝ) (1/(140*C*R))
  have hδ : δ ∈ Ioo (0:ℝ) (1/4) :=
    ⟨by unfold δ; positivity,(min_le_left ..).trans_lt (by norm_num)⟩
  obtain ⟨M,hM,hW⟩ := width_large hμ hp₀ hI (1/δ)
  refine ⟨δ,max M (32*N),hδ,hM.trans_le (le_max_left ..),?_⟩
  intro p hp T hT hl hrec s t h₁ h₂ c
  have h₃ : (T:ℝ) ≤ 32*(t-s:ℤ) := by exact_mod_cast h₂
  have ht : 0 < t-s := by omega
  have h₄ := hr p hp hT ht hrec (by exact_mod_cast (show t-s ≤ 32*T by omega)) h₃
  have h₅ := (hs p hp ht hT h₃).1
  have hw : 0 < (width μ p ht:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hW' : 0 < (width μ p hT:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hz := ((div_lt_iff₀' hδ.1).mp (hW p hp hT (by omega))).le
  obtain ⟨hI₁,hI₂,hI₃,hI₄⟩ := strip_bounds hw hW' hδ hz h₅ (fraction (ρ μ p)) c s
  obtain ⟨hJ₁,hJ₂,hJ₃,hJ₄⟩ := strip_bounds hw hW' hδ hz h₅ (fraction (ρ μ p)) c t
  have he := ha p hp ht (by omega) h₄ s c hI₁ hJ₁ hI₂ hJ₂ hI₃ (by rwa [show s+(t-s)=t by omega])
  rw [show s+(t-s)=t by omega] at he
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans (he.trans ?_)
  · intro ω h h'
    exact h (flat_of_additive hW' h')
  rw [div_le_iff₀ hw,Nat.cast_max]
  have hd := (le_div_iff₀ (by positivity : 0 < 140*C*R)).mp
    (show δ ≤ 1/(140*C*R) from min_le_right ..)
  refine (mul_le_mul_of_nonneg_left (max_le hI₄ hJ₄) hC.le).trans ?_
  have hy := mul_le_mul_of_nonneg_left h₅ (show 0 ≤ 7*δ by have := hδ.1; positivity)
  linarith only [mul_le_mul_of_nonneg_left hy hC.le,mul_le_mul_of_nonneg_right hd hw.le]

end LPP.InnerBox

