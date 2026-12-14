module

public import LPP.Profile.Weights

/-!
# Relabeling a product row at one or two sites, pp. 54–55

During the direct motion at r the sites to its left have already acquired
the next noise. Inserting an independent noise at r gives an ordinary
product row. The same product argument resamples two adjacent coordinates.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile

/-- The direct translation uses this row away from the moving coordinate. -/
def relabel (r : ℤ) (w : Row) : Row := fun k => if k < r then w (k+1) else w k

def insertNoise (r : ℤ) (z : Row × ℝ) : Row :=
  fun k => if k = r then z.2 else relabel r z.1 k

def resamplePair (x : ℤ) (z : Row × ℝ × ℝ) : Row :=
  fun k => if k = x then z.2.1 else if k = x+1 then z.2.2 else z.1 k

@[fun_prop] theorem measurable_relabel (r : ℤ) : Measurable (relabel r) := by
  refine Measurable.of_eval fun k => ?_
  simp only [relabel]
  split <;> fun_prop

@[fun_prop] theorem measurable_insertNoise (r : ℤ) : Measurable (insertNoise r) := by
  refine Measurable.of_eval fun k => ?_
  simp only [insertNoise]
  split <;> fun_prop

@[fun_prop] theorem measurable_resamplePair (x : ℤ) : Measurable (resamplePair x) := by
  refine Measurable.of_eval fun k => ?_
  simp only [resamplePair]
  split_ifs <;> fun_prop

@[simp] theorem relabel_left (x : ℤ) (w : Row) : relabel (x+1) w x = w (x+1) := by
  simp [relabel]

@[simp] theorem relabel_right (x : ℤ) (w : Row) : relabel x w (x+1) = w (x+1) := by
  simp [relabel]

theorem relabel_adjacent (x : ℤ) (w : Row) {k : ℤ} (hk : k ≠ x) :
    relabel x w k = relabel (x+1) w k := by
  unfold relabel
  split_ifs <;> first | rfl | omega

@[simp] theorem resamplePair_left (x : ℤ) (z : Row × ℝ × ℝ) :
    resamplePair x z x = z.2.1 := by simp [resamplePair]

@[simp] theorem resamplePair_right (x : ℤ) (z : Row × ℝ × ℝ) :
    resamplePair x z (x+1) = z.2.2 := by simp [resamplePair]

theorem resamplePair_other (x : ℤ) (z : Row × ℝ × ℝ) {k : ℤ} (hk : k ≠ x) (hk' : k ≠ x+1) :
    resamplePair x z k = z.1 k := by simp [resamplePair,hk,hk']

variable (μ : Measure ℝ) [IsProbabilityMeasure μ]

private def rowSamples (a : Bool × ℤ → ℝ) : Row × Row :=
  (fun k => a (false,k),fun k => a (true,k))

private theorem samples_preserving :
    MeasurePreserving rowSamples (Measure.infinitePi fun _ : Bool × ℤ => μ)
      ((rowLaw μ).prod (rowLaw μ)) := by
  have he := Measure.infinitePi_map_eval_prod (P := fun _ : Bool => rowLaw μ)
    (show false ≠ true by decide)
  unfold rowLaw at he
  rw [← Measure.infinitePi_map_curry (fun _ : Bool => fun _ : ℤ => μ),
    Measure.map_map (by fun_prop) (by fun_prop)] at he
  exact ⟨by unfold rowSamples; fun_prop,he⟩

/-- Every injection into two independent rows gives a product row. -/
private theorem preserve_of_samples {E : Type*} [MeasurableSpace E] {ρ : Measure E}
    {f : Row × Row → E} (hf : MeasurePreserving f ((rowLaw μ).prod (rowLaw μ)) ρ)
    {g : E → Row} (hg : Measurable g) {e : ℤ → Bool × ℤ} (he : Function.Injective e)
    (h : ∀ a k, g (f (rowSamples a)) k = a (e k)) :
    MeasurePreserving g ρ (rowLaw μ) := by
  have hm := hf.comp (samples_preserving μ)
  have heq : g ∘ (f ∘ rowSamples) = fun a k => a (e k) := funext fun a => funext (h a)
  refine ⟨hg,?_⟩
  rw [← hm.map_eq, Measure.map_map hg hm.measurable,heq]
  exact Measure.map_infinitePi_infinitePi_of_inj (P := fun _ : Bool × ℤ => μ) he

theorem insertNoise_preserving (r : ℤ) :
    MeasurePreserving (insertNoise r) ((rowLaw μ).prod μ) (rowLaw μ) := by
  let e (k : ℤ) : Bool × ℤ :=
    if k = r then (true,r) else if k < r then (false,k+1) else (false,k)
  have he : Function.Injective e := by
    intro k l h
    unfold e at h
    split_ifs at h <;> simp at h <;> omega
  have hid : MeasurePreserving id (rowLaw μ) (rowLaw μ) := ⟨measurable_id,Measure.map_id⟩
  have hp : MeasurePreserving (fun w : Row => w r) (rowLaw μ) μ :=
    measurePreserving_eval_infinitePi (fun _ : ℤ => μ) r
  refine preserve_of_samples μ (hid.prod hp) (measurable_insertNoise r) he ?_
  intro a k
  unfold e insertNoise relabel
  split_ifs <;> rfl

theorem resamplePair_preserving (x : ℤ) :
    MeasurePreserving (resamplePair x) ((rowLaw μ).prod (μ.prod μ)) (rowLaw μ) := by
  let e (k : ℤ) : Bool × ℤ :=
    if k = x then (true,x) else if k = x+1 then (true,x+1) else (false,k)
  have he : Function.Injective e := by
    intro k l h
    unfold e at h
    split_ifs at h <;> simp at h <;> omega
  have hid : MeasurePreserving id (rowLaw μ) (rowLaw μ) := ⟨measurable_id,Measure.map_id⟩
  have hp : MeasurePreserving (fun w : Row => (w x,w (x+1))) (rowLaw μ) (μ.prod μ) :=
    ⟨by fun_prop,Measure.infinitePi_map_eval_prod (P := fun _ : ℤ => μ) (by omega)⟩
  refine preserve_of_samples μ (hid.prod hp) (measurable_resamplePair x) he ?_
  intro a k
  unfold e resamplePair
  split_ifs <;> rfl

end LPP.Profile
