# General vertex weights in planar last passage

[58-page paper](../manuscript/general/lpp.pdf) · [Standalone LaTeX](../manuscript/general/lpp.tex) · [Checks and provenance](../STATUS.md) · [Shorter proof under stronger hypotheses](../manuscript/round-06/lpp.pdf)

## The statement

**Proved in the draft under the hypotheses of Theorem 1.1, unrefereed.** For planar up-right last passage with independent, identically distributed real vertex weights $Y$, write $f(v)$ for the shape per step at speed $v$ and $b_*=\operatorname{ess\,sup}Y$. At each fixed $0<v<1$ with $f(v)<b_*$, the proposed result gives convergence of the full field to the directed landscape, locally uniformly for positive elapsed time. In particular the centered point-to-point variable tends to GUE Tracy–Widom in the stated normalization. The spatial and height scales use $-f''(v)$ and the spatial variance rate $D$.

The draft gives local $C^{2,\delta}$ regularity and strict negative curvature on this open set, the Busemann limits almost surely for all starting pairs and sequences approaching the fixed direction, and $f'(v)^2<D<\infty$. The probability-one event may depend on the direction. The characteristic variance is asymptotic to a strictly positive multiple of $N^{2/3}$. The maximum deviation of a geodesic is tight on scale $N^{2/3}$ and with probability bounded away from zero every geodesic deviates at least $c N^{2/3}$ at the middle cut.

## Which weights and directions?

Every nonconstant bounded law is included. For a Bernoulli law the condition on directions is $f(v)<1$. There is no need to locate the oriented percolation threshold to state the result. For a law with no atom at the upper endpoint the condition is automatic. The argument also gives the Gaussian and perturbed exponential examples of the earlier paper.

Precisely, the law must be nonconstant and admit a translation with positive mean and $0<F(0)<1$ such that, writing $S=1-F$ for the survival function, there exist $a\geq0$ and $C,c>0$ with
$$
 S(u+v+a)\leq C S(u)S(v),\qquad F(-u-v)\leq C e^{-cv}F(-u)\qquad (u,v\geq0).
$$
The inequalities are used for moment estimates. They are sufficient hypotheses in this draft. Their necessity is unknown.

**Sharpness proved in the draft.** At $f(v)=b_*<\infty$ the deterministic upper bound on every score precludes the claimed limit with shape centering. For convergence in the local uniform topology of continuous fields, the exact one-site recursion and independence imply the necessary tail condition $u^5\mathbb P(|Y|>u)\to0$. This condition permits an infinite fifth moment. Its sufficiency away from saturation is open in this argument. The obstruction uses the whole field of endpoints and does not supply a necessary tail condition for convergence at a single pair.

## How to read the proof

| Pages | Argument |
| --- | --- |
| 1–4 | The statement, examples, normalization and the supporting lines at saturation |
| 4–14 | Translation of a profile, stationary increments, two scales and insertion of a vertex |
| 14–20 | Uniform estimates, the integration formula and disjoint geodesics |
| 20–25 | The strip estimate, counting nearly optimal paths and probabilities of score intervals |
| 25–41 | Comparing the ordinary and marked laws at a meeting and proving the strict variance inequality |
| 41–45 | A Brownian approximation, variation of the slope and convergence along subsequences |
| 46–55 | Identification from one stationary profile and one pair of profiles, including the Brownian reference law and GUE normalization |
| 55–58 | Sharp scales, necessary assumptions and the proof for negative weights with no finite lower endpoint |

A reader interested in bounded weights can omit Appendix A. The proof uses ordinary background in analysis and probability, including weak convergence, Brownian motion and Itô calculus. The specialized arguments for identifying the limit are included. DOV, DV and DZ are not assumed as theorems. The [source and citation notes for the identification](06-assembly.md) also apply here.

## What changed after round six?

1. An ordered maximizing path can be selected even when there are ties. The two marked children use the same list of parents. The rightmost choice gives one open and one closed endpoint for the interval on which the routes differ.
2. For general weights a finite maximum can be discrete. Section 7 proves probability estimates for intervals of a fixed length in the original units. In Section 11 a single restriction of the scalar law works for every hidden filling. Only the two boundary intervals can contribute to the error.
3. Near-optimal paths control the number of possible meeting boxes. Before examining a later tube we can list the candidate sources using only earlier layers. Together these bounds show that narrow intervals contribute little under both laws. They also control the shifted experiment used to prove the strict variance inequality.
4. The last half of one range of levels supplies the probability estimate at the final observation used by the martingale argument. No second range of scales is needed.

The paper is an AI-generated proposed proof. The mathematical checks that would be most useful are Lemma 7.2 on counting, Lemma 7.3 on the characteristic function, the conditioning in Sections 10.3–10.4, and the common restriction in Section 11.1. The proof of the limiting identification in Sections 15–18 is shared with the shorter draft and warrants separate review.
