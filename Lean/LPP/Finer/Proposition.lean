module

public import LPP.Finer.Output
public import LPP.Finer.Uniform
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The upper-strip test and the fresh probability in §10.4, pp. 123–124 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Finer
open BlockDensity ReportGrid InnerBox LowerTail Directional Contact Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B β F : ℝ}

/-- The lower threshold D₀ depends on the deterministic displacement estimate.
The density constant and the minimum duration may also depend on the cap M and
the desired failure probability ε. -/
theorem finer_test (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hβ : β ∈ Ico (0:ℝ) 1) (hF : 0 < F) :
    ∃ D₀ : ℝ, 1 ≤ D₀ ∧ ∀ (M : ℝ) {ε : ℝ}, 0 < ε →
      ∃ (C : ℝ) (T₀ : ℤ), 0 < C ∧ 0 < T₀ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ (f : Frame) (hg : f.Good), T₀ ≤ f.g.T → IsRecord μ p hg.grid.time α B →
        f.g.v = fraction (ρ μ p) → f.g.W = width μ p hg.grid.time →
        f.A = costScale μ p hg.grid.time → f.g.D ∈ Icc D₀ M →
        ∀ C₃ : ℝ, radius f C₃ ≤ F → ∀ {t₀ : ℤ}, t₀ ≤ f.g.bottom f.c →
        f.g.top f.c ≤ 0 → ∀ k : ℕ, ∃ H E,
        Output μ t₀ k f (C₃*f.g.D^β) ε (C/f.A) H E := by
  obtain ⟨R,hR,hs⟩ := scales_of_height_le hμ hp₀ hI 2
  obtain ⟨b,hb,hr⟩ := record_comparable hμ hp₀ hI hα.1.le hB 2
  obtain ⟨D₀,hD₀,hd⟩ := radius_selection hβ hR hF
  refine ⟨D₀,hD₀,?_⟩
  intro M ε hε
  obtain ⟨N,hn⟩ := hd M
  obtain ⟨C,T₁,hC,hT₁,hp'⟩ := uniform_plan hμ hp₀ hI hα hb hε N
  have hR' := zero_lt_one.trans_le hR
  refine ⟨C*R,2*T₁,by positivity,by omega,?_⟩
  intro p hp f hg hT hrec hv hw ha hD C₃ hC₃ t₀ hl ht k
  let H := f.g.T/2
  have h₀ := hg.grid.div_time
  have hH : 0 < H := by unfold H; omega
  have ht₁ : (H:ℝ) ≤ 2*f.g.T := by exact_mod_cast (show H ≤ 2*f.g.T by unfold H; omega)
  have ht₂ : (f.g.T:ℝ) ≤ 2*H := by exact_mod_cast (show f.g.T ≤ 2*H by unfold H; omega)
  have hrec' := hr p hp hg.grid.time hH hrec ht₁ ht₂
  obtain ⟨hw₁,hcost⟩ := hs p hp hH hg.grid.time ht₂
  have hw₂ := (hs p hp hg.grid.time hH ht₁).1
  rw [← hw] at hw₁ hw₂
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hg.grid.time
  have hA' := costScale_pos hμ (hp₀.trans_le hp.1) hH
  have hd' := hD₀.trans hD.1
  have hpow : radius f (C₃*f.g.D^β) ≤ F*f.g.D^β :=
    (radius_power hg hd' hβ.1 C₃).trans
      (mul_le_mul_of_nonneg_right hC₃ (Real.rpow_nonneg (zero_le_one.trans hd') _))
  obtain ⟨h₁,n,hn₀,hn₁,h₂,h₃⟩ := hn f.g.D hD
  obtain ⟨P,L,hready,hstart,hheight,hspeed,haxis,hwidth,hD',hcap,hcert,hbound⟩ :=
    hp' p hp hH (by unfold H; omega) hrec' n hn₀ hn₁ (start f) (f.g.intercept f.c)
  have hfit : P.Fits f (C₃*f.g.D^β) := by
    refine ⟨hready,hspeed.trans hv.symm,haxis,?_,?_,?_,?_⟩
    · have := hg.short
      have := hg.grid.T_eq
      have := hg.margin
      rw [hstart,start,Frame.hi,Frame.r]
      omega
    · rw [hstart,hheight,start,Grid.top]
      unfold H
      omega
    · rw [hD',hwidth]
      have hpow' := Real.rpow_nonneg (zero_le_one.trans hd') β
      calc
        _ ≤ F*f.g.D^β*(f.g.W:ℝ) := mul_le_mul_of_nonneg_right hpow hg.grid.W_pos.le
        _ ≤ F*f.g.D^β*(R * (width μ p hH:ℝ)) :=
          mul_le_mul_of_nonneg_left hw₁ (mul_nonneg hF.le hpow')
        _ ≤ _ := by
          rw [← mul_assoc]
          exact mul_le_mul_of_nonneg_right h₂ (Nat.cast_nonneg _)
    · rw [hD',hwidth]
      refine (mul_le_mul_of_nonneg_left hw₂ (by positivity : 0 ≤ (n:ℝ)+2)).trans ?_
      rw [← mul_assoc]
      exact mul_le_mul_of_nonneg_right h₃ hg.grid.W_pos.le
  have hc : (P.m:ℝ)*P.G.card*L ≤ C*R/f.A := by
    rw [ha]
    refine hbound.trans ((div_le_div_iff₀ hA' hA).mpr ?_)
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left hcost hC.le
  exact ⟨_,_,hfit.output hg hcert hc hl ht hstart hheight (ha.symm ▸ hA)
    (hpow.trans h₁) hcap k⟩

end LPP.Finer

