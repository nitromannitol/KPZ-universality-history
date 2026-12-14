module

public import LPP.OverlapLemma.Scales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Lemma 10.1 on the actual reporting grids, pp. 115–131 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.OverlapLemma
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

open Frequency ReportGrid ReportRadius PlanChoice
open ReportAges Reports ReportLaw
open ReportRatio (Model)
open Passing (Applies Available Uniform Scales)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p V α B γ ε ζ η d e K b ξ : ℝ}
    {P Q : Finset ℕ} {m l j J i n I : ℕ} {N : ℤ} {D R : ℝ}

/-- The same grids and tests work for all terminal separations in
[n,n²]. Only the fine constants and the lower cutoff for n follow ζ. -/
theorem lemma10_1 (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hV : 0 < V) (he : 0 < ε) :
    ∃ s : Principal, ∀ ζ ∈ Ioo (0:ℝ) (s.γ/16), ∃ f : Fine,
      ∀ᶠ n : ℕ in atTop, ∀ p ∈ Icc p₀ p₁, ∃ w : Design, Selected μ p V n ε ζ s f w := by
  obtain ⟨K₀,A,hK₀,hA,hage⟩ := retained_estimate hμ hp₀ hI hV
  obtain ⟨K₁,_,hupper⟩ := ReportMartingale.ordinary_upper_above hμ hp₀ hI hV
  let K := max K₀ K₁
  have hK : 4 < K := hK₀.trans_le (le_max_left ..)
  obtain ⟨θ,ξ,M,hθ,hξ,hM,hpass⟩ := Passing.choose hμ hp₀ hI hV hK
  obtain ⟨θ',ξ',hθ',hξ',hu⟩ := hupper K (le_max_right ..)
  obtain ⟨b,hb,hb₁,hb₂⟩ := power hξ hξ' K
  obtain ⟨B,hB,hrec⟩ := record_of_mem hμ hp₀ hI
  let α := (1:ℝ)/4
  have hα : α ∈ Ioo (0:ℝ) 1 := by norm_num [α]
  have hα' : α ∈ Ioo (0:ℝ) (1/3) := by norm_num [α]
  obtain ⟨γ,hγ,hshort⟩ := exists_between
    (lt_min (lt_min hθ.1 hθ'.1) (by norm_num : (0:ℝ) < 1/8))
  obtain ⟨hsmall,hshort⟩ := lt_min_iff.mp hshort
  have hγ₁ := (lt_min_iff.mp hsmall).1
  have hγ₂ := (lt_min_iff.mp hsmall).2
  have hγ₃ := hγ₁.trans hθ.2
  have he' : 0 < ε/48 := by positivity
  obtain ⟨m,a,_,ha,hlevels⟩ := levels_choice hμ hp₀ hI hα'
    (show γ ∈ Ioc (0:ℝ) 1 from ⟨hγ,by linarith only [hγ₃]⟩) he'
    (fun p hp => hrec p hp ⟨hα.1.le,hα.2.le⟩)
  obtain ⟨η,l,hη,hl,hfamily⟩ := hpass hα hB
  obtain ⟨d₀,_,hprincipal⟩ := hfamily ⟨hγ,hγ₁⟩ he ha
  obtain ⟨j,hj,hd₀,hmain⟩ := hu hα ⟨hγ,hγ₂⟩ he ha l d₀
  obtain ⟨D,hD,hlevels'⟩ := hlevels hl hj
  obtain ⟨d,I,N,hd,_,hfirst⟩ := hprincipal D (hd₀.trans hD)
  obtain ⟨U,H,τ,hU,hH,hτ,hsecond⟩ := hmain D hD
  obtain ⟨lag,hlag,hskip⟩ := descendant_lag D (half_pos hη)
  let s : Principal := ⟨K,b,α,B,γ,η,a,d,D,M,U,H,A,τ,m,l,j,lag,hK,hb,hα',hB,
    ⟨hγ,hγ₃⟩,by linarith only [hshort],hη,ha,hd,hM,hU,hH,hA,hτ,hlag,hl⟩
  refine ⟨s,?_⟩
  intro ζ hζ
  obtain ⟨a',ha',hlevels''⟩ := hlevels' ζ hζ
  obtain ⟨d₁,_,hfine⟩ := hfamily ⟨hγ,hγ₁⟩ he ha'
  let R := max d₁ (4*(2:ℝ)^l+10)
  obtain ⟨d',I',N',hd',_,hthird⟩ := hfine R (le_max_left ..)
  refine ⟨⟨R,a',d',ha',hd'⟩,?_⟩
  filter_upwards [hlevels'' (R:=R) (le_max_right ..) hb.le (max I I') (max N N'),
    hfirst b hb₁ hζ,hsecond b hb₂ hζ,hthird b hb₁ hζ] with n h₀ h₁ h₂ h₃
  intro p hp
  obtain ⟨P,Q,J,hP,hQ,hh⟩ := h₀ p hp
  have hsub : P ⊆ P ∪ Q := Finset.subset_union_left
  have hsub' : Q ⊆ P ∪ Q := Finset.subset_union_right
  have hprim := h₁ p hp hh.bands P hsub hP _ _ _
    (scales hh hsub (le_max_left ..) (le_max_left ..) (hh.ranges hd₀))
  have hfine' := h₃ p hp hh.bands Q hsub' hQ _ _ _
    (scales hh hsub' (le_max_right ..) (le_max_right ..) (hh.fine_ranges (le_max_left ..)))
  refine ⟨⟨P,Q,J,max I I',max N N'⟩,hh,hP,hQ,hprim,hfine',?_,?_,?_⟩
  · intro x hx
    obtain ⟨rfl,hC,_,_,_,hl',hr'⟩ := hx
    exact h₂ x.r hp hC hh.bands hP hh.hierarchy le_rfl x.k hl' hr'
  · intro x hx
    obtain ⟨rfl,hC,rfl,_,_,hl',hr'⟩ := hx
    exact hage K (le_max_left ..) x.r hp hC x.n x.k x.hn hl' hr' x.root
  exact hskip hh.hierarchy (velocity μ p)

end LPP.OverlapLemma
