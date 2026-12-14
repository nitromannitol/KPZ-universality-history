module

public import LPP.ReportMartingale.Select
public import LPP.Slab.RecordLarge
import Mathlib.Tactic.Linarith

/-! # Choosing the finer-strip tests on the actual hierarchy -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open ReportGrid Stationary ReportAges ReportRadius Frequency InnerBox
open Reports ReportLaw ReportMarks TestLayers BlockDensity Walk Profile

namespace Controls

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α K ξ a β : ℝ} {l : ℕ}

def Inside (n : ℕ) (K : ℝ) (G : ℕ → Grid) (i : ℕ) (c : Cell) :=
  -startAge n K ≤ (G i).bottom c ∧ (G i).top c ≤ 0

/-- The minimum principal radius and the strip error do not depend on
the cutoff. Only the density constant and the threshold height do. -/
theorem strips (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hK : 1 ≤ K) (hξ : 0 < ξ) (ha : 0 < a)
    (hβ : β ∈ Ico (0:ℝ) 1) (d : Controls) (hd : d.Ready l) (x : ℝ) :
    ∃ D₀ ε : ℝ, 1 ≤ D₀ ∧ 0 < ε ∧ ∀ D : ℝ, ∃ (U : ℝ) (I : ℕ), 0 < U ∧
    ∀ᶠ n : ℕ in atTop, ∀ {v : ℝ} (r : Realization μ v), r.p ∈ Icc p₀ p₁ →
    ∀ {P : Finset ℕ}, (∀ i ∈ P, I ≤ i ∧ i ≤ Nat.log 2 n ∧ i ∈ records μ r.p α) →
    a*Nat.log 2 n ≤ (P.card:ℝ) → ∀ (J : ℕ) (b : ℕ → ℝ),
    let G := BoundaryTest.grid μ r.p (fun _ => J) (fun _ => l) b
    (∀ i ∈ P, (G i).Valid ∧ (G i).D ∈ Icc D₀ D) →
    ∀ {g : Grid}, g.Valid → 16*g.T ≤ n → ∀ k : ℕ, ∃ H : ℕ → Cell → Set ArrayEnv,
      Rare μ r.ν g n k K 10 (levelFailure μ G P 1 (ξ/576) (Finer.missed H)) ∧
      (∀ i c, MeasurableSet (H i c)) ∧ ∀ i ∈ P, ∀ c, Inside n K G i c →
      let f := d.frame μ r.p G i c
      f.Good ∧ ∃ E, Finer.Output μ (-startAge n K) k f (x*(G i).D^β)
        ε (U/F μ r.p i) (H i c) E := by
  obtain ⟨B,hB,hrec⟩ := record_of_mem hμ hp₀ hI
  obtain ⟨N,hN,hf⟩ := Finer.finer_test hμ hp₀ hI hα hB hβ
    (zero_lt_one.trans_le (le_max_left (1:ℝ) (d.reach x)))
  obtain ⟨N',hN',hgf⟩ := d.large_frame hd
  obtain ⟨ε,hε,ho⟩ := Finer.output_rare hμ hK (by positivity : 0 < ξ/576) ha
    (by norm_num : 0 < (10:ℝ))
  refine ⟨max N N',ε,hN.trans (le_max_left ..),hε,?_⟩
  intro D
  obtain ⟨U,T,hU,_,h⟩ := hf D hε
  obtain ⟨T',_,hw⟩ := Slab.width_large hμ hp₀ hI 2
  obtain ⟨I,hth⟩ := pow_unbounded_of_one_lt (max T (max T' 2048)) (by norm_num : (1:ℤ)<2)
  refine ⟨U,I,hU,?_⟩
  filter_upwards [ho] with n hn v r hp P hP hcard J b G hg g hu ht k
  have hv := Directional.fraction_mem (Contact.ρ_pos hμ r.label_gt)
  have hv' := (abs_of_pos hv.1).trans_le hv.2.le
  have ht' (i : ℕ) (hi : i ∈ P) : T ≤ (G i).T ∧ T' ≤ (G i).T ∧ 2048 ≤ (G i).T := by
    have hle : max T (max T' 2048) ≤ (G i).T :=
      hth.le.trans (pow_le_pow_right₀ (by norm_num) (hP i hi).1)
    simpa only [max_le_iff] using hle
  let f := d.frame μ r.p G
  have hgood (i : ℕ) (hi : i ∈ P) (c : Cell) : (f i c).Good :=
    hgf (hg i hi).1 (hw r.p hp (hg i hi).1.time (ht' i hi).2.1).le hv'
      (ht' i hi).2.2 rfl rfl ((le_max_right ..).trans (hg i hi).2.1) c
  let A := fun i => x*(G i).D^β
  let C := fun i => U/F μ r.p i
  have houtput (i : ℕ) (hi : i ∈ P) (c : Cell) (hc : Inside n K G i c) :
      (f i c).g = G i ∧ (f i c).c = c ∧ ∃ H E, Finer.Output μ (-startAge n K) k
        (f i c) (A i) ε (C i) H E := by
    have hr := hrec r.p hp ⟨hα.1.le,hα.2.le⟩ (hP i hi).2.2
    exact ⟨rfl,rfl,h r.p hp (f i c) (hgood i hi c) (ht' i hi).1 hr rfl rfl rfl
      ⟨(le_max_left ..).trans (hg i hi).2.1,(hg i hi).2.2⟩ x (le_max_right ..) hc.1 hc.2 k⟩
  obtain ⟨H,h₀,h₁,h₂⟩ := hn (fun i hi => (hP i hi).2.1) hcard G
    (fun i hi => ⟨(hg i hi).1,rfl⟩) hu ht r k f A C (Inside n K G) houtput
  exact ⟨H,h₀,h₁,fun i hi c hc => ⟨hgood i hi c,h₂ i hi c hc⟩⟩

end Controls
end LPP.ReportMartingale
