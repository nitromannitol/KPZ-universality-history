# Imported Lean proofs

**Numerical.** Eight source files are included at fixed revisions. Every file starts with its upstream URL. The three subdirectories contain the upstream Apache 2.0 licenses. Rhone also includes its upstream notice. Each module builds with the project's Lean and mathlib 4.36.0. The upstream theorem namespaces have been retained.

| Source and revision | Adaptation | Use in LPP |
|---|---|---|
| [FPP-Geodesics](https://github.com/nitromannitol/FPP-Geodesics/tree/796f93a52d38cbcef246be9a5d7f184f5e4290c2) • [license](FPP/LICENSE) | The Birkhoff import points to the local MaximalLemma. Updated norm names to `eNorm` and the sum bound to `tsum_le_tsum` for mathlib 4.36. The Harris file retains the attribution to [formal-math](https://github.com/anthropics/formal-math). | [WeakLimit](FPP/WeakLimit.lean) supplies sequential compactness and weak-limit lemmas for stationary laws and the final field. [Birkhoff](FPP/Birkhoff.lean) with [MaximalLemma](FPP/MaximalLemma.lean) supplies pointwise and L¹ convergence. [HarrisInequality](FPP/HarrisInequality.lean) gives positive association in Paths.Influence. |
| [kls-lean](https://github.com/human-ai-mathematics/kls-lean/tree/e60bc39b18ef691263c66e2dba8d64726f18060d) • [license](KLS/LICENSE) | Added the source and adaptation header. | [BrunnMinkowski](KLS/BrunnMinkowski.lean) supplies the one-dimensional Prékopa–Leindler inequality used in LowerTail.Prekopa. |
| [rhone-theory](https://github.com/cenozoic-works/rhone-theory/tree/b059873472abec1005974318e6ded1e480df9f8c) • [license](Rhone/LICENSE) • [notice](Rhone/NOTICE) | Narrowed the tactic import in WeakApproximationByCoupling to Linarith, Positivity and Ring. | [ExponentialMomentFromTail](Rhone/ExponentialMomentFromTail.lean) is used in Support.Energy. [ProbabilityTotalVariation](Rhone/ProbabilityTotalVariation.lean) and [WeakApproximationByCoupling](Rhone/WeakApproximationByCoupling.lean) are compiled and audited for later use. No manuscript lemma yet depends on the latter two. |

The three literature inputs DOV22, DV26 and DZ25 are separate from these sources. They are tracked in the [project plan](../../PLAN.md).
