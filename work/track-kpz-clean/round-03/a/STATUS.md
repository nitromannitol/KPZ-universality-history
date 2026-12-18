# Round 3 A

Start 2026-12-17 20:22:35 UTC

Earliest close 2026-12-17 20:33:20 UTC

Scope. Independent proposal for the two translation estimates. The proof of (LC2) uses bounded weights. The application to stationary layers remains conditional on §4 in proposal.md. No referee check is claimed.

Numerical check. For the last update, terminals 0,1 and test Q_0−Q_1, I evaluated the signed integrals with rational arithmetic at 1,024 combinations of four inputs in {−2,0,1/4,2} and shifts in {0,1/8,1,3}. Each average over the 27 equiprobable triples of weights in {0,1/3,1} agreed with the clipped triangle area minus the weight variance, including decreasing edges. The proof uses the signed area identity, independently of this check.

Validation. The local references resolve. Pandoc accepts the Markdown with MathJax, and the MathML parser accepts the formulas after omitting the equation tags unsupported by that parser.

Independent work closed 2026-12-17 20:33:22 UTC. Ready for comparison.

Comparison started 2026-12-17 20:33:34 UTC and closed 2026-12-17 20:37:00 UTC. See comparison.md for the fixed-block estimate, Poisson transfer and joint use of the three proposals.
