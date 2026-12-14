module

public import LPP.BlockDensity.Path
public import LPP.Priced.Measurable
public import LPP.Priced.Shift
import Mathlib.Tactic.Linarith

/-! # Conditional coarse density for priced paths, pp. 92–93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.BlockDensity
open Layer Priced

/-- All columns reachable from the input list at the block's lower cut. -/
def starts (I : Finset ℤ) (s r : ℤ) : Finset ℤ :=
  (I ×ˢ Finset.range ((r-s).toNat + 1)).image fun z => z.1 + (z.2:ℤ)

theorem starts_card_le (I : Finset ℤ) (s r : ℤ) :
    (starts I s r).card ≤ I.card * ((r-s).toNat+1) :=
  Finset.card_image_le.trans (by rw [Finset.card_product,Finset.card_range])

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {k : ℕ} {s t r : ℤ}
  {A : ℝ} {E : Set ℝ} {G : Set ArrayEnv}

theorem station_mem_starts {i : ℤ} {b : Site} {I : Finset ℤ}
    (π : Path (site i s) b) (hi : i ∈ I) (hs : s ≤ r) (ht : r ≤ layer b) :
    station π r ∈ starts I s r := by
  obtain ⟨hl,hr⟩ := station_limits π (by simpa only [layer_site] using hs) ht
  rw [layer_site] at hr
  change i ≤ station π r at hl
  change station π r ≤ i + (r-s) at hr
  exact Finset.mem_image.mpr ⟨(i,(station π r-i).toNat),
    Finset.mem_product.mpr ⟨hi,Finset.mem_range.mpr (by dsimp; omega)⟩, by dsimp; omega⟩

/-- Both lists, their prices, and the centering may depend on the entire
exterior. The real event excludes infeasibility even when 0 belongs to E. -/
theorem priced_density (hμ : ConditionB μ) (hk : Regular μ k)
    {D : ArrayEnv → Prices} {m : ArrayEnv → ℝ} (hmD : Measurable D)
    (hmm : Measurable m)
    (hf : ∀ ω η, (∀ v, v ∉ block r k → ω v = η v) → D ω = D η ∧ m ω = m η)
    {I : Finset ℤ} (hI : ∀ ω, (D ω).input ⊆ I)
    (hs : s ≤ r) (ht : r+k ≤ t) (d q : ℝ) (hA : 0 < A)
    (hE : MeasurableSet E) (hG : Outside (block r k) G) :
    iid μ (G ∩ {ω | (D ω).Feasible s t ∧ ((D ω).Vreal s t d q ω - m ω)/A ∈ E}) ≤
      ENNReal.ofReal (bound μ k * 2^k * (I.card * ((r-s).toNat+1) : ℕ) * A) *
        volume E * iid μ G := by
  have hmV := Prices.measurable_Vreal_of_layers s t d q (W := id) hmD
    (fun a _ => measurable_pi_apply a)
  have hH := ((Prices.measurableSet_feasible s t).preimage hmD).inter
    (hE.preimage ((hmV.sub hmm).div_const A))
  refine (path_density hμ hk (show block r k ⊆ block r k from Subset.rfl) (starts I s r)
    d q hA hE hG hH (fun ω => ((D ω).Vreal s t d q ω - m ω)/A) ?_).trans ?_
  · intro ω hω
    obtain ⟨i,hi,j,hj,π,_,heq⟩ := Prices.path_attained d q ω
      (show (D ω).Feasible s t from hω.1)
    refine ⟨hω.2,_,_,π,by simpa only [layer_site] using hs,
      by simpa only [layer_site] using ht,
      station_mem_starts π (hI ω hi) hs (by rw [layer_site]; omega),?_,?_⟩
    · intro l hl hu
      change r < layer (site _ l) ∧ layer (site _ l) ≤ r+k
      simpa only [layer_site] using And.intro hl hu
    intro η _ hη
    obtain ⟨hd,hm⟩ := hf ω η hη
    rw [← hd,← hm,mul_div_cancel₀ _ hA.ne',mul_div_cancel₀ _ hA.ne']
    linarith only [heq,Prices.path_le_Vreal d q η hi hj π]
  · have hb := bound_pos hμ k
    have hc : ((starts I s r).card:ℝ) ≤ (↑(I.card * ((r-s).toNat+1) : ℕ) : ℝ) :=
      by exact_mod_cast starts_card_le I s r
    gcongr

/-- The coarse conditional density of the normalized maximum. -/
theorem hit_density (hμ : ConditionB μ) (hk : Regular μ k) (D : Prices)
    (hs : s ≤ r) (ht : r+k ≤ t) (d q : ℝ) (hA : 0 < A)
    (hE : MeasurableSet E) (hG : Outside (block r k) G) :
    iid μ (G ∩ D.hit s t d q A E) ≤
      ENNReal.ofReal (bound μ k * 2^k * (D.input.card * ((r-s).toNat+1) : ℕ) * A) *
        volume E * iid μ G :=
  priced_density hμ hk (D := fun _ => D) (m := fun _ => D.m)
    measurable_const measurable_const (fun _ _ _ => ⟨rfl,rfl⟩)
    (fun _ => Finset.Subset.refl _) hs ht d q hA hE hG

/-- The same density bound for the unnormalized finite value. -/
theorem V_density (hμ : ConditionB μ) (hk : Regular μ k) (D : Prices)
    (hs : s ≤ r) (ht : r+k ≤ t) (d q : ℝ)
    (hE : MeasurableSet E) (hG : Outside (block r k) G) :
    iid μ (G ∩ {ω | D.Feasible s t ∧ D.Vreal s t d q ω ∈ E}) ≤
      ENNReal.ofReal (bound μ k * 2^k * (D.input.card * ((r-s).toNat+1) : ℕ)) *
        volume E * iid μ G := by
  simpa only [sub_zero,div_one,mul_one] using
    priced_density hμ hk (D := fun _ => D) (m := fun _ => 0)
      measurable_const measurable_const (fun _ _ _ => ⟨rfl,rfl⟩)
      (fun _ => Finset.Subset.refl _) hs ht d q zero_lt_one hE hG

theorem hit_density_univ (hμ : ConditionB μ) (hk : Regular μ k) (D : Prices)
    (hs : s ≤ r) (ht : r+k ≤ t) (d q : ℝ) (hA : 0 < A) (hE : MeasurableSet E) :
    iid μ (D.hit s t d q A E) ≤
      ENNReal.ofReal (bound μ k * 2^k * (D.input.card * ((r-s).toNat+1) : ℕ) * A) *
        volume E := by
  have hG : Outside (block r k) Set.univ :=
    ⟨MeasurableSet.univ, fun _ _ _ => Iff.rfl⟩
  simpa only [Set.univ_inter,measure_univ,mul_one] using
    hit_density hμ hk D hs ht d q hA hE hG

end LPP.BlockDensity
