module

public import LPP.HighPaths.Basic
public import LPP.Layer.Station
public import LPP.Paths.Influence
public import LPP.Disjoint.PathsProduct

/-! # BK bound for multiple high paths ending in one interval -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.HighPaths
open Layer _root_.LPP.Disjoint

variable {a b : Site} {s T y : ℤ} {w n : ℕ} {d q A : ℝ} {ω : Site → ℝ}

/-- The non-strict test is itself measurable and increasing. It can be used
directly in the disjoint occurrence inequality, including at equality. -/
def test (d q A : ℝ) (π : Path a b) : PathTest where
  sites := insert b π.departureSites
  event := {ω | -A ≤ π.centeredArrival ω d q}
  upper := fun _ _ h he =>
    le_trans he (sub_le_sub (sub_le_sub (π.monotone_arrival h) le_rfl) le_rfl)
  measurable := measurableSet_le measurable_const
    ((π.measurable_arrival.sub measurable_const).sub measurable_const)
  certifies := by
    intro ω hω η he
    change -A ≤ π.centeredArrival η d q
    have h : π.arrival η = π.arrival ω := by
      rw [arrival_sum,arrival_sum]
      exact Finset.sum_congr rfl fun r hr =>
        he _ (π.visits_iff_mem_insert.mp (visits_station π
          (Finset.mem_Ioc.mp hr).1.le (Finset.mem_Ioc.mp hr).2))
    rw [Path.centeredArrival,h]
    exact hω

abbrev Candidates (s T y : ℤ) (w : ℕ) :=
  {z : Σ a b : Site, Path a b // layer z.1 = s ∧ layer z.2.1 = s+T ∧
    z.2.1.1 ∈ Icc y (y+w)}

def family (d q A : ℝ) (s T y : ℤ) (w : ℕ) :=
  PathFamily.ofIndexed fun z : Candidates s T y w => test d q A z.val.2.2

theorem mem_family :
    ω ∈ (family d q A s T y w).event ↔
      ∃ (a b : Site) (π : Path a b), layer a = s ∧ layer b = s+T ∧ b.1 ∈ Icc y (y+w) ∧
        -A ≤ π.centeredArrival ω d q := by
  rw [family,PathFamily.mem_event_ofIndexed]
  exact ⟨fun ⟨⟨⟨a,b,π⟩,ha,hb,hy⟩,h⟩ => ⟨a,b,π,ha,hb,hy,h⟩,
    fun ⟨a,b,π,ha,hb,hy,h⟩ => ⟨⟨⟨a,b,π⟩,ha,hb,hy⟩,h⟩⟩

def pack (d q A : ℝ) (s T y : ℤ) (w n : ℕ) : Set (Site → ℝ) :=
  PathFamily.listEvent (List.replicate n (family d q A s T y w))

private theorem ofFn_tests {F : PathFamily} (f : Fin n → PathTest)
    (hf : ∀ i, f i ∈ F.tests ∧ ω ∈ (f i).event)
    (hd : ∀ i j, i ≠ j → Disjoint (f i).sites (f j).sites) :
    List.Forall₂ (fun t A => t ∈ A.tests ∧ ω ∈ t.event) (List.ofFn f) (List.replicate n F) ∧
      (List.ofFn f).Pairwise (fun t u => Disjoint t.sites u.sites) := by
  induction n with
  | zero => simp
  | succ n ih =>
    obtain ⟨hl,hr⟩ := ih (fun i => f i.succ) (fun i => hf i.succ)
      (fun i j hij => hd i.succ j.succ (by simpa))
    rw [List.ofFn_succ,List.replicate_succ]
    refine ⟨.cons (hf 0) hl,List.pairwise_cons.mpr ⟨?_,hr⟩⟩
    intro t ht
    obtain ⟨i,rfl⟩ := List.mem_ofFn.mp ht
    exact hd _ _ (Fin.succ_ne_zero i).symm

theorem mem_pack {a b : Fin n → Site} (π : ∀ i, Path (a i) (b i))
    (ha : ∀ i, layer (a i) = s) (hb : ∀ i, layer (b i) = s+T)
    (hy : ∀ i, (b i).1 ∈ Icc y (y+w))
    (he : ∀ i, -A ≤ (π i).centeredArrival ω d q)
    (hd : ∀ i j, i ≠ j → ∀ z, (π i).Visits z → ¬ (π j).Visits z) :
    ω ∈ pack d q A s T y w n := by
  refine ⟨_,ofFn_tests (fun i => test d q A (π i)) ?_ ?_⟩
  · exact fun i => ⟨⟨⟨⟨a i,b i,π i⟩,ha i,hb i,hy i⟩,rfl⟩,he i⟩
  · exact fun i j hij => Finset.disjoint_left.mpr fun z hi hj =>
      hd i j hij z ((π i).visits_iff_mem_insert.mpr hi) ((π j).visits_iff_mem_insert.mpr hj)

theorem pack_le (μ : Measure ℝ) [IsProbabilityMeasure μ] (n : ℕ) :
    (iid μ).real (pack d q A s T y w n) ≤ (iid μ).real (family d q A s T y w).event ^ n := by
  simpa only [pack,List.map_replicate,List.prod_replicate] using
    PathFamily.list_le μ (List.replicate n (family d q A s T y w))

end LPP.HighPaths
