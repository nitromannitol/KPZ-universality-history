module

public import LPP.Finer.List
public import LPP.Finer.Test
import Mathlib.Tactic.Linarith

/-! # Selecting the list and its density coefficient at a fixed radius -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Finer
open BlockDensity Priced LocalKernel Layer LowerTail Directional Contact Slab Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B D ε : ℝ}

theorem select_plan (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 1 ≤ D) (hε : 0 < ε) :
    ∃ (C : ℝ) (T₀ : ℤ), 0 < C ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), T₀ ≤ H → IsRecord μ p hH α B →
      ∀ (s : ℤ) (c : ℝ), ∃ (P : Plan) (L : ℝ), P.Ready ∧ P.s = s ∧ P.H = H ∧
        P.v = fraction (ρ μ p) ∧ P.c = c ∧ P.w = width μ p hH ∧ P.D = D ∧
        (iid μ).real {ω | ¬ P.Captured ω} ≤ ε ∧ P.Certified μ (Shape.slope μ p) (price μ p) L ∧
        (P.m:ℝ)*P.G.card*L ≤ C/costScale μ p hH := by
  obtain ⟨m,r,G,N,hm,hr,hG,hN,hcap⟩ := Tubes.corollary_7_9 hμ hp₀ hI hα hB hD hε
  have hm' : 1 ≤ (m:ℝ) := by exact_mod_cast hm
  have hR : 2 ≤ 2*(m:ℝ) := by linarith only [hm']
  obtain ⟨C,M,hC,hM,hden⟩ := scaled_density hμ hp₀ hI hα hB hR
    (half_pos hr.1) (half_lt_self hr.1)
  refine ⟨1+(m:ℝ)*G.card*C,max N M,by positivity,hM.trans_le (le_max_right ..),?_⟩
  intro p hp H hH h₀ hrec s c
  let P : Plan := ⟨s,H,fraction (ρ μ p),c,width μ p hH,D,m,r,G⟩
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hH
  have hW : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ
    (hp₀.trans_le hp.1) le_rfl)
  have hr' : P.Ready := ⟨hW,hm,by change 2*(m:ℤ) ≤ H; omega,hr,hG⟩
  refine ⟨P,C/costScale μ p hH,hr',rfl,rfl,rfl,rfl,rfl,rfl,?_,?_,?_⟩
  · have he := hcap p hp hH (by omega) hrec (P.v*s+c)
    let G' := {ω | Tubes.Captured H P.v (P.v*s+c) P.w D m r G ω}
    change (iid μ).real (translate (0,s) ⁻¹' G'ᶜ) ≤ ε
    rw [(iid_translate μ _).measureReal_preimage
      ((Tubes.measurableSet_captured ..).compl.nullMeasurableSet)]
    exact he
  · intro j u _ X hx hy E hE
    obtain ⟨ha,hb,hc⟩ := hr'.cuts j
    have hx' : X.InWindow P.v (P.line u) P.w (2*(m:ℝ)) s H (P.cut j) (P.cut (j.val+1)) := by
      have hle := hr.2.trans (by linarith only [hR] : (1:ℝ)/8 ≤ 2*m)
      refine ⟨fun i hi => ⟨by rw [layer_site]; exact ha,by rw [layer_site]; exact hb.trans hc,
        le_trans (hx i hi) hle⟩,fun i hi => ⟨by rw [layer_site]; exact ha.trans hb,
         by rw [layer_site]; exact hc,le_trans (hy i hi) hle⟩⟩
    have ht : (H:ℝ)/(2*m) ≤ (P.cut (j.val+1):ℝ)-P.cut j := by
      have h := (Tubes.time_spacing hm (by omega : 2*(m:ℤ) ≤ H) j.val).1
      simpa only [Plan.cut,P,Int.cast_add,add_sub_add_left_eq_sub] using h
    exact undo_scale (P:=fun E => iid μ (InnerHit X (P.cut j) (P.cut (j.val+1))
      (tube P.v (P.line u) P.w P.r) (tube P.v (P.line u) P.w (P.r-P.r/2))
      (Shape.slope μ p) (price μ p) E)) hC.le hA
      (fun {_} h => hden p hp hH (by omega) hrec hx' ht h) hE
  · rw [← mul_div_assoc]
    exact div_le_div_of_nonneg_right (le_add_of_nonneg_left zero_le_one) hA.le

end LPP.Finer

