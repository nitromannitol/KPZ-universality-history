# Entropy on the two sides of a typical first entrance

Take independent uniform weights, the direction $t$ of [01, Corollary 2](../../results/01-moments/proof.md), $\rho=t/(1-t)$ and $v(n)=\operatorname{Var} B(0,ne_1)$. For each positive integer $r$ let $K_r$ be the column of the first entrance to row $r$ along the recovering path from zero. Write $P$ for the product law on rows with indices $j\geq0$. Given an integer $T\geq1$, choose $r$ uniformly in $[T,4T)\cap\mathbb Z$ independently of the environment. Let $Q^+_T,Q^-_T$ be the laws on these rows of the fields
$$
 \omega^+_{i,j}=\omega_{K_r+i,r+j},\qquad
 \omega^-_{i,j}=\omega_{K_r-i,r-1-j}\qquad(i\in\mathbb Z,\ j\geq0)\,.
$$
For a probability law $Q$ with density $dQ/dP$, let $D(Q\|P)=\int \log(dQ/dP)\,dQ$ be the relative entropy. For an integer $m\geq1$ write $h_m^\pm$ for the relative entropy of $Q^\pm_T$ with respect to $P$ restricted to rows $[m,2m)$.

**Theorem 1.** Conditional on the variance bound
$$
 v(n)\leq C_0 n^{2/3+\epsilon}\qquad(n\geq1)
\tag{EB1}
$$
for some $C_0<\infty$, $0<\epsilon\leq1/100$. There are constants $C$ depending only on the law and direction and $C_1=C_1(C_0,\epsilon)$ depending also on the displayed parameters for which
$$
 \sum_{i\geq0}\big(h_{2^i}^++h_{2^i}^-\big)
 \leq D(Q^+_T\|P)+D(Q^-_T\|P)
 \leq C_1+C\epsilon\log(2T)\qquad(T\geq1)\,.
\tag{EB2}
$$
All bounds have author status pending check.

The argument uses [the finite comparison, Step 5](clipping.md), [the first-entrance test, Steps 1 and 2](entrances.md), and [the first-entrance argument of 10, (CR6) and (CR7)](../../results/10-endpoint/critical.md). The future and the reversed past are treated separately. For the past one can use a score on the row of the entrance, since the observable is measurable below that row. The power on the product probability can be small, since the logarithm of the density suffices for entropy.

## Proof

**Step 1. Displacement estimates, proved under (EB1).** For $\beta=2/3+\epsilon$ and $a=1/3+4\epsilon$ one has $a_\beta<a<1/2$ in [the finite comparison, Corollary 2](clipping.md). Indeed the second expression in $a_\beta$ equals $1/3$ at $2/3$ and has derivative less than four in this range. The exponent $1/(2-a)$ is at most $3/5+2\epsilon$. Hence (CL8) there gives
$$
 \max_{T\leq j\leq4T}\mathbb E|K_j-\rho j|\leq C_2 N,\qquad N=T^{3/5+2\epsilon}\,.
\tag{EB3}
$$
The constants $C_j$ in the proof may depend on $C_0,\epsilon$. We will show for either sign and every event $E$ of product probability $p$ that
$$
 Q_T^\pm(E)\leq C_3 T^{3\epsilon}p^{1/32}\,.
\tag{EB4}
$$
All translated events at a fixed entrance site have product probability $p$. For $0<p<T^{-2}$ the union over possible columns up to $\lceil T^{2/3}p^{-1/3}\rceil$ and the second moment of $K_r$ in [05, (B6)](../../results/05-slab/proof.md) give $Q_T^\pm(E)\leq C T^{2/3}p^{2/3}\leq C p^{1/3}$. Countable translates preserve null events, so it remains to consider $T^{-2}\leq p\leq1$ and large $T$.

**Step 2. The future, proved under (EB1).** Put $b=p^{-1/8}$ and $d=\lceil3bN\rceil$. The test in [the first-entrance comparison, (EQ3)–(EQ7)](entrances.md) uses the indicator of $E$ at future entrances in a window of width $2bN$ centered on $\rho r$. Use the same construction for all $T\leq r<4T$, replacing the displacement bound there by (EB3). The number of sites in the enlarged window is still at most $C T b N$, and the union bound for the product of weight factors is unchanged since $b\leq T^{1/4}$ and $N\leq T$. Each path misses its prescribed side of the window with probability at most $C_2/b$ for each row. Thus (EQ7) gives
$$
 Q_T^+(E)\leq C_4\left(T^{-4}+\frac1b+
                      \sqrt{b N v(d)/T}\ p^{99/200}\right).
\tag{EB5}
$$
By (EB1),
$$
 \sqrt{b N v(d)/T}\leq C_5\, b^{(1+\beta)/2} T^{3\epsilon}
\tag{EB6}
$$
because $((3/5+2\epsilon)(5/3+\epsilon)-1)/2\leq3\epsilon$. Since $(1+\beta)/2<1$, (EB5) implies (EB4) for the future.

**Step 3. The reversed past, proved under (EB1).** For every $(x,r)$ with $T\leq r<4T$ and $|x-\rho r|\leq bN$, let $J_{x,r}$ be the indicator of $E$ in the reversed rows below $(x,r)$. Write
$$
 Z=\sum_{x,r} J_{x,r}(2\omega_{(x,r)}-1)
$$
over these sites. The indicator uses rows strictly below $r$. Orthogonality therefore gives $\mathbb E Z^2\leq C T b N p$. As in [the finite comparison, (CL6)](clipping.md), integration by parts against the centered Busemann increment $S_d=B(0,de_1)-\mathbb E B(0,de_1)$ gives
$$
 \mathbb E[S_d Z]=\mathbb E \sum_{x,r} J_{x,r}\phi(\omega_{(x,r)})
 \left(\mathbf1_{\{(x,r)\in\Pi^0\}}-\mathbf1_{\{(x,r)\in\Pi^d\}}\right),
 \qquad \phi(u)=u(1-u),
$$
where $\Pi^x$ is the recovering path from $(x,0)$.

For the second path apply [the finite comparison, Step 3](clipping.md) at the upper boundary $\rho r+bN$ of the window with $d-bN\geq2bN$. The expected number of visits in the window is at most $C_6(N+T/b)$ by (EB3) and the telescoping count there. For the first path retain only first entrances. Their expected number outside the window is at most $C_6 T/b$. For $0<\eta<1/4$ the expected number of these entrances with $\phi<\eta$ is at most $C_7(N+T\sqrt\eta+1)$. Indeed by (EB3) the probability up to row $4T$ of leaving a box of side lengths $C T$ is at most $C_7 N/T$. Inside the box the ordered coordinate lists in [the finite comparison, Step 4](clipping.md) give probability at most $(C T\sqrt\eta/l)^{2l}$ for some path to visit $l$ such sites. Sum these bounds above $2C T\sqrt\eta$.

Using Cauchy–Schwarz on $\mathbb E[S_d Z]$ and dividing by the number $3T$ of rows gives
$$
 Q_T^-(E)\leq C_8\left(\sqrt\eta+
           \eta^{-1}\left(N/T+1/b+\sqrt{b N v(d)/T}\ p^{1/2}\right)\right).
$$
Here $N/T\leq T^{-1/4}\leq p^{1/8}$. Use $\eta=p^{1/16}/8$ and (EB6) to get (EB4).

**Step 4. Entropy, proved under (EB1).** Either law $Q=Q_T^\pm$ is absolutely continuous with respect to $P$. For $X=dQ/dP$ and $s\geq0$, Markov's inequality under $P$ gives $P(X>e^s)\leq e^{-s}$. Hence
$$
 D(Q\|P)\leq \mathbb E_Q(\log X)^+
 \leq \int_0^\infty \min(1,C_3 T^{3\epsilon} e^{-s/32})\,ds
 \leq C_9+96\epsilon\log(2T)\,.
$$
For a finite list of disjoint bands the sum of their entropies is at most the full entropy. In fact the product of the separate band densities has product expectation one, and Jensen's inequality under $Q$ bounds the expectation of its logarithm by $D(Q\|P)$. The expectation on the left is the sum of the separate entropies. Increase the finite list to all dyadic bands.
