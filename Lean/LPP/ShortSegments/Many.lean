module

public import LPP.ShortSegments.Window
public import LPP.ShortSegments.Step
public import LPP.ShortSegments.Count
import Mathlib.Tactic.Linarith

/-! # Simultaneous near optimality on short intervals, Lemma 7.8 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ShortSegments
open Layer BlockDensity Alternation Deficit

variable {a z a' z' : Site} {π : Path a z} {τ : Path a' z'}
    {ω η : ArrayEnv} {T H : ℤ} {M : ℕ} {d q A C F v c W u D ε δ δ₁ : ℝ}

theorem step_hit (hH : 0 < H) (hM : (M:ℤ)*H ≤ T) (hW : 0 < W) (hu : 0 < u)
    (hD : 0 < D) (hδ₁ : δ₁ ≤ 1) (hδ : δ*W ≤ δ₁*u)
    (ha : layer a = 0) (hz : layer z = T) (ha' : layer a' = 0) (hz' : layer z' = T)
    (hclose : ∀ t ∈ Icc (0:ℤ) T, |pos v c W π t - pos v c W τ t| ≤ δ)
    (i : Fin M)
    (hj : |(Variation.b M H v c W u π i.succ:ℝ) - Variation.b M H v c W u π i.castSucc| ≤ 8*D)
    (hg : gain ω d q π H i.val + gain η d q τ H i.val ≤ ε*F) :
    (ω,η) ∈ shortHit (cutTime 0 H i.val) H d q F v
        (c + (Variation.b M H v c W u π i.castSucc:ℝ)*u) u (8*D+3) ε δ₁ := by
  have hπ₀ := gain_nonneg hH hM ha hz ω d q π i
  have hτ₀ := gain_nonneg hH hM ha' hz' η d q τ i
  obtain ⟨hs,ht⟩ := cut_bounds hH hM i
  obtain ⟨γ,hγ,he⟩ := near_segment ha hz hs hH ht ((le_add_of_nonneg_right hτ₀).trans hg)
  obtain ⟨σ,hσ,hf⟩ := near_segment ha' hz' hs hH ht ((le_add_of_nonneg_left hπ₀).trans hg)
  let b := (Variation.b M H v c W u π i.castSucc:ℝ)
  have h₁ := window_at_cut hW hu hδ₁ hδ i.castSucc b
    (hclose _ ⟨hs,(le_add_of_nonneg_right hH.le).trans ht⟩)
    (show |b-b| ≤ 8*D by rw [sub_self,abs_zero]; positivity)
  have h₂ := window_at_cut hW hu hδ₁ hδ i.succ b
    (hclose _ (by rw [Fin.val_succ,cutTime_succ]; exact ⟨add_nonneg hs hH.le,ht⟩)) hj
  rw [Fin.val_succ,cutTime_succ] at h₂
  refine ⟨_,_,_,_,γ,σ,h₁.1,h₂.1,h₁.2,h₂.2,hγ,hσ,?_⟩
  intro t ht'
  have hh := rescale_close hW hu hδ
    (hclose t ⟨hs.trans ht'.1,ht'.2.trans ht⟩) b
  unfold pos
  rw [he t ht',hf t ht']
  exact hh

/-- The first path's rounded list specifies all centers. A bound on its
variation and both full path deficits suffices for at least half the cuts. -/
theorem many_short (hH : 0 < H) (hM : (M:ℤ)*H ≤ T) (hW : 0 < W) (hu : 0 < u)
    (hD : 0 < D) (hε : 0 < ε) (hF : 0 < F) (hδ₁ : δ₁ ≤ 1) (hδ : δ*W ≤ δ₁*u)
    (hsmall : 2*C*A/(ε*F) ≤ (M:ℝ)/8)
    (ha : layer a = 0) (hz : layer z = T) (ha' : layer a' = 0) (hz' : layer z' = T)
    (hπ : Near ω d q A C π) (hτ : Near η d q A C τ)
    (hclose : ∀ t ∈ Icc (0:ℤ) T, |pos v c W π t - pos v c W τ t| ≤ δ)
    (hvar : Record.variation (Variation.b M H v c W u π) ≤ D*M) :
    ∃ S : Finset (Fin M), M ≤ 2*S.card ∧ ∀ i ∈ S,
      (ω,η) ∈ shortHit (cutTime 0 H i.val) H d q F v
        (c + (Variation.b M H v c W u π i.castSucc:ℝ)*u) u (8*D+3) ε δ₁ := by
  let b := Variation.b M H v c W u π
  let J := fun i : Fin M => |(b i.succ:ℝ) - b i.castSucc|
  let L := fun i : Fin M => gain ω d q π H i.val + gain η d q τ H i.val
  have hl (i : Fin M) : 0 ≤ L i := add_nonneg (gain_nonneg hH hM ha hz ω d q π i)
    (gain_nonneg hH hM ha' hz' η d q τ i)
  have hL : (∑ i, L i)/(ε*F) ≤ (M:ℝ)/8 := by
    refine le_trans (div_le_div_of_nonneg_right ?_ (mul_pos hε hF).le) hsmall
    unfold L
    rw [Finset.sum_add_distrib]
    linarith only [sum_gain hH hM ha hz hπ,sum_gain hH hM ha' hz' hτ]
  obtain ⟨S,hS,hh⟩ := count hD (mul_pos hε hF) J L (fun _ => abs_nonneg _) hl hvar hL
  exact ⟨S,hS,fun i hi => step_hit hH hM hW hu hD hδ₁ hδ ha hz ha' hz' hclose i
    (hh i hi).1 (hh i hi).2⟩

end LPP.ShortSegments
