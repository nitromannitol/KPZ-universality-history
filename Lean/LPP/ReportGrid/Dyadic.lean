module

public import LPP.ReportGrid.Period
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

/-! # Constructing principal and fine grids with dyadic meshes -/

@[expose] public section
noncomputable section

namespace LPP.ReportGrid.Grid

def dyadic (r W l : ℕ) (v vn D : ℝ) : Grid :=
  ⟨2^r,W,2^l,v,vn,D⟩

/-- The nearest multiple of two divided by the finest principal time mesh. -/
def rounded (v : ℝ) (h : ℤ) : ℝ :=
  2*(RewardTubes.nearest (v*h/2):ℝ)/h

variable {g p : Grid} {r r' W W' l : ℕ} {v vn D D' : ℝ} {u : ℤ}

theorem rounded_bound (v : ℝ) (hu : 0 < u) : |v-rounded v u| ≤ 1/(u:ℝ) := by
  have hp : (0:ℝ)<u := by exact_mod_cast hu
  have h := RewardTubes.nearest_bounds (v*u/2)
  rw [rounded,le_div_iff₀ hp,← abs_of_pos hp,← abs_mul,abs_of_pos hp,sub_mul,
    div_mul_cancel₀ _ hp.ne',abs_le]
  constructor <;> linarith only [h.1,h.2]

theorem principal_of_rounded (hg : g.Valid) (hu : 0 < u) (hd : u ∣ g.h)
    (hv : g.vn = rounded g.v u) : g.Principal := by
  obtain ⟨k,hk⟩ := hd
  have he : 2*((g.h/2:ℤ):ℝ) = (u:ℝ)*k := by
    exact_mod_cast hg.h_even.symm.trans hk
  have hp : (0:ℝ)<u := by exact_mod_cast hu
  refine ⟨RewardTubes.nearest (g.v*u/2)*k,?_⟩
  rw [hv,rounded,Int.cast_mul]
  field_simp
  linear_combination (RewardTubes.nearest (g.v*u/2):ℝ) * he

theorem dyadic_valid (hr : 4 ≤ r) (hW : 0 < W) (hl : 1 ≤ l)
    (hv : |v-vn| * (2:ℝ)^r ≤ W) (hD : 4*(2:ℝ)^l+10 ≤ D) :
    (dyadic r W l v vn D).Valid := by
  unfold dyadic
  refine ⟨by dsimp; positivity,?_,hW,?_,?_,?_,?_⟩
  · exact pow_dvd_pow (2:ℤ) hr
  · exact pow_le_pow_right₀ (by decide : (1:ℤ) ≤ 2) hl
  · simpa only [pow_one] using pow_dvd_pow (2:ℤ) hl
  · simpa using hv
  · simpa using hD

theorem refines_of_dvd (hg : g.Valid) (hp : p.Valid) (hv : g.v = p.v)
    (hn : g.vn = p.vn) (hΛ : g.Λ = p.Λ) (ht : g.T ∣ p.T) (hw : g.W ≤ p.W) :
    g.Refines p := by
  refine ⟨hv,hn,?_,?_⟩
  · obtain ⟨k,hk⟩ := ht
    rw [hg.T_eq,hp.T_eq,mul_assoc] at hk
    exact ⟨k,mul_left_cancel₀ (by decide : (8:ℤ) ≠ 0) hk⟩
  · rw [span,span,hΛ]
    exact mul_dvd_mul_left _ (pow_dvd_pow (2:ℤ) (Nat.log_mono_right hw))

theorem dyadic_refines (hg : (dyadic r W l v vn D).Valid)
    (hp : (dyadic r' W' l v vn D').Valid) (hr : r ≤ r') (hw : W ≤ W') :
    (dyadic r W l v vn D).Refines (dyadic r' W' l v vn D') :=
  refines_of_dvd hg hp rfl rfl rfl (pow_dvd_pow _ hr) hw

theorem dyadic_nested (hg : (dyadic r W l v vn D).Valid)
    (hp : (dyadic r' W' l v vn D').Valid) (hr : r+3 ≤ r') (hw : W ≤ W')
    (hD : 4*(D*W) ≤ D'*W') :
    (dyadic r W l v vn D).Nested (dyadic r' W' l v vn D') := by
  refine ⟨dyadic_refines hg hp (by omega) hw,?_,hD⟩
  change 8*(2:ℤ)^r ≤ 2^r'
  rw [mul_comm,show (8:ℤ) = 2^3 by decide,← pow_add]
  exact pow_le_pow_right₀ (by decide) hr

end LPP.ReportGrid.Grid

