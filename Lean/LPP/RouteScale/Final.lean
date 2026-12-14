module

public import LPP.RouteScale.Proposition
public import LPP.Targets.Conditional
public import LPP.Routes.Step
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # The uniform conclusion of Proposition 8.2, pp. 105–109 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.RouteScale
open Layer Routes Priced BlockDensity Shape LowerTail Contact Directional
open RewardTubes Slab Targets ConnectionScale RewardTrial LocalKernel

section Path

variable {r : Frame} {zmin σ : ℝ} {ω : ArrayEnv} {j : ℕ}

private theorem matrix_at (hs : ω ∈ r.S) (hj : j < r.p.N) (hσ : |σ| = 1) :
    ω ∈ r.matrix j σ := by
  rcases (abs_eq (by norm_num : (0:ℝ) ≤ 1)).mp hσ with rfl|rfl
  · exact (hs.2 j hj).2.1
  · exact (hs.2 j hj).2.2

/-- Both routes have feasible full paths on the event S. -/
theorem whole_of_mem (h : r.Valid zmin) (hs : ω ∈ r.S) (hσ : |σ| = 1) :
    r.p.Whole σ := by
  have ht : r.p.Targets σ r.d r.q 0 r.cap ω r.p.N := by
    intro j hj
    have hm := matrix_at hs hj hσ
    exact ⟨r.cap,1,(one_mul _).le,Targets.restricted hm.1 hm.2⟩
  exact (Plan.V_close h.time h.space hσ (h.opens hs.1 σ hσ) 0 0 ht).1

/-- Unpack (ii) of the route event. In particular, the full maximum
is attained without leaving the side tube, the absolute bound is in
unscaled units, and every excursion has normalized score below −200 B. -/
theorem connection_ii (h : r.Valid zmin) (hs : ω ∈ r.S) (hj : j < r.p.N)
    (hσ : |σ| = 1) :
    Control ω (r.p.stop j) (r.p.start (j+1)) r.p.v r.p.c r.p.W r.d r.q r.A
      (r.F j) (r.u j) r.p.N r.C r.c r.B r.L r.p.g ∧
    ∀ i ∈ r.p.input σ j,
      (∀ k ∈ r.p.output σ j, ∃ π : Path (site i (r.p.stop j)) (site k (r.p.start (j+1))),
        Stays (r.p.link σ j) π ∧ K ω r.d r.q π.le = π.centeredArrival ω r.d r.q ∧
        |K ω r.d r.q π.le| ≤ 20*r.B*r.A/r.p.N) ∧
      ∀ k : ℤ, ∀ π : Path (site i (r.p.stop j)) (site k (r.p.start (j+1))),
        k ∈ r.p.output (-σ) j ∨ (k ∈ r.p.output σ j ∧ ¬ Stays (r.p.link σ j) π) →
        π.centeredArrival ω r.d r.q/r.A < -200*r.B := by
  have hm := matrix_at hs hj hσ
  have hc := (hs.2 j hj).1
  refine ⟨hc,?_⟩
  intro i hi
  constructor
  · intro k hk
    obtain ⟨π,hπ,he⟩ := hm.1 _ hi _ hk
    exact ⟨π,hπ,he,by simpa only [sub_zero,one_mul,Frame.cap] using hm.2 _ hi _ hk π.le⟩
  · intro k π he
    exact (h.space.control_low hσ hj hc hi π (he.imp_right And.right)).1

end Path

/-- Only finitely many counts can occur after the deterministic parameter
choices. Keep one positive lower bound for their conditional estimates. -/
theorem uniform_constant {m b : ℝ} (hm : 0 < m) (hb : 0 < b) (Y : ℝ) :
    ∃ d : ℝ, 0 < d ∧ ∀ n : ℕ, 2 ≤ n → (n:ℝ) ≤ Y →
      let ξ := (n:ℝ)^(-3:ℝ)
      d ≤ m^(n+1)*(b*ξ^2)^(n-1)*(b*ξ) := by
  let f (n : ℕ) :=
    let ξ := (n:ℝ)^(-3:ℝ)
    m^(n+1)*(b*ξ^2)^(n-1)*(b*ξ)
  suffices ∀ I : Finset ℕ, ∃ d : ℝ, 0 < d ∧ ∀ n ∈ I, 2 ≤ n → d ≤ f n by
    obtain ⟨d,hd,hh⟩ := this (Finset.range (⌊Y⌋₊+1))
    exact ⟨d,hd,fun n hn hY => hh n (Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.le_floor hY))) hn⟩
  intro I
  induction I using Finset.induction_on with
  | empty => exact ⟨1,one_pos,by simp⟩
  | @insert n I _ ih =>
    obtain ⟨d,hd,hh⟩ := ih
    by_cases hn : 2 ≤ n
    · have h : 0 < (n:ℝ) := by exact_mod_cast (show 0 < n by omega)
      have hf : 0 < f n := by dsimp [f]; positivity
      refine ⟨min d (f n),lt_min hd hf,?_⟩
      intro i hi hi'
      rcases Finset.mem_insert.mp hi with rfl|hi
      · exact min_le_right ..
      exact (min_le_left ..).trans (hh i hi hi')
    · refine ⟨d,hd,?_⟩
      intro i hi hi'
      rcases Finset.mem_insert.mp hi with rfl|hi
      · exact (hn hi').elim
      exact hh i hi hi'

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B₀ S : ℝ}

/-- Proposition 8.2 from the conditional estimate for a tested frame.
The positive density constant is common to all allowed connection counts,
centers, heights, endpoint prices, fresh regions and Borel targets. -/
theorem proposition_8_2 (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB₀ : 1 ≤ B₀) (hS : 1 ≤ S) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧
      ∀ {zmin L g B ε : ℝ}, 0 < zmin → zmin ≤ L → 0 < g → g < min (zmin/8) (1/32) →
      2 ≤ B → 0 < ε →
      ∃ P : ℝ, 0 < P ∧ ∀ᶠ Q : ℝ in atTop, 2 ≤ Q ∧
      ∃ a₀ : ℝ, 0 < a₀ ∧ ∀ {a : ℝ}, 0 < a → a ≤ a₀ →
      ∀ {F₀ R : ℝ}, 2 ≤ F₀ → 2 ≤ R →
      ∃ D : ℝ, 0 < D ∧ ∀ᶠ M : ℝ in atTop, 2 ≤ M ∧
      ∃ (δ : ℝ) (T₀ : ℤ), 0 < δ ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B₀ →
      ∃ (N : ℕ) (t : ℤ) (β : ℝ), Q-1 ≤ (N:ℝ) ∧ (N:ℝ) ≤ 2*Q^P ∧ 2 ≤ N ∧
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
  obtain ⟨C,c,b,hC,hc,hb,hroute⟩ := route_scale hμ hp₀ hI hα hB₀ hS
  refine ⟨C,c,hC,hc,?_⟩
  intro zmin L g B ε hmin hL hg hg' hB he
  obtain ⟨P,hP,hq⟩ := hroute hmin hL hg hg' hB he
  refine ⟨P,hP,?_⟩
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
  intro p hp T hT ht₀ hrec
  obtain ⟨N,t,β,hlo,hhi,hN,han,ht',hβ,hw⟩ := ht p hp hT ht₀ hrec
  refine ⟨N,t,β,hlo,hhi,hN,han,ht',hβ,?_⟩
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
