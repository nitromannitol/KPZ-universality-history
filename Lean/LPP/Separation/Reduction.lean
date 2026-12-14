module

public import LPP.Separation.Single
public import LPP.ApproxScale.ShortEvents
public import LPP.ShortSegments.Many
public import LPP.ShortProduct.Union
public import LPP.Variation.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Reducing close paths of high score to short-interval tests, p. 101 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Separation
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation CloseLists ShortSegments
open scoped Classical


open ShortProduct Deficit Variation
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p D X c ε δ ζ e u F C L : ℝ}
    {T H : ℤ} {hT : 0 < T} {M : ℕ}

theorem pair_reduction (hD : 1 ≤ D) (hW : 0 < (width μ p hT:ℝ)) (hu : 0 < u)
    (hF : 0 < F) (hH : 0 < H) (hM : (M:ℤ)*H ≤ T) (hL : 0 < L)
    (hε : 0 < ε) (hδ : δ ≤ 1) (hz : ζ*width μ p hT ≤ δ*u)
    (hsmall : 2*(X+D)*costScale μ p hT/(ε*F) ≤ (M:ℝ)/8)
    (he : 0 < e) (he' : e ≤ 1) (hec : 2*e ≤ Real.exp (-C-1))
    {Z : Finset (Fin (M+1) → ℤ)} (hZ : (Z.card:ℝ) ≤ Real.exp (C*M))
    (hv : ∀ k ∈ Z, Record.variation k ≤ L*M)
    (hs : ∀ (s : ℤ) (y : ℝ), ((iid μ).prod (iid μ)).real
      (shortHit s H (Shape.slope μ p) (price μ p) F (fraction (ρ μ p)) y u (8*L+3) ε δ) ≤ e^2)
    (θ : ℝ) :
    let d := Shape.slope μ p
    let q := price μ p
    let A := costScale μ p hT
    let v := fraction (ρ μ p)
    let W := (width μ p hT:ℝ)
    let bad := {ω | ¬ UniformPairs μ p hT 0 c (D+1) θ X ω}
    ((iid μ).prod (iid μ)).real (pairHit T d q A v c W D ζ) ≤
      (iid μ).real bad + (iid μ).real bad +
        (iid μ).real (offList T H M d q A v c W u D Z) + Real.exp (-(M:ℝ)) := by
  intro d q A v W bad
  have hb : MeasurableSet bad := (measurableSet_uniformPairs ..).compl
  have hm : MeasurePreserving Prod.fst ((iid μ).prod (iid μ)) (iid μ) := measurePreserving_fst
  have hn : MeasurePreserving Prod.snd ((iid μ).prod (iid μ)) (iid μ) := measurePreserving_snd
  have hi := short_union μ (d:=d) (q:=q) (F:=F) (v:=v) (c:=c) (u:=u) (R:=8*L+3)
    (ε:=ε) (δ:=δ) hH he he' hec hZ (fun _ _ _ => hs _ _)
  have hl := hm.measureReal_preimage (measurableSet_offList T H M d q A v c W u D Z).nullMeasurableSet
  refine le_trans ?_ ((measureReal_union_le _ _).trans (add_le_add
    ((measureReal_union_le _ _).trans (add_le_add
      ((measureReal_union_le _ _).trans (add_le_add (hm.measureReal_preimage hb.nullMeasurableSet).le
        (hn.measureReal_preimage hb.nullMeasurableSet).le)) hl.le)) hi))
  refine measureReal_mono ?_
  rintro w ⟨i,j,k,l,π,τ,hi₀,hj,hk,hℓ,hπ,hτ,hclose⟩
  by_cases ha : UniformPairs μ p hT 0 c (D+1) θ X w.1
  swap
  · exact Or.inl (Or.inl (Or.inl ha))
  by_cases hb' : UniformPairs μ p hT 0 c (D+1) θ X w.2
  swap
  · exact Or.inl (Or.inl (Or.inr hb'))
  by_cases hmem : Variation.b M H v c W u π ∈ Z
  swap
  · exact Or.inl (Or.inr ⟨_,_,π,layer_site ..,layer_site ..,hi₀,hπ,hmem⟩)
  right
  refine mem_iUnion₂.mpr ⟨_,hmem,?_⟩
  exact many_short hH hM hW hu hL hε hF hδ hz hsmall
    (layer_site ..) (layer_site ..) (layer_site ..) (layer_site ..)
    (low_to_near hD ha hi₀ hj hπ) (low_to_near hD hb' hk hℓ hτ)
    hclose (hv _ hmem)

end LPP.Separation
