module

public import LPP.Slab.TubeBasic
public import LPP.Tube.Comparison
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Covering the possible starts in a tube by intervals of one width, p. 75 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Tube Shape LowerTail

/-- All row pieces in the height range of (3.17) starting at transverse
distance at most R widths. Their starting rows may also vary. -/
def tubeBound (H : ℤ) (ρ R : ℝ) (w : ℕ) (p q A c z : ℝ) : Set (Site → ℝ) :=
  {ω | ∀ b : Piece, 0 ≤ b.start.2 → b.finish.2 < 2*H →
    |position ρ b.start| ≤ R*w → ∀ v, b.path.Visits v →
      b.score ω p q / A + c*|position ρ v|/w ≤ z}

private def centers (R : ℝ) : Finset ℤ := Finset.Icc ⌊-R⌋ ⌊R⌋

private theorem center_exists {x R : ℝ} {w : ℕ} (hw : 0 < w) (hx : |x| ≤ R*w) :
    ∃ i ∈ centers R, |x - i*(w:ℝ)| ≤ w ∧ |(i:ℝ)*w| ≤ (R+1)*w := by
  have hw' : (0:ℝ) < w := Nat.cast_pos.mpr hw
  have hu : x / w ≤ R := (div_le_iff₀ hw').mpr (abs_le.mp hx).2
  have hl : -R ≤ x / w := (le_div_iff₀ hw').mpr (by rw [neg_mul]; exact (abs_le.mp hx).1)
  let i := ⌊x / w⌋
  have hi : |x - i*(w:ℝ)| ≤ w := by
    have hlo := (le_div_iff₀ hw').mp (Int.floor_le (x / w))
    have hhi := (div_lt_iff₀ hw').mp (Int.lt_floor_add_one (x / w))
    rw [abs_le]
    unfold i
    constructor <;> linarith only [hlo,hhi,hw']
  refine ⟨i,Finset.mem_Icc.mpr ⟨Int.floor_mono hl,Int.floor_mono hu⟩,hi,?_⟩
  rw [add_mul,one_mul]
  simpa only [sub_sub_cancel] using
    (abs_sub x (x - i*(w:ℝ))).trans (add_le_add hx hi)

private theorem tubeBound_of_cover {H : ℤ} {ρ R p q A c z : ℝ} {w : ℕ}
    {ω : Site → ℝ} (hw : 0 < w) (hc : 0 < c)
    (he : ∀ i ∈ centers R, ω ∉ deviation H ρ (i*(w:ℝ)) w p q A c z) :
    ω ∈ tubeBound H ρ R w p q A c (z+c*(R+1)) := by
  intro b hb hf hs v hv
  obtain ⟨i,hi,hb',hi'⟩ := center_exists hw hs
  have ht : b.score ω p q / A + c * |position ρ v - i*(w:ℝ)| / w ≤ z := by
    by_contra! h
    exact he i hi ⟨b,hb,hf,hb',v,hv,h⟩
  have hpos : |position ρ v| ≤ |position ρ v - i*(w:ℝ)| + (R+1)*w := by
    simpa only [sub_add_cancel] using (abs_add_le (position ρ v - i*(w:ℝ)) (i*(w:ℝ))).trans
      (add_le_add le_rfl hi')
  have hw' : (0:ℝ) < w := Nat.cast_pos.mpr hw
  have h := div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hpos hc.le) hw'.le
  rw [mul_add,add_div,← mul_assoc c, mul_div_cancel_right₀ _ hw'.ne'] at h
  linarith only [ht,h]

private theorem cover_probability {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {H : ℤ} {ρ R p q A c C : ℝ} {w : ℕ} (hw : 0 < w) (hc : 0 < c)
    (hC : 0 < C)
    (h : ∀ γ z : ℝ, 0 ≤ z →
      (iid μ).real (deviation H ρ γ w p q A c z) ≤ C * Real.exp (-c*z)) :
    1/2 ≤ (iid μ).real (tubeBound H ρ R w p q A c
      ((2*(centers R).card*C + 1)/c + c*(R+1))) := by
  let K := ((centers R).card:ℝ)
  let z := (2*K*C + 1)/c
  have hK : 0 ≤ K := Nat.cast_nonneg _
  have hz : 0 < z := by unfold z; positivity
  let E := fun i : ℤ => deviation H ρ (i*(w:ℝ)) w p q A c z
  have hE : MeasurableSet (⋃ i ∈ centers R, E i) :=
    MeasurableSet.iUnion fun i => MeasurableSet.iUnion fun _ => measurableSet_deviation ..
  have he : (iid μ).real (⋃ i ∈ centers R, E i) ≤ 1/2 := by
    refine (measureReal_biUnion_finset_le (centers R) E).trans ?_
    refine le_trans (Finset.sum_le_sum (fun i _ => h (i*(w:ℝ)) z hz.le)) ?_
    rw [Finset.sum_const,nsmul_eq_mul]
    change K * (C * Real.exp (-c*z)) ≤ 1/2
    rw [← mul_assoc,neg_mul,Real.exp_neg,← div_eq_mul_inv,div_le_div_iff₀
      (Real.exp_pos _) (by norm_num)]
    have hcz : c*z = 2*K*C + 1 := mul_div_cancel₀ _ hc.ne'
    linarith only [hcz,Real.add_one_le_exp (c*z)]
  refine le_trans ?_ (measureReal_mono (s₁ := (⋃ i ∈ centers R, E i)ᶜ) ?_)
  · rw [probReal_compl_eq_one_sub hE]
    linarith only [he]
  · intro ω hω
    exact tubeBound_of_cover (z := z) hw hc fun i hi hi' => hω (mem_iUnion₂.mpr ⟨i,hi,hi'⟩)

/-- A fixed factor in the range of starting columns costs only a fixed
change of threshold. This gives a single event for all possible cuts k. -/
theorem tubeBound_half {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}
    (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ c : ℝ, 0 < c ∧ ∀ R : ℝ, 0 < R → ∃ z : ℝ, 0 < z ∧
      ∀ p ∈ Icc p₀ p₁, ∀ ρ ∈ contacts μ p, ∀ {H : ℤ} (hH : 0 < H),
        1/2 ≤ (iid μ).real (tubeBound H ρ R (width μ p hH) p (price μ p)
          (costScale μ p hH) c z) := by
  obtain ⟨_,c,C,_,hc,hC,h⟩ := contact_estimates hμ hp₀ hI
  refine ⟨c,hc,fun R hR =>
    ⟨(2*(centers R).card*C + 1)/c + c*(R+1),by positivity,?_⟩⟩
  intro p hp ρ hρ H hH
  exact cover_probability (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl) hc hC
    ((h p hp hH le_rfl).2.2 ρ hρ).2

end LPP.Slab
