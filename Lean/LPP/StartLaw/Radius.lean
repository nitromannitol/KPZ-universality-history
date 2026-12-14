module

public import LPP.StartLaw.Barrier
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Localization by the terminal window and the initial barrier, p. 140 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology

namespace LPP.StartLaw
open Layer hiding Z
open Stationary Directional Shape Landscape LowerTail Contact NeighborWidth
open Profile (Z H pinned Row Realization)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T i j k : ℤ} {s : State}
  {ω : Site → ℝ} {d q v R C c z : ℝ}

def center (v : ℝ) (T j : ℤ) : ℝ := j-v*T

theorem rounded (hv : v ∈ Icc (0:ℝ) 1) (hT : 0 < T) (j : ℤ) :
    ∃ k : ℤ, Feasible T j k ∧ |(k:ℝ)-center v T j| ≤ 1 := by
  have ht : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  refine ⟨⌊center v T j⌋,feasible_iff.mpr ⟨Int.le_floor.mpr ?_,?_⟩,
    abs_le.mpr ⟨by linarith only [Int.lt_floor_add_one (center v T j)],
    by linarith only [Int.floor_le (center v T j)]⟩⟩
  · rw [Int.cast_sub,center]
    exact sub_le_sub_left (mul_le_of_le_one_left ht.le hv.2) _
  · exact Int.cast_le.mp ((Int.floor_le _).trans (sub_le_self (j:ℝ) (mul_nonneg hv.1 ht.le)))

theorem centered_upper {w : ℕ} {a : ℝ} (hw : 0 < w) (hc : 0 < c)
    (hi : Feasible T j i)
    (hs : ω ∉ layerAlarm 0 T v (center v T j) w d q a c z) :
    K ω d q hi / a + c*(|(i:ℝ)-center v T j|/w) ≤ z := by
  obtain ⟨π,hπ⟩ := exists_geodesic ω hi
  have he : x v (center v T j) w (site j T) = 0 := by
    rw [x,layer_site]
    exact div_eq_zero_iff.mpr (.inl (sub_self _))
  have hl : x v (center v T j) w (site i 0) = ((i:ℝ)-center v T j)/w := by
    simp [x,site,layer]
  have hd := abs_sub_le_diam v (center v T j) w π π.visits_start π.visits_end
  rw [he,hl,sub_zero,abs_div,abs_of_pos (show 0 < (w:ℝ) from Nat.cast_pos.mpr hw)] at hd
  rw [K_eq_geodesic_score ω d q hi hπ]
  refine (add_le_add le_rfl (mul_le_mul_of_nonneg_left hd hc.le)).trans (le_of_not_gt fun hh => ?_)
  exact hs ⟨_,_,π,by simp,by simp,.inr (by rw [he]; norm_num),hh⟩

def factor (b c : ℝ) : ℝ := 2*(2*b + 1 + b*c/2)/(b*c)

theorem factor_pos {b : ℝ} (hb : 0 < b) (hc : 0 < c) : 0 < factor b c := by
  unfold factor
  positivity

theorem radius_algebra {b x a u f g D : ℝ}
    (hb : 0 < b) (hc : 0 < c) (hx : 0 < x) (ha : b*x ≤ a) (hz : 1 ≤ z)
    (hf : f/a + c*D ≤ z) (hg : |g| ≤ z*a)
    (hu : |u|/x ≤ z + b*c/2*(D+1)) (he : g ≤ u + f) :
    D ≤ factor b c*z := by
  have ha' := (mul_pos hb hx).trans_le ha
  have hu' : b*(u/a) ≤ |u|/x := by
    rw [← mul_div_assoc,div_le_div_iff₀ ha' hx]
    refine le_trans ?_ (mul_le_mul_of_nonneg_left ha (abs_nonneg _))
    linarith only [mul_le_mul_of_nonneg_right (le_abs_self u) (mul_pos hb hx).le]
  have hg' : -z ≤ g/a := (le_div_iff₀ ha').mpr (by linarith only [(abs_le.mp hg).1])
  have he' := div_le_div_of_nonneg_right he ha'.le
  rw [add_div] at he'
  have hs : c*D ≤ 2*z + u/a := by linarith only [hf,hg',he']
  unfold factor
  rw [div_mul_eq_mul_div,le_div_iff₀ (mul_pos hb hc)]
  linarith only [mul_le_mul_of_nonneg_left hs hb.le,hu',hu,
    mul_le_mul_of_nonneg_left hz (mul_pos hb hc).le]

theorem radius {w : ℕ} {b a : ℝ} (hw : 0 < w) (hb : 0 < b) (hc : 0 < c)
    (ha : b*Real.sqrt w ≤ a) (hz : 1 ≤ z)
    (hT : 0 < T) (hs : ∀ x, Update x s) (hk : Feasible T j k)
    (hk' : |(k:ℝ)-center v T j| ≤ 1)
    (h₁ : array s ∉ layerAlarm 0 T v (center v T j) w d q a c z)
    (h₂ : |K (array s) d q hk| ≤ z*a)
    (h₃ : s ∉ barrier d k w (b*c/2) z) :
    |(start T j s:ℝ)-center v T j| ≤ factor b c*z*w := by
  have hw' : 0 < (w:ℝ) := Nat.cast_pos.mpr hw
  obtain ⟨hi,hm⟩ := maximizes hs hT j d q
  let i := start T j s
  rw [← div_le_iff₀ hw']
  refine radius_algebra (u := Z d i s-Z d k s) hb hc (Real.sqrt_pos.mpr hw') ha hz
    (centered_upper hw hc hi h₁) h₂ ?_ (by dsimp [i]; linarith only [hm k hk])
  have ht : |(i:ℝ)-k|/w ≤ |(i:ℝ)-center v T j|/w + 1 := by
    rw [div_le_iff₀ hw',add_mul,div_mul_cancel₀ _ hw'.ne',one_mul]
    have h' : 1 ≤ (w:ℝ) := by exact_mod_cast hw
    linarith only [abs_sub_le (i:ℝ) (center v T j) k,abs_sub_comm (center v T j) k,hk',h']
  have hu : |Z d i s-Z d k s|/Real.sqrt w - (b*c/2)*|(i:ℝ)-k|/w ≤ z :=
    le_of_not_gt (fun h => h₃ ⟨i,h⟩)
  rw [mul_div_assoc] at hu
  exact (sub_le_iff_le_add.mp hu).trans (add_le_add le_rfl
    (mul_le_mul_of_nonneg_left ht (by positivity)))

end LPP.StartLaw
