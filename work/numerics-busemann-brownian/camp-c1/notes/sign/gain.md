# A logarithmic gain over the two-thirds variance exponent

Take independent uniform $[0,1]$ vertex weights on $\mathbb Z^2$. Let $L$ omit the last weight, let $g$ be the shape and let $t$ be the smallest maximizer of $g(t,1-t)+(t-1/2)^2$ on $[0,1]$. Let $B$ be the point-to-point Busemann limit in direction $(t,1-t)$ and set $v(n)=\operatorname{Var} B(0,ne_1)$.

**Theorem 1.** Proved at author level, pending check. For every $0<\epsilon<1/7$ one has
$$
 \limsup_{n\to\infty}\frac{v(n)}{n^{2/3}(\log(2+n))^\epsilon}=\infty\,.
\tag{LG1}
$$

**Corollary 2.** Conditional on the adjacent covariance bound below. Let $S_n=B(0,ne_1)-n\mathbb E B(0,e_1)$. If some $0<\epsilon<1/7$ and $A<\infty$ satisfy
$$
 \mathbb E[S_m(S_{m+n}-S_m)]\geq-A(m+n)^{2/3}(\log(2+m+n))^\epsilon
 \qquad(m,n\geq1)\,,
\tag{LG2}
$$
then $\inf_{n\geq1}v(n)/n>0$.

The direction, existence, moments and stationary path inputs are [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md), using differentiability from [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](../../sources/2611.33433v1.pdf). We use [the logarithmic slab estimates, (LS2)–(LS4)](logscale.md), including the dependence on the hypothetical variance bound (LS1), and [the first-entrance test, (EQ2)](entrances.md). Their proofs are part of the argument for Theorem 1. The iteration for Corollary 2 is the one in [04, the proof of Corollary 2](../../results/04-spread/proof.md).

The ordinary maximum over a slab, centered by the supporting plane, has negative mean. We compare it with the score of a stationary path seen from a first entrance high above its origin. Under that law a segment of the path has mean score near zero, by cancellation of an average over consecutive heights. A test maximizing over a short interval of starting columns after a short delay still has negative mean under the product law. The path reaches this interval with high probability under the entrance law. By using different delays the tests on many scales depend on disjoint slabs under the product law. The fourth norm of their centered average then contradicts the bound on the change of law to a first entrance.

## Proof of Theorem 1

**Step 1. The choice of slab sizes, proved under the contrary assumption.** Suppose $v(n)\leq C_0 n^{2/3}\ell_n$ for all $n\geq1$, where $\ell_n=(\log(2+n))^\epsilon$ and $0<\epsilon<1/7$. This is (LS1). Write $\mu=\nabla g(t,1-t)$ and $\rho=t/(1-t)$. Use $R_m(j),U_m,b_m,K_m$ as in [the logarithmic slab estimates](logscale.md). In particular $R_m(j)$ is the centered ordinary reward to first entrance in column $j$ on row $m$ and $K_m$ is the stationary first-entrance column from zero. Let
$$
 Q_T X=\frac1T\sum_{r=T}^{2T-1}\mathbb E[X(\theta_{(K_r,r)}\omega)]\,,
$$
where $\theta_z$ translates the origin to $z$. This is the law in [the first-entrance test](entrances.md), on the rows at heights at least zero. All constants may depend on the law, direction, $\epsilon$ and $C_0$.

Fix a large integer $T$. Take any integer $m\in[T^{1/4},T^{1/2}]$ satisfying (LS4), so that
$$
 b_m\geq c m^{1/5}\ell_m^{-37/35}\,.
\tag{LG3}
$$
In this range $\ell_m$ is comparable to $\ell_T$ with constants independent of $T$. Put
$$
 s=\lfloor m\ell_m^{-100}\rfloor,\qquad l=\lfloor m\ell_m^{-1000}\rfloor,\qquad h=m-s\,.
$$
All these lengths grow to infinity uniformly in the indicated range. Also $l<s$ and $h\geq m/2$ for large $T$. Choose a deterministic interval $I$ of consecutive integers centered to within one of $\rho l$, of length $\lfloor c_1 s^{3/5}\ell_s^{-3/5}\rfloor$ with fixed $c_1>0$ small enough that it is a translate $a+I'$ of a subinterval $I'\subseteq I_s$ from (LS3). Let $U_h(x,l)$ be the ordinary maximum translated to start at $(x,l)$. Our test is
$$
 X_m=\max_{x\in I} U_h(x,l)\,.
\tag{LG4}
$$
It uses only rows $l$ through $l+h-1$. The deterministic choice of $I$ may include negative columns.

![Two tests on disjoint slabs with a shorter slab preceding each](tests.svg)

Each shaded slab uses a maximum from a short interval on its bottom row. For the product-law comparison an additional slab leads from a fixed point to that interval. Only the shaded slabs enter the average of tests.

**Step 2. Mean and moments under the product law, proved under (LS1).** In the preceding rows $l-s,\ldots,l-1$ consider the ordinary problem from $(a,l-s)$. Choose $x$ to be the least maximizer in (LG4), and let $R$ be the optimal centered reward of the preceding slab to first entrance at $(x,l)$. Since $x$ is independent of the preceding slab and $x-a\in I_s$, (LS3) gives
$$
 \|R^-\|_4\leq C s^{1/5}\ell_s^{48/35}\,.
$$
Here we use the full product field, which includes the negative rows, for this estimate only. Concatenation gives $R+X_m\leq U_m(a,l-s)$. By (LG3) and the choice of $s$,
$$
 \mathbb E X_m\leq -b_m+C s^{1/5}\ell_s^{48/35}
                 \leq -c_2 m^{1/5}\ell_m^{-37/35}\,.
\tag{LG5}
$$
In fact $s^{1/5}\ell_s^{48/35}\leq m^{1/5}\ell_m^{-20+48/35}$. For the positive part of $X_m$ use the same inequality together with the fourth moment of $U_m$ from (LS2). For its negative part use any fixed start $x_0\in I$ and (LS2) for $U_h$. Hence
$$
 \|X_m\|_4\leq C m^{1/5}\ell_m^{48/35}\,.
\tag{LG6}
$$

**Step 3. Mean under the first-entrance law, proved under (LS1).** Let $E=\{K_l\notin I\}$. By the entrance bound in (LS2) and the choice of lengths,
$$
 P(E)\leq C\frac{l^{3/5}\ell_l^{24/35}}{s^{3/5}\ell_s^{-3/5}}
       \leq C\ell_m^{-500}\,.
\tag{LG7}
$$
Indeed the power from the ratio of the lengths is $-(1000-100)3/5=-540$. Here $P$ is the product law.

Define $\Theta^l\omega=\theta_{(K_l,l)}\omega$ and let $A_j=R_j(K_j)$ for $j\geq1$. For $Y=A_h\circ\Theta^l$ we have $Y\leq U_h\circ\Theta^l$ and $X_m\geq Y$ outside $E$. Moreover $X_m\geq U_h(x_0,l)$ for a fixed $x_0\in I$. Thus
$$
 Q_T X_m\geq Q_T Y-
 Q_T\left[\mathbf1_E\big((U_h\circ\Theta^l)^++U_h(x_0,l)^-\big)\right]\,.
\tag{LG8}
$$
The error is small. For each nonnegative measurable function $f$ of the future rows,
$$
 Q_T(f\circ\Theta^l)\leq Q_T f+2 Q_{2T} f
$$
since the shifted entrance times are $r+l$ with $T\leq r<2T$ and $l<T$. This uses that the continuation from a first entrance is the original path. By (EQ2) applied to $|U_h|^{9/8}$ and (LS2),
$$
 Q_T|U_h\circ\Theta^l|^{9/8}
 + Q_T|U_h(x_0,l)|^{9/8}
 \leq C\ell_T^{15/14}\left(m^{1/5}\ell_m^{48/35}\right)^{9/8}\,.
$$
Also $Q_T(E)\leq C\ell_T^{15/14}P(E)^{1/4}$ by (EQ2). Hölder's inequality and (LG7) therefore bound the error in (LG8) by
$$
 C m^{1/5}\ell_m^{48/35+15/14}P(E)^{1/36}
 =o(m^{1/5}\ell_m^{-37/35})\,.
$$

The remaining term can be averaged exactly. From the original start, the segment of the recovering path between first entrances on rows $r+l$ and $r+l+h$ has centered score $A_{r+l+h}-A_{r+l}$ by recovery and additivity. Both the omitted endpoint and the centering agree with that in $A_h$. Therefore
$$
 Q_T Y=\frac1T\sum_{r=T}^{2T-1}\mathbb E[A_{r+l+h}-A_{r+l}]\,.
$$
The two sums cancel except for $2h$ terms with indices in $[T,4T]$. By (LS2),
$$
 |Q_T Y|\leq C h T^{-4/5}\ell_T^{48/35}
           =o(m^{1/5}\ell_m^{-37/35})
$$
uniformly since $h\leq m\leq T^{1/2}$. Combining (LG5) and (LG8) proves
$$
 Q_T(X_m-\mathbb E X_m)\geq c_3 m^{1/5}\ell_m^{-37/35}\,.
\tag{LG9}
$$

**Step 4. Disjoint future slabs, proved under (LS1).** Put $A=\lceil 8\ell_T^{1000}\rceil$ for this step and choose integer bands $[D,2D)$ with $D=\lceil T^{1/4}\rceil A^j$, $j\geq0$, up to $2D\leq T^{1/2}$. There are $M\geq c\log T/\log\log T$ bands for large $T$. By (LS4) choose a deterministic $m$ satisfying (LG3) in each. The tests (LG4) are independent under $P$. Indeed the test at $m$ uses rows strictly below $m$. The delay for the next selected $m'$ is at least $AD\ell_T^{-1000}-1>2D$ for large $T$. The extra rows used in the comparison of Step 2 do not enter (LG4).

Set
$$
 Z=\frac1M\sum_m m^{-1/5}(X_m-\mathbb E X_m)
$$
over the chosen heights. Independence and (LG6) give $\|Z\|_4\leq C M^{-1/2}\ell_T^{48/35}$ by expanding the fourth moment, with only terms of four equal indices or two equal pairs. Now (LG9) and (EQ2) imply
$$
 c_4\ell_T^{-37/35}\leq Q_T Z
 \leq C M^{-1/2}\ell_T^{48/35+15/14}\,.
$$
In particular $M\leq C\ell_T^7$ since $37/35+48/35+15/14=7/2$. This contradicts the number of bands when $7\epsilon<1$. A finite upper limit in (LG1) would give (LS1) by increasing $C_0$ for finitely many lengths, proving Theorem 1.

## Proof of Corollary 2

**Step 5. Iterating the one-sided covariance estimate, proved under (LG2).** For a fixed integer block length $l$ combine $q$ blocks of that length in successive rounds, pairing adjacent groups and carrying any final unpaired group forward. At round $j\geq1$ every new group has length at most $2^j l$. There are at most $2q/2^j$ pairings at that round for $j\leq\lceil\log_2 q\rceil$, and none later. By the variance identity and (LG2),
$$
 v(ql)\geq q\left(v(l)-4A l^{2/3}
                  \sum_{j\geq1} 2^{-j/3}\ell_{2^j l}\right)\,.
$$
Here take $A\geq0$ by increasing it if necessary. The series is at most $C_\epsilon \ell_l$ since $\ell_{2^j l}/\ell_l\leq (1+j)^\epsilon$. By (LG1) fix $l$ making the parentheses positive. For $n=ql+r$ with $0<r<l$, use $v(n)\geq v(ql)-2A n^{2/3}\ell_n$, so $v(n)/n$ is bounded below by a positive constant for large $n$. The remaining lengths have $v(n)\geq1/12$ by the independent initial weight.

## What remains

Open. The one-sided estimate (LG2) is a hypothesis. The logarithmic gain does not establish that estimate, convergence of $v(n)/n$, or the Brownian functional limit.
