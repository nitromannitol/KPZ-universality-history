# Corrections to Section B of REPORT.md, 2026-12-05

These are the repairs asked for in the independent referee report [checks/2026-12-05-numerics-pc-construction-referee.md](../../../checks/2026-12-05-numerics-pc-construction-referee.md). Claude applied them to the agent's report. The text before the repairs is in commit `b12c677`, and `git diff b12c677 -- REPORT.md` shows every change. Issue numbers are the referee's. No statement changed.

| Issue | Where | Repair |
|---|---|---|
| 1 | Supercritical Busemann paragraph | The representation, not the variance bound, holds on one event of probability one; the variance bound follows from it. |
| 2 | Identification at the critical diagonal | Cites arXiv:1404.7786v4, Theorem 2.10(b), at the point of use, for differentiability and uniqueness of the maximum. Then (2.8) of arXiv:1510.00859v2 holds with $v=(1,1)$, so $(1/2,1/2)\in\mathcal E$ and Theorem 3.1(i) there applies. |
| 3 | New paragraph after the first Section B paragraph; opening verdict | Records that differentiability at the critical diagonal is new in v4 of 27 Nov 2026, quotes the substance of its AI use statement, and lists the statements that depend on it. |
| 4 | Positivity of the one-step variance | The locator "Theorem 5.2 and equation 5.1" is removed. Instead, the recursion $\psi_0=d(U_0)+\min(\psi_{e_1},\psi_{e_2})$, which follows from the definition of $\psi$, and the representation give $\min_iB(0,e_i)=w_0$. This is the shorter route the referee proposed. |
| 5 | Cancellation paragraph | The Baake and Ward citation is replaced. No textbook statement that Bernoulli shifts on a general state space are mixing could be opened from this machine, so the report gives the standard reason from Durrett, *Probability: Theory and Examples*, 5th edition, Theorems 4.1.11, 4.4.6 and 4.6.8, which were checked in the text. A checked textbook locator would let these four sentences become a citation. |
| 6 | Identification at the critical diagonal | Scope is now "every nonnegative critical law with $\psi<\infty$ almost surely". Square integrability is attached to the variance bound only. |
| 7 | Critical two-valued weights | Adds the primary attribution: Bezuidenhout and Grimmett, Ann. Probab. 18 (1990), as stated in arXiv:1404.7786v4, Section 2.10. Hartarsky and Szabó, Remark 4.6, is kept. |
| 8 | Boundary and critical transversal statement | "Uniform shape theorem 2.5" is now equation (2.5) of arXiv:1510.00859v2, Section 2.2, which quotes Martin's Theorem 5.1(i). Adds the sentence that handles legs with $\lvert x\rvert_1\leq\delta N$. |
| 9 | Interior transversal statement | "Conditional independence given the middle site" is replaced by independence of three events on disjoint sets of sites, with the computation $p(\theta/p)^2=\theta^2/p$. |
| 10 | Interior transversal statements | States the consequence of Hartarsky and Szabó used: Theorem 1, equation (5), and Theorem 4.9, after the shear $(x_1,x_2)\mapsto(x_1,x_1+x_2)$. The derivation from the edge speeds is kept, since it does not need their limit shape $U$ to be identified. The use of Theorem 4.3 is replaced by continuity of measure. |
| 11 | Interior transversal statement | Says that the Birkner, Černý, Depperschmidt and Gantert walk uses randomness independent of the environment, and that their central limit theorem is conditional on the origin lying in the backbone. |
| 12 | Terminology and labels | The following terms are replaced: "isolated direction of contact" (heading now "the critical diagonal"), "escape cost" and "cost to infinity" ("minimum total deficit $\psi$"), "top sites" and "all-top path" ("sites of weight one"), "ceiling" ("level $N$"). The outline is labeled as an outline of the six paragraphs that prove it. "Proved, schematic" is now "Heuristic". |
| 13 | Opening verdict | Says which supercritical statements follow directly from cited theorems and that the critical construction is the new part. |
| 14 | Positivity paragraph | "Every positive cost is one" now applies to values in $\{0,1\}$; for values in $\{a,1\}$ the positive deficit is $1-a$. |
| 15 | Uniform convergence to zero | The centered process is $\psi_{ke_1}-\psi_0$, so the bound is now $(1+\lfloor nT\rfloor)\mathbb P(\lvert\psi\rvert>\epsilon\sqrt n/2)$, with the Chebyshev step written out. |

Also fixed: the page anchor of the Hartarsky and Szabó Remark 4.6 links, which is PDF page 13, not 12.
