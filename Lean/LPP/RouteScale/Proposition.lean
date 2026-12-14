module

public import LPP.RouteScale.Data
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Uniform parameters and exterior test for Proposition 8.2, pp. 105–108 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.RouteScale
open Layer Routes Priced BlockDensity Shape LowerTail Contact Directional
open RewardTubes Slab Targets ConnectionScale

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B₀ S : ℝ}

/-- The ordered choices of connection count, tube radius, reward height
and common core radius. All tests are independent of endpoint prices and
the target set. Their union costs at most ε in exterior probability. -/
theorem route_scale (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB₀ : 1 ≤ B₀) (hS : 1 ≤ S) :
    ∃ C c b : ℝ, 0 < C ∧ 0 < c ∧ 0 < b ∧
      ∀ {zmin L g B ε : ℝ}, 0 < zmin → zmin ≤ L → 0 < g → g < min (zmin/8) (1/32) →
      2 ≤ B → 0 < ε →
      ∃ P : ℝ, 0 < P ∧ ∀ᶠ Q : ℝ in atTop, 2 ≤ Q ∧
      ∃ a₀ : ℝ, 0 < a₀ ∧ ∀ {a : ℝ}, 0 < a → a ≤ a₀ →
      ∀ {F₀ R : ℝ}, 2 ≤ F₀ → 2 ≤ R →
      ∃ D : ℝ, 0 < D ∧ ∀ᶠ M : ℝ in atTop, 2 ≤ M ∧
      ∃ (m : ℝ) (T₀ : ℤ), 0 < m ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B₀ →
      ∃ (N : ℕ) (t : ℤ) (β : ℝ), Q-1 ≤ (N:ℝ) ∧ (N:ℝ) ≤ 2*Q^P ∧ 2 ≤ N ∧
        a ≤ 1/((N:ℝ)+1) ∧ 0 < t ∧ β ∈ Ioc (0:ℝ) (a/4) ∧
        ∀ (s total : ℤ) (z z₁ z₂ : ℝ), (T:ℝ)/S ≤ total → (total:ℝ) ≤ S*T →
        zmin ≤ z₁ → z₁ ≤ z₂ → z₂ ≤ L →
        let w : Plan := ⟨s,total,t,N,fraction (ρ μ p),z,width μ p hT,a,g,z₁,z₂⟩
        let A := costScale μ p hT
        let Y := D*(2+Real.log M)^2
        w.Timed ∧ w.Spatial zmin L ∧ 0 < A ∧
        ∃ F u : ℕ → ℝ,
          (∀ j < w.N, ∃ h : 0 < w.length j, F j = costScale μ p h ∧ u j = (width μ p h:ℝ)) ∧
          (∀ j < w.N, 0 < F j ∧ 10*B/w.N ≤ F j/A ∧ F j/A ≤ 1) ∧
          ∀ U : Set Site, Fresh w U → ∃ V : Set ArrayEnv,
            Reads (layers w.t₀ (w.t₀+w.total) \ U) V ∧ (iid μ).real Vᶜ ≤ ε ∧
            ∀ ω ∈ V, Passed μ w U (Shape.slope μ p) (price μ p) A B β R F₀ Y C c L m b F u ω := by
  obtain ⟨B',P,C,c,hB',hP,hC,hc,hscale⟩ := connection_scale hμ hp₀ hI hα hB₀
    (show 1 ≤ 4*S by linarith only [hS])
  have hα' : α/2 ∈ Ioo (0:ℝ) 1 := ⟨half_pos hα.1,by linarith only [hα.2]⟩
  obtain ⟨b,r₀,hb,hr₀,hlinks⟩ := link_tests hμ hp₀ hI hα' hB'
  refine ⟨C,c,b,hC,hc,hb,?_⟩
  intro zmin L g B ε hmin hL hg hg' hB he
  have hL' := hmin.trans_le hL
  refine ⟨P,hP,?_⟩
  filter_upwards [hscale hL' hB hg,ConnectionScale.eventually_error hr₀ (half_pos he)]
    with Q h₁ herr
  obtain ⟨hQ,hchoose⟩ := h₁
  let Y₀ := 2*Q^P
  have hY : 1 ≤ Y₀ := one_le_mul_of_one_le_of_one_le one_le_two
    (Real.one_le_rpow (one_le_two.trans hQ) hP.le)
  obtain ⟨ν,H₀,hν,hH₀,hlink⟩ := hlinks Y₀
  obtain ⟨a₀,ha₀,ha⟩ := hchoose hν
  refine ⟨hQ,min a₀ (1/16),by positivity,?_⟩
  intro a ha' has F₀ R hF₀ hR
  obtain ⟨T₁,hT₁,hheight⟩ := ha ha' (has.trans (min_le_left ..)) H₀ hH₀
  have har : a ∈ Ioo (0:ℝ) (1/8) :=
    ⟨ha',lt_of_le_of_lt (has.trans (min_le_right ..)) (by norm_num)⟩
  obtain ⟨D,hD,hr⟩ := uniform_rewards hμ hp₀ hI hα hB₀ hL'.le har hF₀ hR hY he hS
  refine ⟨D,hD,?_⟩
  filter_upwards [hr] with M hm
  obtain ⟨hM,m,T₂,hm₀,hT₂,hreward⟩ := hm
  refine ⟨hM,m,max T₂ (max T₁ ⌈4*S*Y₀⌉),hm₀,hT₂.trans_le (le_max_left ..),?_⟩
  intro p hp T hT hlarge hrec
  obtain ⟨h₂,h₃⟩ := max_le_iff.mp hlarge
  obtain ⟨h₄,h₅⟩ := max_le_iff.mp h₃
  obtain ⟨t,ht,htiny,β,hβ,htest⟩ := hreward p hp hT h₂ hrec
  obtain ⟨_,_,N,_,_,hlo,hhi,hN,haN,hround,hdrift,hdata⟩ := hheight p hp hT h₄ hrec
  have hrow : Every μ p hT N a (α/2) B' ν H₀ S C c B L g := hdata
  have hn : 1 ≤ (N:ℝ) := by exact_mod_cast (show 1 ≤ N by omega)
  have htrial := htest N hn hhi
  have hbig : 4*S*Y₀ ≤ T := Int.ceil_le.mp h₅
  obtain ⟨_,hr₁,he₁,he₂⟩ := herr N hlo
  have hfail := (mul_le_mul_of_nonneg_left he₁ (Nat.cast_nonneg N)).trans he₂
  refine ⟨N,t,β,hlo,hhi,hN,haN,ht,hβ,?_⟩
  intro s total z z₁ z₂ hl hu hx hx' hx'' w
  have hw : 0 < (width μ p hT:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hs : w.Spatial zmin L :=
    ⟨hw,hround,hx,hx',hx'',hg,hg'.trans_le (min_le_left ..),hdrift⟩
  exact assemble hμ hp₀ hp he hS hlink hN hhi hr₁ hfail hs rfl rfl ht
    hl hu htiny hbig hrow htrial

end LPP.RouteScale
