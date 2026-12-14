module

public import LPP.PrefixFrequency.Separated
public import LPP.BoxChecks.Laws

/-! # Reading the separated tests on the observed exterior -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.PrefixFrequency
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open RewardTrial PrefixTests TestLayers
open TerminalRoute (top fresh)
open LastRectangle (firstAdd last)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : Plan} {r : Targets.Frame}
    {ρ m L σ Δ a : ℝ} {U G₀ G₁ G₂ E : Set ArrayEnv}
    {i : ℕ} {s t t₀ : ℤ} {z : Site} {ω : ArrayEnv}

open ReportAges Reports ReportLaw LowerTail Stationary
open SeparationLaw (Source Sample point)

variable {S : Finset ℕ} {G : ℕ → Grid} {P : ℕ → Cell → Plan}
    {F : ℕ → Cell → Set ArrayEnv} {K D ξ u ℓ v : ℝ} {g : Grid}
    {n k : ℕ} {s' : State} {o : Source} {w : Raw}

def readout (F : ℕ → Cell → Set ArrayEnv) (i : ℕ) : Set Report :=
  {y | y.2.2 ∈ F i y.1.2.1}

theorem Family.measurableSet_readout (h : Family μ S G P L ρ m a Δ F)
    (hi : i ∈ S) : MeasurableSet (readout F i) := by
  rw [readout,measurableSet_setOfPred]
  apply measurable_from_prod_countable_right
  rintro ⟨_,c,_⟩
  apply measurableSet_setOfPred.mp
  exact (h.ok i hi c).reads.1.preimage measurable_snd

theorem measurableSet_adverse {V : ℕ → Set Report} (hv : ∀ i ∈ S, MeasurableSet (V i)) :
    MeasurableSet (BoxChecks.adverse G t₀ V S ξ) := by
  apply measurableSet_lt measurable_const
  have hh : (fun w => ((S.filter fun i => observe t₀ (G i) w ∉ V i).card:ℝ)) =
      fun w => ∑ i ∈ S, if observe t₀ (G i) w ∉ V i then (1:ℝ) else 0 := by
    ext w
    rw [← Finset.sum_filter]
    simp
  rw [hh]
  exact Finset.measurable_fun_sum _ fun i hi =>
    Measurable.ite ((hv i hi).preimage (measurable_observe ..)).compl measurable_const measurable_const

theorem Family.valid (h : Family μ S G P L ρ m a Δ F) (hi : i ∈ S) :
    (G i).Valid := by
  rw [← h.grid i hi 0]
  exact (h.ok i hi 0).size.good.grid

theorem strips_inside (hp : p.Sized) :
    strips p ⊆ layers (p.f.g.tc p.f.c-8*p.f.g.T) (p.f.g.tc p.f.c+8*p.f.g.T) \ box p := by
  obtain ⟨_,_,_,_,h₁,_,_,_⟩ := hp.times
  have h₂ : p.bottom < p.f.l := by have := hp.times; omega
  have h₃ : p.f.r < top p := by unfold top; have := hp.times; omega
  have := hp.good.grid.time
  intro x hx
  refine ⟨?_,hx.2⟩
  change p.f.g.tc p.f.c - 8*p.f.g.T < layer x ∧ layer x ≤ p.f.g.tc p.f.c + 8*p.f.g.T
  unfold Plan.bottom Grid.bottom at h₂
  unfold top Grid.top at h₃
  rcases hx.1 with ⟨ha,hb⟩|⟨ha,hb⟩
  · unfold Plan.bottom Grid.bottom at ha
    omega
  unfold top Grid.top at hb
  omega

theorem Family.report (h : Family μ S G P L ρ m a Δ F) (hi : i ∈ S)
    (hn : 2 ≤ n) (hK : 1 ≤ K) (hg : g.Valid) (ht : 16*g.T ≤ (n:ℤ))
    (ho : kept g n K o) (hs : 128*(G i).T ≤ (n:ℤ)) :
    let c := (G i).locate (point o)
    (ReportLaw.report (-startAge n K) (G i) c s').2 ∈ F i c ↔
      halfTurn 0 (weights s') ∈ F i c := by
  intro c
  have hh := h.ok i hi c
  have hr := hh.reads.mono (strips_inside hh.size)
  unfold box at hr
  rw [h.grid i hi c,h.cell i hi c] at hr
  apply hr.2
  intro x hx
  have he : x ∈ layers (-startAge n K) 0 \ (G i).box c :=
    ⟨BoxChecks.visible hn hK hg ht ho (h.valid hi) hs hx.1,hx.2⟩
  simp only [ReportLaw.report,expose,splice,he,ite_true,actual]

theorem Family.most (h : Family μ S G P L ρ m a Δ F)
    (hn : 2 ≤ n) (hK : 1 ≤ K) (hg : g.Valid) (ht : 16*g.T ≤ (n:ℤ))
    (ho : kept g n K o) (hs : ∀ i ∈ S, 128*(G i).T ≤ (n:ℤ))
    (he : ∀ i ∈ S, let c := (G i).locate (point o)
      (observe (-startAge n K) (G i) w).2 = ReportLaw.report (-startAge n K) (G i) c s' ∧
      (observe (-startAge n K) (G i) w).1.2.1 = c)
    (hf : halfTurn 0 (weights s') ∉ failures μ G F S ξ (point o)) :
    w ∉ BoxChecks.adverse G (-startAge n K) (readout F) S ξ := by
  let E := fun i => TestLayers.fail μ (boxAt G (point o) i) 1 (F i ((G i).locate (point o)))ᶜ
  let B := TestLayers.bad S E (halfTurn 0 (weights s'))
  let V := S.filter fun i => observe (-startAge n K) (G i) w ∉ readout F i
  have hv : V ⊆ B := by
    intro i hi
    obtain ⟨hi,hv⟩ := Finset.mem_filter.mp hi
    refine Finset.mem_filter.mpr ⟨hi,Or.inl ?_⟩
    obtain ⟨h₁,h₂⟩ := he i hi
    intro hx
    apply hv
    change (observe _ (G i) w).2.2 ∈ F i (observe _ (G i) w).1.2.1
    rw [h₁,h₂]
    exact (h.report hi hn hK hg ht ho (hs i hi)).mpr hx
  have hB : (B.card:ℝ) ≤ ξ*S.card := le_of_not_gt hf
  change ¬ξ*S.card < (V.card:ℝ)
  exact not_lt.mpr ((Nat.cast_le.mpr (Finset.card_le_card hv)).trans hB)

end LPP.PrefixFrequency
