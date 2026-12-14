module

public import LPP.HighPaths.Basic
public import LPP.Layer.SpatialTurn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Counting disjoint high paths and geodesics, pp. 95–96 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Rectangles
open Layer

/-- A single count dominates both parts (i) and (ii) of Lemma 7.4. -/
def Eligible (ω : Site → ℝ) (d q v c W A R : ℝ) (s T : ℤ) {a b : Site}
    (π : Path a b) : Prop :=
  layer a = s ∧ layer b = s+T ∧ |x v c W a| ≤ R ∧ |x v c W b| ≤ R ∧
    (π.IsGeodesic ω ∨ -R*A ≤ π.centeredArrival ω d q)

def Configurations (d q v c W A R : ℝ) (s T : ℤ) (k : ℕ) : Set (Site → ℝ) :=
  {ω | ∃ (a b : Fin k → Site) (π : ∀ i, Path (a i) (b i)),
    (∀ i, Eligible ω d q v c W A R s T (π i)) ∧
    ∀ i j, i ≠ j → ∀ z, (π i).Visits z → ¬ (π j).Visits z}

def count (d q v c W A R : ℝ) (s T : ℤ) (ω : Site → ℝ) : ℕ :=
  sSup {k : ℕ | ω ∈ Configurations d q v c W A R s T k}

variable {d q v c W A R : ℝ} {s T : ℤ} {k n : ℕ} {a b : Site} {ω : Site → ℝ}

theorem measurableSet_eligible (d q v c W A R : ℝ) (s T : ℤ) (π : Path a b) :
    MeasurableSet {ω | Eligible ω d q v c W A R s T π} := by
  have hm : Measurable fun ω => π.centeredArrival ω d q :=
    (π.measurable_arrival.sub measurable_const).sub measurable_const
  have hc (P : Prop) : MeasurableSet {_ω : Site → ℝ | P} :=
    measurableSet_setOfPred.mpr measurable_const
  simp only [Eligible,ofPred_and,ofPred_or]
  exact (hc _).inter ((hc _).inter ((hc _).inter ((hc _).inter
    ((measurableSet_isGeodesic π).union (measurableSet_le measurable_const hm)))))

theorem measurableSet_configurations (d q v c W A R : ℝ) (s T : ℤ) (k : ℕ) :
    MeasurableSet (Configurations d q v c W A R s T k) := by
  simp only [Configurations,ofPred_exists,ofPred_and]
  refine MeasurableSet.iUnion fun a => MeasurableSet.iUnion fun b => MeasurableSet.iUnion fun π =>
    MeasurableSet.inter ?_ (measurableSet_setOfPred.mpr measurable_const)
  simp only [ofPred_forall]
  exact MeasurableSet.iInter fun i => measurableSet_eligible _ _ _ _ _ _ _ _ _ (π i)

theorem configurations_mono (h : k ≤ n) :
    Configurations d q v c W A R s T n ⊆ Configurations d q v c W A R s T k := by
  rintro ω ⟨a,b,π,hπ,hdis⟩
  let f := Fin.castLEEmb h
  exact ⟨a ∘ f,b ∘ f,fun i => π (f i),fun i => hπ (f i),
    fun i j hij => hdis (f i) (f j) (f.injective.ne hij)⟩

/-- Disjoint paths require distinct output stations. -/
theorem configurations_card (hW : 0 < W) (hR : 0 ≤ R)
    (h : ω ∈ Configurations d q v c W A R s T k) : (k:ℝ) ≤ 2*R*W+1 := by
  obtain ⟨a,b,π,hπ,hd⟩ := h
  by_cases hk : k = 0
  · rw [hk,Nat.cast_zero]
    positivity
  let l := v*↑(s+T)+c-R*W
  let u := v*↑(s+T)+c+R*W
  have hh (i : Fin k) : (b i).1 ∈ Finset.Icc ⌈l⌉ ⌊u⌋ := by
    have hx := (hπ i).2.2.2.1
    rw [x,(hπ i).2.1,abs_div,abs_of_pos hW,div_le_iff₀ hW,abs_le] at hx
    rw [Finset.mem_Icc,Int.ceil_le,Int.le_floor]
    unfold l u
    constructor <;> linarith only [hx.1,hx.2]
  have hinj : Function.Injective fun i => (b i).1 := by
    intro i j hij
    by_contra hne
    have h' := same_layer_eq ((hπ i).2.1.trans (hπ j).2.1.symm) hij
    exact hd i j hne _ (π i).visits_end (by rw [h']; exact (π j).visits_end)
  have hcard := Finset.card_le_card_of_injOn (fun i => (b i).1) (s := Finset.univ)
    (fun i _ => hh i) hinj.injOn
  rw [Finset.card_univ,Fintype.card_fin] at hcard
  obtain ⟨hl,hu⟩ := Finset.mem_Icc.mp (hh ⟨0,Nat.pos_of_ne_zero hk⟩)
  refine (Nat.cast_le.mpr hcard).trans ?_
  rw [Int.card_Icc,← Int.cast_natCast,Int.toNat_of_nonneg (by omega),Int.cast_sub,
    Int.cast_add,Int.cast_one]
  have hh₁ := Int.floor_le u
  have hh₂ := Int.le_ceil l
  unfold u at hh₁ ⊢
  unfold l at hh₂ ⊢
  linarith only [hh₁,hh₂]

theorem le_count_iff (hW : 0 < W) (hR : 0 ≤ R) :
    k ≤ count d q v c W A R s T ω ↔ ω ∈ Configurations d q v c W A R s T k := by
  let S := {n : ℕ | ω ∈ Configurations d q v c W A R s T n}
  have hb : BddAbove S := ⟨⌈2*R*W+1⌉₊,fun n hn =>
    Nat.cast_le.mp ((configurations_card hW hR hn).trans (Nat.le_ceil _))⟩
  have hn : S.Nonempty :=
    ⟨0,Fin.elim0,Fin.elim0,fun i => Fin.elim0 i,fun i => Fin.elim0 i,fun i => Fin.elim0 i⟩
  exact ⟨fun hk => configurations_mono hk (Nat.sSup_mem hn hb),fun hk => le_csSup hb hk⟩

theorem measurable_count (hW : 0 < W) (hR : 0 ≤ R) (d q v c A : ℝ) (s T : ℤ) :
    Measurable (count d q v c W A R s T) := by
  apply measurable_of_Ici
  intro k
  have he : count d q v c W A R s T ⁻¹' Ici k = Configurations d q v c W A R s T k :=
    Set.ext fun _ => le_count_iff hW hR
  rw [he]
  exact measurableSet_configurations ..

end LPP.Rectangles
