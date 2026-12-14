module

public import LPP.TestPieces.Absorb
import Mathlib.Tactic.Linarith

/-! # Concatenation proves the full central test (10.1), p. 118 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.TestPieces
open BlockDensity Walk TestLayers Priced

variable {μ : Measure ℝ} {o : Option Site} {ω : ArrayEnv} {X : Site → ℝ}
    {d b A b₀ B θ Z C ρ γ : ℝ} {s t l r u : ℤ} {i j₀ : ℕ}

theorem bounds_length (u : ℤ) (m : ℕ) (e : Fin 3) :
    (bounds u m e).2 - (bounds u m e).1 ≤ 2^(m+1) := by
  have hp : 0 < (2:ℤ)^m := by positivity
  fin_cases e
  · change (u-2^m)-(u-2^(m+1)) ≤ 2^(m+1)
    omega
  · change u+2^(m+1)-(u+2^m) ≤ 2^(m+1)
    omega
  change (bounds u m 2).2 - (bounds u m 2).1 ≤ 2^(m+1)
  by_cases he : m = 0
  · subst m
    simp [bounds]
  simp [bounds,he]

theorem all_control (hb₀ : 0 < b₀) (hθ : θ ∈ Ioc (0:ℝ) 1) (hZ : 1 ≤ Z) (hC : 1 ≤ C)
    (hround : ∀ t : ℤ, ∀ a : ℝ, ∃ x : ℤ, |X (site x t)-a| ≤ decay θ j₀)
    (hc : layers l r ⊆ ⋃ m ∈ pieces i, ⋃ e, part u m e)
    (h : ∀ m ∈ pieces i, ∀ e : Fin 3, Good μ o ω X d b A b₀ B θ Z C j₀ i m
      (max l (bounds u m e).1) (min r (bounds u m e).2))
    (hl : l ≤ s) (hs : s ≤ t) (hr : t ≤ r) :
    Control μ o ω X d b A b₀ B (2^i) s t
      (∑ a ∈ indices i, drift θ j₀ i a) (∑ a ∈ indices i, price θ Z C j₀ i a) := by
  refine combine (l := fun a => (bounds u a.1 a.2).1) (r := fun a => (bounds u a.1 a.2).2)
    (by positivity) hs ?_ ?_ ?_
  · exact fun _ _ => ⟨(decay_pos ..).le,
      (decay_pos ..).le.trans (le_z hθ.1.le hZ hC ..)⟩
  · intro w hw
    have hv : site 0 w ∈ layers l r := by
      rw [layers,mem_ofPred_eq,layer_site]
      exact ⟨hl.trans_lt hw.1,hw.2.trans hr⟩
    obtain ⟨m,hm,he⟩ := mem_iUnion₂.mp (hc hv)
    obtain ⟨e,hp⟩ := mem_iUnion.mp he
    rw [part_eq,layers,mem_ofPred_eq,layer_site] at hp
    exact ⟨(m,e),Finset.mem_product.mpr ⟨hm,Finset.mem_univ _⟩,hp⟩
  · rintro ⟨m,e⟩ hm x y hx hxy hy ha hb
    have hw := bounds_length u m e
    exact (h m (Finset.mem_product.mp hm).1 e).control hb₀ hθ hZ hC hround
      (max_le (hl.trans hx) ha) hxy (le_min (hy.trans hr) hb) ((sub_le_sub hb ha).trans hw)

theorem regular (hρ : 0 < ρ) (hγ : 0 < γ) (hb₀ : 0 < b₀) (hθ : θ ∈ Ioc (0:ℝ) 1) :
    ∀ᶠ j₀ : ℕ in atTop, ∀ {Z C : ℝ}, 1 ≤ Z → 1 ≤ C →
    ∃ R : ℝ, 0 < R ∧ ∀ {i : ℕ} {μ : Measure ℝ} {o : Option Site} {ω : ArrayEnv}
      {X : Site → ℝ} {d b A B : ℝ} {l r u : ℤ},
      (∀ t : ℤ, ∀ a : ℝ, ∃ x : ℤ, |X (site x t)-a| ≤ decay θ j₀) →
      layers l r ⊆ ⋃ m ∈ pieces i, ⋃ e, part u m e →
      (∀ m ∈ pieces i, ∀ e : Fin 3, Good μ o ω X d b A b₀ B θ Z C j₀ i m
        (max l (bounds u m e).1) (min r (bounds u m e).2)) →
      Regular μ o ω X d b A b₀ γ R B (ρ*2^i) l r := by
  filter_upwards [drift_small hθ.1 (lt_min hρ zero_lt_one)] with j₀ hj
  intro Z C hZ hC
  have hR : 0 < Z/decay θ j₀+C :=
    add_pos (div_pos (zero_lt_one.trans_le hZ) (decay_pos ..)) (zero_lt_one.trans_le hC)
  obtain ⟨R,hR',hx⟩ := absorb_log hγ hb₀ hR
  refine ⟨R,hR.trans_le hR',?_⟩
  intro i μ o ω X d b A B l r u hround hc h
  have hd := lt_min_iff.mp (hj i)
  have hp := price_bound hZ hC hd.2.le
  refine regular_of_control (by positivity) hb₀
    (Finset.sum_nonneg fun _ _ => (decay_pos ..).le) hd.2.le hd.1 hp hR' hx ?_
  exact fun _ _ => all_control hb₀ hθ hZ hC hround hc h

end LPP.TestPieces
