module

public import LPP.StripGrid.Chord
public import LPP.StripGrid.Tail
public import LPP.DualRatio.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Strip confinement for a prescribed pair on the limiting scale, p. 149 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.StripGrid
open Landscape TightGrid Contact Shape Layer NeighborWidth LimitCut StripLaw

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b R h r y q c C u : ℝ}
    {ω η : Site → ℝ} {N : ℕ} {a i j z w : Site} {S : Set Site}

open ParabolicPoint FieldLimit

def start (N : ℕ) (v β h y x : ℝ) := snap N v β 0 (h^(2/3:ℝ)*(y+x))
def stop (N : ℕ) (v β h y : ℝ) := snap N v β h (h^(2/3:ℝ)*y)

theorem endpoints (v y s : ℝ) (hβ : 0 < β) (hh : 0 < h) (hr : 0 < r)
    (hx : |u| ≤ r/2) :
    ∀ᶠ N : ℕ in atTop, snap N v β s (h^(2/3:ℝ)*(y+u)) ∈ strip N v β h (3*r/4) y := by
  have hp : 0 < h^(2/3:ℝ) := by positivity
  have hl := ((tendsto_pos (k := fun n => n) tendsto_id hβ v s
    (h^(2/3:ℝ)*(y+u))).div_const (h^(2/3:ℝ)) |>.sub_const y).abs
  rw [mul_div_cancel_left₀ _ hp.ne',add_sub_cancel_left] at hl
  exact (hl.eventually (gt_mem_nhds (show |u| < 3*r/4 by linarith))).mono
    (fun _ hu => le_of_lt hu)

theorem duration_le (N : ℕ) (v β h y u : ℝ) :
    (duration (start N v β h y u) (stop N v β h y):ℝ) ≤ (N:ℝ)*h := by
  simp only [duration,start,stop,layer_snap,mul_zero,Int.floor_zero,sub_zero]
  exact Int.floor_le _

theorem fits {L B W T : ℝ} (hL : 0 < L) (hB : 0 < B) (hβ : 0 < β)
    (hh : 0 < h) (hr : 0 < r) (ht : 0 < T) (ht' : T ≤ N*h)
    (hw : W ≤ B*T^(2/3:ℝ)) :
    L*(β/(4*L*B)*r)*W ≤ r/4*radius N β h := by
  have h₁ := Real.rpow_le_rpow ht.le ht' (by norm_num : (0:ℝ) ≤ 2/3)
  refine (mul_le_mul_of_nonneg_left
    (hw.trans (mul_le_mul_of_nonneg_left h₁ hB.le)) (by positivity)).trans_eq ?_
  rw [Real.mul_rpow (by positivity : (0:ℝ) ≤ N) hh.le,radius,space]
  field_simp

theorem pair (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1) (hβ : 0 < β) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ h > (0:ℝ), ∀ r > (0:ℝ), ∀ y u : ℝ, |u| ≤ r/2 →
      ∀ᶠ N in atTop, start N v β h y u ≤ stop N v β h y ∧
        layer (start N v β h y u) < layer (stop N v β h y) ∧
        (iid μ).real {ω | ¬Stays (strip N v β h r y) ω
          (start N v β h y u) (stop N v β h y)} ≤ C*Real.exp (-c*r) := by
  have hR : 0 ≤ |deriv (simplex μ) v| + 1 := by positivity
  obtain ⟨L,C,c,hL,hC,hc,hn⟩ := narrow_tail hμ hR
  obtain ⟨_,B,_,hB,hw⟩ := DualRatio.scales hμ hR
  let k := β/(4*L*B)
  have hk : 0 < k := by unfold k; positivity
  refine ⟨C,c*k,hC,by positivity,?_⟩
  intro h hh r hr y u hu
  have ha := approaches_snap (k := fun n => n) tendsto_id hβ v (0,h^(2/3:ℝ)*(y+u))
  have hz := approaches_snap (k := fun n => n) tendsto_id hβ v (h,h^(2/3:ℝ)*y)
  have he := endpoints v y h hβ hh hr (u:=0) (by rw [abs_zero]; positivity)
  rw [add_zero] at he
  filter_upwards [eventually_gt_atTop (0:ℕ),aligned hμ hv tendsto_id hβ hh ha hz,
    endpoints v y 0 hβ hh hr hu,he] with N hN ht h₁ h₂
  obtain ⟨ht,ha,hq,hal⟩ := ht
  refine ⟨ha,sub_pos.mp ht,?_⟩
  rw [neg_mul, mul_assoc,← neg_mul]
  refine le_trans ?_ (hn _ hq ha ht hal (k*r) (by positivity))
  refine measureReal_mono fun ω hω hgood => hω ?_
  exact stays hμ hN hβ hh ht hal h₁ h₂ hgood (fits hL hB hβ hh hr (Int.cast_pos.mpr ht)
    (duration_le N v β h y u) (hw _ hq ht).2.1)

end LPP.StripGrid
