module

public import LPP.PlanChoice.Data
public import LPP.PlanChoice.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Choice of connection count, common radius, score and reward height -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical Topology

namespace LPP.PlanChoice
open Layer Priced BlockDensity Shape LowerTail Contact Directional RewardTubes Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ p α B γ z σ b₀ C B₀ Dmax L ε : ℝ} {T : ℤ} {hT : 0 < T}

open RouteScale ConnectionScale

variable {amax : ℝ}

set_option maxHeartbeats 1000000 in
theorem parameters (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hz : z ∈ Ioo (0:ℝ) (1/4)) (hσ : 0 < σ) (hb : 0 < b₀) (hγ : 0 < γ)
    {R : ℝ} (hR : 2 ≤ R) (hD : 0 ≤ Dmax) (hL : 1 ≤ L)
    (ha : 0 < amax) (he : 0 < ε) :
    ∃ (m δ : ℝ) (T₀ : ℤ), 0 < m ∧ 0 < δ ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∃ (τ : ℤ) (a β F₀ Y : ℝ), Parameters μ p hT γ b₀ R Dmax z L σ amax ε m δ τ a β F₀ Y := by
  obtain ⟨B',P,C,c,hB',hP,_,_,hscale⟩ := connection_scale hμ hp₀ hI hα hB
    (show (1:ℝ) ≤ 4*64 by norm_num)
  have hα' : α/2 ∈ Ioo (0:ℝ) 1 := ⟨half_pos hα.1,by linarith only [hα.2]⟩
  obtain ⟨b,r₀,hb',hr₀,hlinks⟩ := link_tests hμ hp₀ hI hα' hB'
  let g := z/32
  have hg : 0 < g := div_pos hz.1 (by norm_num)
  have hL' := zero_lt_one.trans_le hL
  have hR' : 2 ≤ 4*R := by linarith only [hR]
  obtain ⟨Q,⟨hQ,hchoose⟩,herr,hfee⟩ := ((hscale hL' hR' hg).and
    ((ConnectionScale.eventually_error hr₀ (half_pos he)).and (eventually_fee hb hD))).exists
  let D := 2*Q^P
  have hd : 1 ≤ D := one_le_mul_of_one_le_of_one_le one_le_two
    (Real.one_le_rpow (one_le_two.trans hQ) hP.le)
  obtain ⟨ν,H₀,hν,hH₀,hlink⟩ := hlinks D
  obtain ⟨a₀,ha₀,hstep⟩ := hchoose hν
  let a := min (min (min a₀ amax) (1/16)) (min σ (z/8)/4)
  have ha' : 0 < a := by have := hz.1; unfold a; positivity
  have hmin : a ≤ min (min a₀ amax) (1/16) := min_le_left ..
  obtain ⟨hs,hr⟩ := le_min_iff.mp hmin
  obtain ⟨hs₀,hs₁⟩ := le_min_iff.mp hs
  have har : a ∈ Ioo (0:ℝ) (1/8) := ⟨ha',by linarith only [hr]⟩
  have hsmall : 2*a < min σ (z/8) := by
    linarith only [ha',show a ≤ min σ (z/8)/4 from min_le_right ..]
  obtain ⟨T₁,hT₁,hheight⟩ := hstep ha' hs₀ H₀ hH₀
  let F₀ := 1000*(4*R+1)*(D+1)+1
  have hgain : 100*R < F₀ := by
    unfold F₀
    linarith only [hd,hR,mul_le_mul_of_nonneg_left hd (by linarith only [hR] : 0 ≤ R)]
  have hF₀ : 2 ≤ F₀ := by linarith only [hgain,hR]
  obtain ⟨Y,m,T₂,hm,hT₂,hreward⟩ := shared_rewards hμ hp₀ hI hα hB hL har hF₀ hd hγ he
  obtain ⟨δ,hδ,huni⟩ := uniform_constant hm hb' D
  refine ⟨m,δ,max T₂ (max T₁ ⌈4*64*D⌉),hm,hδ,hT₂.trans_le (le_max_left ..),?_⟩
  intro p hp T hT hlarge hrec
  obtain ⟨h₂,h₃⟩ := max_le_iff.mp hlarge
  obtain ⟨h₄,h₅⟩ := max_le_iff.mp h₃
  obtain ⟨t,ht,htiny,β,hβ,htest,htrial⟩ := hreward p hp hT h₂ hrec
  obtain ⟨_,_,N,_,_,hlo,hhi,hN,_,hround,hdrift,hdata⟩ := hheight p hp hT h₄ hrec
  have hrow : Every μ p hT N a (α/2) B' ν H₀ 64 C c (4*R) L g := hdata
  have hn : 1 ≤ (N:ℝ) := by exact_mod_cast (show 1 ≤ N by omega)
  have hbig : 4*64*D ≤ T := Int.ceil_le.mp h₅
  obtain ⟨_,hr₁,he₁,he₂⟩ := herr N hlo
  have hfail := (mul_le_mul_of_nonneg_left he₁ (Nat.cast_nonneg N)).trans he₂
  have htilt := hfee N hlo
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hT
  refine ⟨t,a,β,F₀,Y,hA,ht,short ht hd htiny,har,hsmall,hs₁,hround,hgain,hβ,htest,
    N,g,C,c,?_,htilt.1,htilt.2,?_,?_⟩
  · unfold g; linarith only [hz.2]
  · unfold F₀
    exact lt_of_le_of_lt (mul_le_mul_of_nonneg_left
      (add_le_add hhi le_rfl) (by linarith only [hR])) (lt_add_one _)
  intro s total x hl hu
  obtain ⟨hlo',hhi'⟩ := duration hT hl hu
  let w : Routes.Plan := ⟨s,total,t,N,Walk.velocity μ p,x,width μ p hT,a,g,z,L⟩
  have hw : 0 < (width μ p hT:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hsp : w.Spatial z L :=
    ⟨hw,hround,le_rfl,by change z ≤ L; linarith only [hL,hz.2],le_rfl,
      hg,show g < z/8 by unfold g; linarith only [hz.1],hdrift⟩
  obtain ⟨htime,hspace,_,F,u,_,hsc,hext⟩ := assemble hμ hp₀ hp he
    (by norm_num : (1:ℝ) ≤ 64) hlink hN hhi hr₁ hfail hsp rfl rfl ht
    hlo' hhi' htiny hbig hrow (htrial N hn hhi)
  refine ⟨F,u,?_⟩
  intro r
  have hv : r.Valid z := ⟨htime,hspace,hN,hA,hR',hF₀,hsc⟩
  refine ⟨hv,?_⟩
  intro U hu
  obtain ⟨V,hV,hfail',hpass⟩ := hext U hu
  refine ⟨V,hV,hfail',?_⟩
  intro ω hω P₁ Q₁ hPQ I hi hsub
  have hfinal := Targets.Frame.conditional hv hm hb' (hpass ω hω) hPQ hi hsub
  exact (mul_le_mul_of_nonneg_right (huni N hN hhi) measureReal_nonneg).trans hfinal

end LPP.PlanChoice
