module

public import LPP.RouteScale.Data
public import LPP.SelectedScales.Reward
public import LPP.SelectedScales.Connection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Uniform parameters and exterior test for Proposition 8.2, pp. 105–108 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.RouteScale
open Layer Routes Priced BlockDensity Shape LowerTail Contact Directional
open RewardTubes Slab Targets ConnectionScale Reward SelectedScales

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B₀ S : ℝ}

section
variable {L a F₀ R D ε : ℝ}

/-- D is an upper bound on the number of connections.  Choosing the
tightest tolerances at D permits choosing M before the actual count. -/
theorem uniform_rewards_of_short (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B₀)
    (hL : 0 ≤ L) (ha : a ∈ Ioo (0:ℝ) (1/8))
    (hF₀ : 2 ≤ F₀) (hR : 2 ≤ R) (hD : 1 ≤ D)
    (he : 0 < ε) {S : ℝ} (hS : 1 ≤ S) {P : ℝ} (hP : 0 < P) :
    ∃ Q : ℝ, 0 < Q ∧ ∀ᶠ M : ℝ in atTop, 2 ≤ M ∧
      ∃ (m : ℝ) (T₀ : ℤ), 0 < m ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B₀ →
      ∀ {H : ℤ} (hH : 0 < H), Short μ p hT α P M hH →
      let t := RewardScale.τ F₀ (costScale μ p hT) (costScale μ p hH) H
      0 < t ∧ 4*S*(D+1)*t ≤ (T:ℝ) ∧
      ∃ β ∈ Ioc (0:ℝ) (a/4), ∀ N : ℝ, 1 ≤ N → N ≤ D →
        Tested μ t (Shape.slope μ p) (price μ p) (costScale μ p hT) (fraction (ρ μ p))
          (width μ p hT) a β (N^(-3:ℝ)) R F₀ (Q*(2+Real.log M)^2)
          (1/(N+1)) L (ε/(2*(D+1))) m := by
  have hd := zero_lt_one.trans_le hD
  have hS' := zero_lt_one.trans_le hS
  have hg : D^(-3:ℝ) ∈ Ioc (0:ℝ) 1 :=
    ⟨by positivity,Real.rpow_le_one_of_one_le_of_nonpos hD (by norm_num)⟩
  have hk : 1/(D+1) ∈ Ioc (0:ℝ) 1 :=
    ⟨by positivity,div_le_one_of_le₀ (by linarith only [hd]) (by positivity)⟩
  obtain ⟨_,η,U,Q,_,hη,_,hQ,h⟩ :=
    lemma_8_1_of_short hμ hp₀ hI hα hB hL ha hF₀ hR hk hg (by positivity : 0 < ε/(2*(D+1))) hP
  have hl : Tendsto (fun M : ℝ => 4*S*(D+1)*(U*F₀*M^(-η))) atTop (𝓝 0) := by
    simpa only [mul_zero] using ((tendsto_rpow_neg_atTop hη.1).const_mul
      (U*F₀)).const_mul (4*S*(D+1))
  refine ⟨Q,hQ,?_⟩
  filter_upwards [h,hl.eventually_lt_const zero_lt_one] with M hm hM
  obtain ⟨h₁,m,T₀,h₂,h₃,ht⟩ := hm
  refine ⟨h₁,m,T₀,h₂,h₃,?_⟩
  intro p hp T hT hlarge hr H hH hshort
  obtain ⟨_,ht₀,_,hτ,β,hβ,hgood⟩ := ht p hp hT hlarge hr hH hshort
  refine ⟨ht₀,?_,β,hβ,?_⟩
  · have h₄ := (mul_le_mul_of_nonneg_left hτ
      (by positivity : 0 ≤ 4*S*(D+1))).trans hM.le
    rw [← mul_div_assoc,div_le_one (Int.cast_pos.mpr hT)] at h₄
    exact h₄
  · intro N hN hle
    have hn := zero_lt_one.trans_le hN
    exact tested_mono hgood (Real.rpow_le_rpow_of_nonpos hn hle (by norm_num))
      (div_le_div_of_nonneg_left zero_le_one (by positivity) (add_le_add hle le_rfl))

end

/-- The ordered choices of connection count, tube radius, reward height
and common core radius. All tests are independent of endpoint prices and
the target set. Their union costs at most ε in exterior probability. -/
theorem route_scale_of_short (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB₀ : 1 ≤ B₀) (hS : 1 ≤ S) {P : ℝ} (hP : 0 < P) :
    ∃ C c b : ℝ, 0 < C ∧ 0 < c ∧ 0 < b ∧
      ∀ {zmin L g B ε : ℝ}, 0 < zmin → zmin ≤ L → 0 < g → g < min (zmin/8) (1/32) →
      2 ≤ B → 0 < ε →
      ∀ᶠ Q : ℝ in atTop, 2 ≤ Q ∧
      ∃ a₀ : ℝ, 0 < a₀ ∧ ∀ {a : ℝ}, 0 < a → a ≤ a₀ →
      ∀ {F₀ R : ℝ}, 2 ≤ F₀ → 2 ≤ R →
      ∃ D : ℝ, 0 < D ∧ ∀ᶠ M : ℝ in atTop, 2 ≤ M ∧
      ∃ (m : ℝ) (T₀ : ℤ), 0 < m ∧ 0 < T₀ ∧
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
        w.Timed ∧ w.Spatial zmin L ∧ 0 < A ∧
        ∃ F u : ℕ → ℝ,
          (∀ j < w.N, ∃ h : 0 < w.length j, F j = costScale μ p h ∧ u j = (width μ p h:ℝ)) ∧
          (∀ j < w.N, 0 < F j ∧ 10*B/w.N ≤ F j/A ∧ F j/A ≤ 1) ∧
          ∀ U : Set Site, Fresh w U → ∃ V : Set ArrayEnv,
            Reads (layers w.t₀ (w.t₀+w.total) \ U) V ∧ (iid μ).real Vᶜ ≤ ε ∧
            ∀ ω ∈ V, Passed μ w U (Shape.slope μ p) (price μ p) A B β R F₀ Y C c L m b F u ω := by
  obtain ⟨B',C,c,hB',hC,hc,hscale⟩ := connection_scale_of_short hμ hp₀ hI hα hB₀
    (show 1 ≤ 4*S by linarith only [hS]) P
  have hα' : α/2 ∈ Ioo (0:ℝ) 1 := ⟨half_pos hα.1,by linarith only [hα.2]⟩
  obtain ⟨b,r₀,hb,hr₀,hlinks⟩ := link_tests hμ hp₀ hI hα' hB'
  refine ⟨C,c,b,hC,hc,hb,?_⟩
  intro zmin L g B ε hmin hL hg hg' hB he
  have hL' := hmin.trans_le hL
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
  obtain ⟨D,hD,hr⟩ := uniform_rewards_of_short hμ hp₀ hI hα hB₀ hL'.le har hF₀ hR hY he hS hP
  refine ⟨D,hD,?_⟩
  filter_upwards [hr] with M hm
  obtain ⟨hM,m,T₂,hm₀,hT₂,hreward⟩ := hm
  refine ⟨hM,m,max T₂ (max T₁ ⌈4*S*Y₀⌉),hm₀,hT₂.trans_le (le_max_left ..),?_⟩
  intro p hp T hT hlarge hrec H H' hH hH' h₆ h₇
  let N := ⌊(T:ℝ)/H⌋₊
  let t := RewardScale.τ F₀ (costScale μ p hT) (costScale μ p hH') H'
  obtain ⟨h₂,h₃⟩ := max_le_iff.mp hlarge
  obtain ⟨h₄,h₅⟩ := max_le_iff.mp h₃
  obtain ⟨ht,htiny,β,hβ,htest⟩ := hreward p hp hT h₂ hrec hH' h₇
  obtain ⟨_,hlo,hhi,hN,haN,hround,hdrift,hdata⟩ := hheight p hp hT h₄ hrec hH h₆
  have hrow : Every μ p hT N a (α/2) B' ν H₀ S C c B L g := hdata
  have hn : 1 ≤ (N:ℝ) := by exact_mod_cast (show 1 ≤ N by omega)
  have htrial := htest N hn hhi
  have hbig : 4*S*Y₀ ≤ T := Int.ceil_le.mp h₅
  obtain ⟨_,hr₁,he₁,he₂⟩ := herr N hlo
  have hfail := (mul_le_mul_of_nonneg_left he₁ (Nat.cast_nonneg N)).trans he₂
  refine ⟨β,hlo,hhi,hN,haN,ht,hβ,?_⟩
  intro s total z z₁ z₂ hl hu hx hx' hx'' w
  have hw : 0 < (width μ p hT:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hs : w.Spatial zmin L :=
    ⟨hw,hround,hx,hx',hx'',hg,hg'.trans_le (min_le_left ..),hdrift⟩
  exact assemble hμ hp₀ hp he hS hlink hN hhi hr₁ hfail hs rfl rfl ht
    hl hu htiny hbig hrow htrial

end LPP.RouteScale
