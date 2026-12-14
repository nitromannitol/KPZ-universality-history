module

public import LPP.SelectedScales.Short
public import LPP.ConnectionScale.Height
public import LPP.ConnectionScale.Window
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # The short height and the connection estimates, (8.8), pp. 106–108 -/

@[expose] public section
noncomputable section
open Set Filter MeasureTheory

namespace LPP.ConnectionScale
open SelectedScales Layer RewardScale Slab LowerTail Directional Contact Shape Priced BlockDensity RewardTubes

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B₀ K : ℝ}

theorem height_of_short (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hK : 1 ≤ K) (P : ℝ) :
    ∃ B' : ℝ, 1 ≤ B' ∧
      ∀ Q : ℝ, 3*K ≤ Q-1 → ∀ H₀ : ℤ, 0 < H₀ → ∃ T₀ : ℤ, 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T →
      ∀ {H : ℤ} (hH : 0 < H), Short μ p hT α P Q hH →
        let N := ⌊(T:ℝ)/H⌋₊
        IsRecord μ p hH (α/2) B' ∧ Q-1 ≤ (N:ℝ) ∧ (N:ℝ) ≤ 2*Q^P ∧ 2 ≤ N ∧
        ∀ {h : ℤ} (hh : 0 < h), (T:ℝ)/(K*N) ≤ h → (h:ℝ) ≤ K*T/N →
          H₀ ≤ h ∧ 2 ≤ h ∧ h ≤ T ∧ IsRecord μ p hh (α/2) B' ∧
          (T:ℝ)/h ≤ K*N ∧ (N:ℝ)/K ≤ (T:ℝ)/h ∧ (T:ℝ)/h ≤ (N:ℝ)^2/3 := by
  obtain ⟨B₁,hB₁,h⟩ := short_bounds hμ hp₀ hI hα P
  obtain ⟨B',hB',hr⟩ := record_comparable hμ hp₀ hI (half_pos hα.1).le hB₁ (2*K)
  refine ⟨B',hB',?_⟩
  intro Q hQ H₀ hH₀
  have hK' := zero_lt_one.trans_le hK
  let m := max H₀ 2
  have hm : 0 < m := hH₀.trans_le (le_max_left ..)
  have hm' : 0 < (m:ℝ) := Int.cast_pos.mpr hm
  obtain ⟨T₀,hT₀,ht⟩ := h Q (by linarith only [hQ,hK]) ⌈K*(m:ℝ)⌉
    (Int.ceil_pos.mpr (by positivity))
  refine ⟨T₀,hT₀,?_⟩
  intro p hp T hT ht₀ H hH hshort
  obtain ⟨hg,_,hHrec,hl,hu⟩ := ht p hp hT ht₀ hH hshort
  let N := ⌊(T:ℝ)/H⌋₊
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hf : (N:ℝ) ≤ (T:ℝ)/H := Nat.floor_le (by positivity)
  have hf' : (T:ℝ)/H ≤ (N:ℝ)+1 := (Nat.lt_floor_add_one _).le
  have hN : Q-1 ≤ (N:ℝ) := by linarith only [hl,hf']
  have hN' : 2 ≤ (N:ℝ) := by linarith only [hN,hQ,hK]
  have hhc : (H:ℝ) ≤ 2*K*H := le_mul_of_one_le_left hH'.le (by linarith only [hK])
  refine ⟨hr p hp hH hH hHrec hhc hhc,hN,hf.trans hu,
    (show 2 ≤ N by exact_mod_cast hN'),?_⟩
  intro h hh h₁ h₂
  obtain ⟨h₃,h₄,h₅,h₆,h₇,h₈⟩ := duration hK hT hH hh (one_le_two.trans hN')
    (hQ.trans hN) hf hf' h₁ h₂
  have hm₁ : m ≤ h := by
    exact_mod_cast le_of_mul_le_mul_left ((Int.ceil_le.mp hg).trans h₃) hK'
  have h₃' := h₃.trans (mul_le_mul_of_nonneg_right
    (show K ≤ 2*K by linarith only [hK]) (Int.cast_pos.mpr hh).le)
  exact ⟨(le_max_left ..).trans hm₁,(le_max_right ..).trans hm₁,h₅,
    hr p hp hH hh hHrec h₄ h₃',h₆,h₇,h₈⟩

/-- K bounds the ratio of a connection's duration to T/N in either direction.
The common radius works for every N at fixed Q. The bounds control all segments
of the connection and enforce a strict loss for any excursion of diameter g/2
or larger from the input window. -/
theorem connection_scale_of_short (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B₀)
    (hK : 1 ≤ K) (P : ℝ) :
    ∃ B' C c : ℝ, 1 ≤ B' ∧ 0 < C ∧ 0 < c ∧
      ∀ {L B g : ℝ}, 0 < L → 2 ≤ B → 0 < g →
      ∀ᶠ Q : ℝ in atTop, 2 ≤ Q ∧
      ∀ {ν : ℝ}, 0 < ν → ∃ a₀ : ℝ, 0 < a₀ ∧
      ∀ {a : ℝ}, 0 < a → a ≤ a₀ →
      ∀ H₀ : ℤ, 0 < H₀ → ∃ T₀ : ℤ, 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B₀ →
      ∀ {H : ℤ} (hH : 0 < H), Short μ p hT α P Q hH →
        let N := ⌊(T:ℝ)/H⌋₊
        IsRecord μ p hH (α/2) B' ∧ Q-1 ≤ (N:ℝ) ∧ (N:ℝ) ≤ 2*Q^P ∧ 2 ≤ N ∧
        a ≤ 1/((N:ℝ)+1) ∧ 1/(2*(width μ p hT:ℝ)) ≤ a ∧ 2*a+L/N ≤ g/2 ∧
        ∀ {h : ℤ} (hh : 0 < h), (T:ℝ)/(K*N) ≤ h → (h:ℝ) ≤ K*T/N →
          H₀ ≤ h ∧ h ≤ T ∧ IsRecord μ p hh (α/2) B' ∧
          let W := (width μ p hT:ℝ)
          let A := costScale μ p hT
          let u := (width μ p hh:ℝ)
          let F := costScale μ p hh
          L/N ≤ u/W ∧ 2*a*W/u ≤ min 1 ν ∧ 10*B/N ≤ F/A ∧ F/A ≤ 1 ∧
          ∀ {s t : ℤ}, t-s = h → ∀ c₀ : ℝ, ∃ G₀ G₁ : Set ArrayEnv,
            Reads (layers s (midpoint s t)) G₀ ∧ Reads (layers (midpoint s t) t) G₁ ∧
            (iid μ).real G₀ᶜ ≤ ((N:ℝ)^(-8:ℝ))^4 ∧
            (iid μ).real G₁ᶜ ≤ ((N:ℝ)^(-8:ℝ))^4 ∧
            ∀ ω ∈ G₀ ∩ G₁, Control ω s t (fraction (ρ μ p)) c₀ W
              (Shape.slope μ p) (price μ p) A F u N C c B L g := by
  obtain ⟨B',hB',hheight⟩ := height_of_short hμ hp₀ hI hα hK P
  have hα' : α/2 ∈ Ioo (0:ℝ) 1 := ⟨half_pos hα.1,by linarith only [hα.2]⟩
  obtain ⟨C,c,hC,hc,htests⟩ := half_tests hμ hp₀ hI hα hB hα' hB'
  obtain ⟨η,b,D,hη,hb,hD,hbounds⟩ := scale_bounds hμ hp₀ hI hα hB
  let b' := min (b*K^(-1+η)) (b/K^η)
  let D' := max (D*K^η) (D*K)
  have hk := zero_lt_one.trans_le hK
  have hd := zero_lt_one.trans_le hD
  have hb' : 0 < b' := by unfold b'; positivity
  have hD' : 0 < D' := by unfold D'; positivity
  refine ⟨B',2*C,c,hB',by positivity,hc,?_⟩
  intro L B g _hL hB₂ hg
  obtain ⟨N₀,hgood⟩ := eventually_atTop.mp (eventually_ready
    (B:=B) (L:=L) hη.1 hb' hD' hC hc hg)
  filter_upwards [eventually_ge_atTop (3*K+1),eventually_ge_atTop (N₀+1),
    eventually_ge_atTop (4*L/g+1)] with Q hQ hQ₀ hQ₁
  have hQ' : 2 ≤ Q := by linarith only [hQ,hK]
  have hq := (by norm_num : (0:ℝ)<2).trans_le hQ'
  refine ⟨hQ',?_⟩
  intro ν hν
  obtain ⟨a₀,ha₀,hr⟩ := choose_radius (L:=L) hg hD' (by positivity : 0 < 2*Q^P) hν
  refine ⟨a₀,ha₀,?_⟩
  intro a ha ha' H₀ hH₀
  obtain ⟨T₀,hT₀,ht⟩ := hheight Q (by linarith only [hQ]) H₀ hH₀
  obtain ⟨T₁,_,hw⟩ := width_large hμ hp₀ hI (1/a)
  refine ⟨max T₀ T₁,hT₀.trans_le (le_max_left ..),?_⟩
  intro p hp T hT ht₀ hrec H hH hshort
  let N := ⌊(T:ℝ)/H⌋₊
  obtain ⟨hhr,hl,hu,hn,hrow⟩ :=
    ht p hp hT ((le_max_left ..).trans ht₀) hH hshort
  have hn' : 0 < (N:ℝ) := by exact_mod_cast (show 0 < N by omega)
  obtain ⟨ha₁,ha₂,ha₃⟩ := hr ha ha' N hn' (by linarith only [hQ₁,hl]) hu
  refine ⟨hhr,hl,hu,hn,ha₁,
    rounding ha (hw p hp hT ((le_max_right ..).trans ht₀)),ha₂,?_⟩
  intro h hh h₁ h₂
  obtain ⟨hh₀,hh₂,hht,hhr',hhi,hlo,hN⟩ := hrow hh h₁ h₂
  have ht' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hh' : 0 < (h:ℝ) := Int.cast_pos.mpr hh
  have hscale := comparable (hbounds p hp hT hrec hh hht)
    hn' (div_pos ht' hh') hη hb hD hK hhi hlo
  have hready := hgood N (by linarith only [hQ₀,hl]) hscale
  refine ⟨hh₀,hht,hhr',hready.step,ha₃ hscale.width,hready.target,hready.cost,?_⟩
  exact htests p hp hT hrec hh hh₂ hht hhr' (by exact_mod_cast hn) hN hB₂ hready

end LPP.ConnectionScale
