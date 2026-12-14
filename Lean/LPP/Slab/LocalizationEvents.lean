module

public import LPP.Slab.LocalizationBasic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Localization on the intersection of three good events, p. 74 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Stationary Directional Shape LowerTail Tube

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p q ρ z A c R B : ℝ} {m j y : ℤ}
  {w : ℕ} {s : State} {γ : ℕ → Site}

/-- The vertical edge into row m changes the normalized deviation by at
most R, and the reference column is at most B widths from the contact. -/
theorem entrance_offsets (hw : 0 < w) (hρ : |ρ| ≤ R)
    (hj : |(j:ℝ) - m * ρ| ≤ B * w) (y : ℤ) :
    |position ρ (y,m)| / w ≤ |position ρ (y,m-1)| / w + R ∧
    |(y:ℝ) - j| / w ≤ |position ρ (y,m-1)| / w + (R+B) := by
  have hw' : 0 < (w:ℝ) := Nat.cast_pos.mpr hw
  have h₁ : |position ρ (y,m)| / w ≤ |position ρ (y,m-1)| / w + R := by
    have h : position ρ (y,m) = position ρ (y,m-1) - ρ := by simp [position]; ring
    have hr : |ρ| / (w:ℝ) ≤ R :=
      (div_le_self (abs_nonneg _) (by exact_mod_cast hw : (1:ℝ) ≤ w)).trans hρ
    rw [h]
    refine (div_le_div_of_nonneg_right (abs_sub ..) hw'.le).trans ?_
    rw [add_div]
    exact add_le_add le_rfl hr
  refine ⟨h₁,?_⟩
  have h₂ : |(y:ℝ) - j| ≤ |position ρ (y,m)| + |(j:ℝ) - m * ρ| := by
    simpa only [position, mul_comm ρ (m:ℝ), abs_sub_comm ((m:ℝ)*ρ) (j:ℝ)] using
      abs_sub_le (y:ℝ) ((m:ℝ)*ρ) (j:ℝ)
  refine (div_le_div_of_nonneg_right h₂ hw'.le).trans ?_
  rw [add_div,← add_assoc]
  exact add_le_add h₁ ((div_le_iff₀ hw').mpr hj)

/-- Half the penalty at the final counted point absorbs the boundary
term. The other half remains available at any visited point. -/
private theorem absorption {F G S V T Y : ℝ}
    (hc : 0 < c) (hz : 1 ≤ z) (hR : 0 ≤ R) (hB : 0 ≤ B)
    (hl : -z ≤ S) (hS : F + G = S) (hv : 0 ≤ V)
    (hf : F + c*V ≤ z) (he : F + c*T ≤ z)
    (hg : G - c/2*Y ≤ z) (hy : Y ≤ T + (R+B)) :
    |S| ≤ (2 + c/2*(R+B)) * z ∧ V ≤ (6/c + R+B) * z := by
  have h : S + c/2*V ≤ (2+c/2*(R+B)) * z := by
    linarith only [hS,hf,he,hg,mul_le_mul_of_nonneg_left hy hc.le,
      le_mul_of_one_le_right (by positivity : 0 ≤ c/2*(R+B)) hz]
  have hz' := zero_le_one.trans hz
  refine ⟨abs_le.mpr ⟨?_,?_⟩,?_⟩
  · linarith only [hl,hz',show 0 ≤ c/2*(R+B)*z by positivity]
  · linarith only [h,mul_nonneg hc.le hv]
  · apply le_of_mul_le_mul_left _ hc
    rw [add_assoc, ← mul_assoc, mul_add, mul_div_cancel₀ _ hc.ne']
    linarith only [h,hl]

/-- The bound in units of the common threshold. -/
def localizationFactor (c R B : ℝ) := max (2 + c/2*(R+B)) (6/c + R+B+R)

theorem localizationFactor_one_le (hc : 0 < c) (hR : 0 ≤ R) (hB : 0 ≤ B) :
    1 ≤ localizationFactor c R B :=
  (show (1:ℝ) ≤ 2 + c/2*(R+B) by
    exact le_add_of_le_of_nonneg (by norm_num) (by positivity)).trans (le_max_left ..)

/-- A common deterministic event controls all recovering paths, including
their entrance points. The terminal lower bound can be tested at j. -/
theorem localized_of_events (hs : DirectedState μ p s) (hm : 0 < m)
    (hw : 0 < w) (hA : 0 < A) (hc : 0 < c) (hz : 1 ≤ z)
    (hρ : |ρ| ≤ R) (hB : 0 ≤ B) (hj : |(j:ℝ) - m * ρ| ≤ B * w)
    (ht : weights s ∉ deviation m ρ 0 w p q A c z)
    (hl : -z ≤ centered p q 0 (j,m) s / A)
    (hb : ∀ y : ℤ, centered p q (y,m) (j,m) s / A - c/2 * |(y:ℝ)-j| / w ≤ z) :
    Localized p q ρ m j A w (localizationFactor c R B * z) s := by
  have hz' := zero_le_one.trans hz
  have hR := (abs_nonneg _).trans hρ
  have hk := mul_le_mul_of_nonneg_right
    (le_max_right (2+c/2*(R+B)) (6/c+R+B+R)) hz'
  have hpath (γ : ℕ → Site) (hγ : RecoveringPath s γ) (h₀ : γ 0 = 0) :
      |centered p q 0 (j,m) s| / A ≤ localizationFactor c R B * z ∧
      ∀ k : ℕ, (∀ i < k, (γ i).2 < m) →
        |position ρ (γ k)| / w ≤ localizationFactor c R B * z := by
    obtain ⟨n,y,hy,_,a,ha,hv⟩ := recovering_entrance_piece hs hm hγ h₀ q
    have hdev (v : Site) (hv : a.Visits v) :
        a.rowScore (weights s) p q / A + c * (|position ρ v| / w) ≤ z := by
      by_contra! h
      refine ht ⟨⟨0,(y,m-1),a⟩,le_rfl,by dsimp; omega,by simp [position],v,hv,?_⟩
      rw [sub_zero, mul_div_assoc]
      exact h
    have he := hdev _ a.visits_end
    obtain ⟨hr,hd⟩ := entrance_offsets hw hρ hj y
    have hg := hb y
    rw [mul_div_assoc] at hg
    have hS : a.rowScore (weights s) p q / A + centered p q (y,m) (j,m) s / A =
        centered p q 0 (j,m) s / A := by
      rw [ha, ← add_div, centered_add]
    have hbound (v : Site) (h : a.Visits v) :=
      absorption hc hz hR hB hl hS (by positivity) (hdev v h) he hg hd
    constructor
    · rw [← abs_of_pos hA, ← abs_div]
      exact (hbound _ a.visits_end).1.trans (mul_le_mul_of_nonneg_right (le_max_left ..) hz')
    · intro k hlt
      refine le_trans ?_ hk
      rw [add_mul]
      by_cases hkn : k ≤ n
      · exact (hbound _ (hv _ hkn)).2.trans (le_add_of_nonneg_right (mul_nonneg hR hz'))
      have heq : k = n+1 := by
        by_contra h
        have hm' := hlt (n+1) (by omega)
        rw [hy] at hm'
        exact (lt_irrefl _ hm')
      rw [heq,hy]
      exact hr.trans (add_le_add (hbound _ a.visits_end).2 (le_mul_of_one_le_right hR hz))
  exact ⟨(hpath _ (recovering_ray hs.1 0) rfl).1,
    fun γ hγ h₀ => (hpath γ hγ h₀).2⟩

end LPP.Slab
