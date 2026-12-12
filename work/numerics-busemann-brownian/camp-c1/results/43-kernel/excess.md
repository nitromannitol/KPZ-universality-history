# Positive mean for a prescribed pair of sites

Use [the extended kernel](extended.md). We record a strict cost estimate for prescribed displacements.

**Lemma 5.** There are fixed $A<\infty$, $c>0$ such that uniformly in **all** prescribed sites $l,k$, for large $t$,
$$
 E\left[\min\left\{A,\frac{E_t(l,k)}{\sqrt w}\right\}\right]\ge c .
 \tag{KE9}
$$
The second moments of the clipped variables are uniformly bounded. Here $+\infty$ is clipped at $A$.

**Proof.** The negative parts have bounded moments of any order by (KE3). For a sufficiently large fixed $B$, if $|j(k)-j(l)-vt|\ge B w$, even clipping at one leaves expectation at least $1/2$ by (KE3) and the moment bound on $L_I$. In the remaining region it suffices to use departure endpoints, since the phase cost is at most two. Use an independent stationary input with the word, and write
$$
 U=\frac{H_k(t)-H_l(0)+\lambda(j(k)-j(l))-rt}{\sqrt w}.
$$
It has expectation zero by stationarity of spatial increments of mean $-\lambda$ and the mean departure rate $r$. For the spatial mean one can also use translation invariance and (ST1) on intervals of unbounded length. Its second norm is bounded in terms of $B$ by the estimates of Lemma 1. The nonnegative excess $E_t(l,k)/\sqrt w-U$ is the loss from insisting on this input site.

For some fixed $d_0>0$ that loss exceeds $d_0$ with probability at least $1/2$ for all large $t$, uniformly over the remaining region. To see it, let $X$ be the station of the actual sweep ancestor of $k$. On this probability space one can use the stationary order on the input as well. That ancestor realizes the minimum in the extended kernel by §1 of the kernel proof. By (OR5) we can first restrict $X$ to a fixed window of radius $B'w$ about $j(k)-vt$, at cost at most $1/8$. Next by [RA5](../40-rates/position.md) choose $\alpha>0$ small so $|X-j(l)|<\alpha w$ has probability at most $1/8$. For every remaining possibility, either the part of this window at least $\alpha w$ to the left of $j(l)$, or the one at least that far to the right, contains a minimizing site. Conditional on the word alone apply [SP2](../36-separation/ties.md) with offsets $C_t(\cdot,k)$ to that list, using both phases, and the singleton $l$. Use both deterministic window parts, discarding empty lists or infinite costs. The probability of a gap at most $d_0\sqrt w$ for one of these tests is at most $C_{B',B,\alpha}(d_0+w^{-\eta})^{1/4}$. Take $d_0$ small. This proves the loss claim without conditioning on the choice of $X$.

Consequently the clipped excess calculation gives a lower bound in (KE9) of
$$
 E U+d_0/2-E(U+d_0-A)^+ .
$$
The last expectation is uniformly small for large $A$ by the second norm bound. Allowing the phase error and increasing the minimum duration proves the result. $\square$
