module

public import LPP.Ancestors.Score
public import LPP.Directional.EntranceRay

/-! # Counting distinct ancestors and choosing disjoint representatives -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Ancestors
open Stationary Directional Layer LowerTail HighPaths

/-- Ancestors on layer r of the listed stations on layer r+T. -/
def count (I : Finset ℤ) (r T : ℤ) (s : State) : ℕ :=
  (I.image fun i => back s (site i (r+T)) r).card

theorem measurable_back (a : Site) (r : ℤ) : Measurable (fun s => back s a r) :=
  (measurable_ray (-a) _).neg

theorem measurable_count (I : Finset ℤ) (r T : ℤ) : Measurable (count I r T) := by
  have h : Measurable (fun s : State => fun i : I => back s (site i.val (r+T)) r) :=
    Measurable.of_eval fun _ => measurable_back ..
  have hc := (measurable_of_countable (fun f : I → Site => (Finset.univ.image f).card)).comp h
  convert hc using 1
  ext s
  simp only [count,Function.comp_apply]
  congr 1
  ext z
  simp

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p A X v c W R : ℝ}
  {s : State} {r T : ℤ} {k : ℕ} {I : Finset ℤ}

theorem count_le (I : Finset ℤ) (r T : ℤ) (s : State) : count I r T s ≤ I.card :=
  Finset.card_image_le

/-- Selecting one output for every distinct ancestor makes the resulting
backward paths disjoint by the deterministic tie rule. -/
theorem many_of_count (hs : ∀ x, Update x s) (hT : 0 < T) (hA : 0 < A) (hR : R ≤ X)
    (hw : ∀ i ∈ I, ∀ t : ℤ, r ≤ t → t ≤ r+T →
      |x v c W (back s (site i (r+T)) t)| ≤ R)
    (hz : ∀ a, inWindow v c W R r T a → ∀ b, inWindow v c W R r T b →
      |Z μ p A b s - Z μ p A a s| ≤ X)
    (h : k ≤ count I r T s) :
    halfTurn 0 (weights s) ∈ Many (Shape.slope μ p) (Shape.price μ p) v c W A X r T k := by
  unfold count at h
  rw [← Fintype.card_fin k] at h
  obtain ⟨f,hf⟩ := Function.Embedding.exists_of_card_le_finset h
  have ho (i : Fin k) : ∃ j ∈ I, back s (site j (r+T)) r = f i :=
    Finset.mem_image.mp (hf (mem_range_self i))
  choose j hj he using ho
  let b := fun i => site (j i) (r+T)
  have hb (i) : layer (b i) = r+T := layer_site ..
  have hr (i) : r ≤ layer (b i) := by rw [hb]; omega
  choose π hp hv using fun i => back_path hs (b i) r (hr i)
  refine ⟨fun i => back s (b i) r,b,π,?_,?_⟩
  · intro i
    have ha := layer_back s (hr i)
    have hew (z) (hvis : (π i).Visits z) : inWindow v c W R r T z := by
      have hex := hv i z hvis
      obtain ⟨l,u,_⟩ := hvis
      have hlow := ha.ge.trans (layer_mono l.le)
      have hup := (layer_mono u.le).trans (hb i).le
      refine ⟨hlow,hup,?_⟩
      exact (congrArg (fun y => |x v c W y|) hex).trans_le (hw _ (hj i) _ hlow hup)
    exact good_of_stationary hs hA (hp i) ha (hb i)
      (fun z h => (hew z h).2.2.trans hR)
      (fun z h => hz _ (hew z h) _ (hew _ (π i).visits_end))
  intro i l hil z hz
  refine back_disjoint (hv i) (hv l) (hr i) ?_ hz
  exact fun h' => hil (f.injective (((he i).symm.trans h').trans (he l)))

end LPP.Ancestors
