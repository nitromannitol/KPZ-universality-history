module

public import LPP.PrefixMove.Last
public import LPP.PrefixMove.Straight
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Transfer of the conditional probability tests -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.PrefixMove
open BlockDensity InnerBox BoundaryData ReportGrid CommonPrefix
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {p : Plan} {c : Cell} {o : Option Site} {ω η : ArrayEnv}
    {w a b : Site} {π : Trace} {s t u : ℤ}

open PrefixTests RewardTrial RewardTubes
variable {U U'  : Set Site} {G G' : Set ArrayEnv} {δ : ℝ}

theorem translated (he : ∀ ω, translate (-w) ω ∈ G' ↔ ω ∈ G) (η : ArrayEnv) :
    η ∈ G' ↔ translate w η ∈ G := by
  have h := he (translate w η)
  rwa [show translate (-w) (translate w η) = η by funext a; simp [translate]] at h

theorem splice_eq (hb : ∀ a, a+w ∈ U' ↔ a ∈ U) (ω η : ArrayEnv) :
    translate w (splice U' (ω,η)) = splice U (translate w ω,translate w η) := by
  funext x
  simp only [translate,splice,hb]

theorem test_eq (hb : ∀ a, a+w ∈ U' ↔ a ∈ U)
    (he : ∀ ω, translate (-w) ω ∈ G' ↔ ω ∈ G) (η : ArrayEnv) :
    test U' η G' = translate w ⁻¹' test U (translate w η) G := by
  ext ξ
  exact (translated he _).trans (by rw [splice_eq hb];rfl)

theorem tolerable [IsProbabilityMeasure μ] (hb : ∀ a, a+w ∈ U' ↔ a ∈ U)
    (he : ∀ ω, translate (-w) ω ∈ G' ↔ ω ∈ G) (hm : MeasurableSet G) :
    η ∈ RewardTrial.tolerable μ U' δ G' ↔
      translate w η ∈ RewardTrial.tolerable μ U δ G := by
  have ht : MeasurableSet (test U (translate w η) Gᶜ) :=
    hm.compl.preimage ((splice_preserving μ U).measurable.comp
      ((measurable_const (a:=translate w η)).prodMk measurable_id))
  simp only [RewardTrial.tolerable,mem_ofPred]
  rw [test_eq hb (G':=G'ᶜ) (G:=Gᶜ) (fun ω => not_congr (he ω)),
    (iid_translate μ w).measureReal_preimage
      ht.nullMeasurableSet]

theorem pass_iff [IsProbabilityMeasure μ] (hp : p.Sized) (hq : (p.move c).Sized)
    (hpr : p.f.g.Principal) (η : ArrayEnv) :
    η ∈ (checks μ hq).pass μ ↔ translate (p.offset c) η ∈ (checks μ hp).pass μ := by
  let E := checks μ hp
  let F := checks μ hq
  have hb : ∀ a, a+p.offset c ∈ PrefixTests.box (p.move c) ↔ a ∈ PrefixTests.box p :=
    box hp hpr c
  have h₁ (ω : ArrayEnv) : translate (-(p.offset c)) ω ∈ F.initial ↔ ω ∈ E.initial :=
    before_iff c
  have h₂ (ω : ArrayEnv) : translate (-(p.offset c)) ω ∈ F.first ↔ ω ∈ E.first :=
    and_congr (first_iff c) (first_add hp c)
  have h₃ (ω : ArrayEnv) : translate (-(p.offset c)) ω ∈ F.middle ↔ ω ∈ E.middle :=
    middle_iff c
  have h₄ (ω : ArrayEnv) : translate (-(p.offset c)) ω ∈ F.last ↔ ω ∈ E.last :=
    last_iff hp c
  exact and_congr (and_congr (and_congr (tolerable hb h₁ E.left.1)
    (tolerable hb h₂ E.rect.1)) (tolerable hb h₃ E.inner.1)) (tolerable hb h₄ E.right.1)

theorem pass [IsProbabilityMeasure μ] (hp : p.Sized) (hq : (p.move c).Sized)
    (hpr : p.f.g.Principal) :
    translate (-(p.offset c)) ω ∈ (checks μ hq).pass μ ↔ ω ∈ (checks μ hp).pass μ := by
  rw [pass_iff hp hq hpr,undo_translate]

end LPP.PrefixMove
