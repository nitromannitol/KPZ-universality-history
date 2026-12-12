# Simultaneously sampling active sites

Use the stationary binary occupation law of [the uniform contour](contour.md) and the age generator in [(C22)](age.md). All claims have author status. Conditioned on the contour and its past at time zero, independently put a mark $A_i=1$ at each active bond $i$ with probability $a_i$, its age, and put $A_i=0$ otherwise. Apply all those disjoint swaps simultaneously and call the resulting occupation sequence $\zeta$. For a bounded cylinder function $f$ write
$$
 \nabla_i f(\xi)= f(\text{replace the pair at }i\text{ by }10)
                 -f(\text{replace the pair at }i\text{ by }01)
$$
with the rest of the sequence taken from $\xi$. The active indicator $c_i$ refers to the original sequence $\eta$ before the sampled swaps.

**Proposition 1.** One has the exact identity
$$
 \mathbb E\sum_i c_i\nabla_i f(\zeta)=0. \tag{Z1}
$$
At every site where $c_i=1$ there is an interface of $\zeta$. The sampled and original occupation sums on any one interval differ by at most one.

**Proof.** Apply (C22) to the conditional expectation $U f(\eta,a)=\mathbb E[f(\zeta)\mid\eta,a]$. It depends only on the finitely many bonds incident to the observed sites, and is multilinear in the active ages with bounded first derivatives. At an active bond $i$ its age derivative is the conditional expectation of $\nabla_i f(\zeta)$, since neither neighbor is marked and this function ignores the pair at $i$. The jump at $i$ increases the same conditional expectation $Uf$ by $(1-a_i)$ times the conditional expectation of $\nabla_i f(\zeta)$. Indeed it sets the pair to $10$ and no newly active neighbor can be marked at age zero, while other marks may stay the same. The intensity is $1/(1-a_i)$, so both terms in (C22) coincide. This proves (Z1). At an active bond the pair in $\zeta$ is $01$ or $10$ according to the mark. A marked swap crossing one end of an interval contributes one, and a marked swap crossing the other end contributes minus one. This proves the other assertions.

For a positive absolutely continuous service law of finite mean $m$ with density $p$, survival $\bar F$ and bounded hazard $h$, the same sampling works whenever the mean residual time
$$
 M(a)=\frac{\int_a^\infty \bar F(s)\,ds}{\bar F(a)}
$$
is at most $m$ for every age with positive survival. Use the mark probability $b(a)=1-M(a)/m$. Then $b(0)=0$ and $b'(a)+h(a)(1-b(a))=1/m$ at almost every age. The mark identity holds by the same generator proof with $1/m$ in place of two. To justify the drift for merely absolutely continuous $b$, use the fundamental theorem of calculus along the intervals between jumps of the finitely many observed bonds. Each active age has an absolutely continuous distribution on the active event by time averaging over service intervals. The derivative is essentially bounded by the formula and the assumed bounds on $M,h$.

**Corollary 2.** For every $n\ge1$ the conditional laws given $c_0=1$ of the two exterior counts
$$
 \sum_{i=1}^{n}\zeta_i,\qquad \sum_{i=-n-1}^{-2}\zeta_i
$$
are identical.

**Proof.** For any function $u$ on $\{0,\ldots,n\}$ take $f(\zeta)=G(\sum_{i=0}^n\zeta_i)$ with $G(k+1)-G(k)=u(k)$. In (Z1) the only terms are at bonds zero and $n+1$. The term at zero is $-c_0 u(\sum_{i=1}^n\zeta_i)$, the term at $n+1$ is $c_{n+1}u(\sum_{i=0}^{n-1}\zeta_i)$. Translation gives the assertion.

**Corollary 3.** For a sequence $u=(u_i)_{i\in\mathbb Z}$ of finite support, real or complex,
$$
 \sum_i (u_{i-1}-u_i)\,
 \mathbb E\bigg[c_i\prod_{j\ne i-1,i} (1+u_j\zeta_j)\bigg]=0. \tag{Z2}
$$
This follows by taking $f=\prod_j(1+u_j\zeta_j)$ in (Z1). It includes all polynomial occupation tests because the $u_j$ can vary independently.

**First gap.** The test includes the indicator $c_i$ for the original active pair. It does not replace $c_i$ by the activity of $\zeta$, and the law of $\zeta$ has not been identified from (Z1). In the uniform model $\mathbb E[A_i\mid c_i=1]=1/3$ by (C3), so the sampled interface on an active pair of $\eta$ can have either orientation with positive probability.
