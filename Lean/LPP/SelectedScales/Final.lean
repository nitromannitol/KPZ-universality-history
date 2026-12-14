module

public import LPP.RouteScale.Final
public import LPP.SelectedScales.Route
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # The uniform conclusion of Proposition 8.2, pp. 105–109 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.RouteScale
open Layer Routes Priced BlockDensity Shape LowerTail Contact Directional
open RewardTubes Slab Targets ConnectionScale RewardTrial LocalKernel

open SelectedScales
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B₀ S : ℝ}

/-- Proposition 8.2 at every pair of records selected by (6.24).
H determines N and H' determines the reward duration. The lower density
constant and the threshold on T precede both choices. -/
theorem proposition_8_2_of_short (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB₀ : 1 ≤ B₀) (hS : 1 ≤ S) {P : ℝ} (hP : 0 < P) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧
      ∀ {zmin L g B ε : ℝ}, 0 < zmin → zmin ≤ L → 0 < g → g < min (zmin/8) (1/32) →
      2 ≤ B → 0 < ε →
      ∀ᶠ Q : ℝ in atTop, 2 ≤ Q ∧
      ∃ a₀ : ℝ, 0 < a₀ ∧ ∀ {a : ℝ}, 0 < a → a ≤ a₀ →
      ∀ {F₀ R : ℝ}, 2 ≤ F₀ → 2 ≤ R →
      ∃ D : ℝ, 0 < D ∧ ∀ᶠ M : ℝ in atTop, 2 ≤ M ∧
      ∃ (δ : ℝ) (T₀ : ℤ), 0 < δ ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B₀ →
      ∀ {H H' : ℤ} (hH : 0 < H) (hH' : 0 < H'),
        Short μ p hT α P Q hH → Short μ p hT α P M hH' →
        let N := ⌊(T:ℝ)/H⌋₊
        let t := RewardScale.τ F₀ (costScale μ p hT) (costScale μ p hH') H'
        ∃ β : ℝ, Q-1 ≤ (N:ℝ) ∧ (N:ℝ) ≤ 2*Q^P ∧ 2 ≤ N ∧
        a ≤ 1/((N:ℝ)+1) ∧ 0 < t ∧ β ∈ Ioc (0:ℝ) (a/4) ∧
        ∀ (s total : ℤ) (z z₁ z₂ : ℝ), (T:ℝ)/S ≤ total → (total:ℝ) ≤ S*T →
        zmin ≤ z₁ → z₁ ≤ z₂ → z₂ ≤ L →
        let w : Plan := ⟨s,total,t,N,fraction (ρ μ p),z,width μ p hT,a,g,z₁,z₂⟩
        let A := costScale μ p hT
        let Y := D*(2+Real.log M)^2
        ∃ F u : ℕ → ℝ,
          (∀ j < w.N, ∃ h : 0 < w.length j, F j = costScale μ p h ∧ u j = (width μ p h:ℝ)) ∧
          let r : Frame := ⟨w,Shape.slope μ p,price μ p,A,B,β,R,F₀,Y,C,c,L,F,u⟩
          r.Valid zmin ∧ MeasurableSet r.S ∧
          (∀ ω ∈ r.S, w.Whole (-1) ∧ w.Whole 1) ∧
          ∀ U : Set Site, Fresh w U → ∃ V : Set ArrayEnv,
            Reads (layers w.t₀ (w.t₀+w.total) \ U) V ∧ (iid μ).real Vᶜ ≤ ε ∧
            ∀ ω ∈ V, ∀ P Q : ℤ → ℝ, r.Bounded P Q →
            ∀ I : Set ℝ, MeasurableSet I → I ⊆ Icc (-4*B) (4*B) →
              δ*volume.real I ≤ (iid μ).real (test U ω (r.S ∩ r.difference P Q ⁻¹' I)) := by
  obtain ⟨C,c,b,hC,hc,hb,hroute⟩ := route_scale_of_short hμ hp₀ hI hα hB₀ hS hP
  refine ⟨C,c,hC,hc,?_⟩
  intro zmin L g B ε hmin hL hg hg' hB he
  have hq := hroute hmin hL hg hg' hB he
  filter_upwards [hq] with Q hQ
  obtain ⟨hq',a₀,ha₀,h⟩ := hQ
  refine ⟨hq',a₀,ha₀,?_⟩
  intro a ha ha' F₀ R hF₀ hR
  obtain ⟨D,hD,hM⟩ := h ha ha' hF₀ hR
  refine ⟨D,hD,?_⟩
  filter_upwards [hM] with M hm
  obtain ⟨h₁,m,T₀,h₂,h₃,ht⟩ := hm
  obtain ⟨δ,hδ,huniform⟩ := uniform_constant h₂ hb (2*Q^P)
  refine ⟨h₁,δ,T₀,hδ,h₃,?_⟩
  intro p hp T hT ht₀ hrec H H' hH hH' hc₁ hc₂
  let N := ⌊(T:ℝ)/H⌋₊
  obtain ⟨β,hlo,hhi,hN,han,ht',hβ,hw⟩ := ht p hp hT ht₀ hrec hH hH' hc₁ hc₂
  refine ⟨β,hlo,hhi,hN,han,ht',hβ,?_⟩
  intro s total z z₁ z₂ hl hu hx hx' hx'' w A Y
  obtain ⟨htime,hspace,hA,F,u,hsc,hs,hext⟩ := hw s total z z₁ z₂ hl hu hx hx' hx''
  refine ⟨F,u,hsc,?_⟩
  intro r
  have hv : r.Valid zmin := ⟨htime,hspace,hN,hA,hB,hF₀,hs⟩
  refine ⟨hv,r.measurable_S,fun _ hω =>
    ⟨whole_of_mem hv hω (by simp : |(-1:ℝ)| = 1),whole_of_mem hv hω abs_one⟩,?_⟩
  intro U hU
  obtain ⟨V,hV,hfail,hpass⟩ := hext U hU
  refine ⟨V,hV,hfail,?_⟩
  intro ω hω P₁ Q₁ hPQ I hi hsub
  have hfinal := Frame.conditional hv h₂ hb (hpass ω hω) hPQ hi hsub
  exact (mul_le_mul_of_nonneg_right (huniform N hN hhi) measureReal_nonneg).trans hfinal

end LPP.RouteScale
