# Conservation of total-count projections and a cone of positive tests

Use the one-step transfer $g\mapsto d$ of [Theorem 12](gradient.md), with old variables $y=(x_1,\ldots,x_{N-1})$. Write $T=\sum_{i=1}^N x_i$.

**Proposition 14. Author proof.** The transfer has the exact projection identity
$$
\mathbb E_{\nu_N}[d\mid T]=\mathbb E_{\nu_N}[g(y)\mid T].
\tag{NH1}
$$
For arbitrary nonnegative integer thresholds $p_1,\ldots,p_N$, let
$$
F_p(x)=\prod_{i=1}^N\mathbf1_{\{\sum_{j=i}^N x_j\ge p_i\}} .
$$
If $g\ge0$, then
$$
\langle F_p,d\rangle_{\nu_N}\ge0.
\tag{NH2}
$$
Nevertheless the transfer itself is not positive even at $N=2$.

**Proof. Step 1. Total projection.** For $H$ a bounded function of $T$ write $\partial H(t)=H(t+1)-H(t)$. By (NG4) in Theorem 12, $-K_N^* H(T)=z\Delta_N^*(\partial H)(T)$, since all the coordinate differences agree on $H(T)$. Pair (NG1) with $H(T)$ to get
$$
z\,\mathbb E[(\partial H)(T)d]=
\mathbb E[H(T)(b_N-z)g(y)]
=z\,\mathbb E[(\partial H)(T)g(y)].
$$
Taking $H(t)=\mathbf1_{t>j}$ proves (NH1) for every count. Conditional on a total, the product geometric law is uniform on compositions, independently of $z$. Hence if $g$ is centered at every old total, so is $d$. Starting (NG6) with the antisymmetric source of Theorem 12 has this property already at two queues by pairing its equation directly with $H(T)$. For general $g$, the expectation identity therefore also holds after changing the geometric parameter in the inner product, whenever both functions remain integrable.

**Step 2. Positive tests.** It suffices to prove (NH2) for bounded $g\ge0$ by approximation. Use $d=\Delta_ND$ and integrate the open semigroup forward in (NG1), or equivalently backward on the test, to obtain
$$
\langle F_p,d\rangle=
\int_0^\infty\langle e^{tK_N^*}\Delta_N^* F_p,(b_N-z)g(y)\rangle\,dt.
\tag{NH3}
$$
The integral converges by the exponential rate for fixed $N$. The reversed generator $K_N^*$ is the ordinary open tandem with arrivals of rate $z$ to queue 1, transfers towards higher indices and exit at queue $N$. This follows from the geometric product and the balance of each forward transition with its reversed one.

Condition on the reversed evolution of the old queues up to time $t$, started at $y$. The old process, now denoted $Y$, runs independently of the initial $x_N=k$. Also condition on the independent service attempts at the last queue. Let $B$ be its total arrivals minus its total service attempts by $t$, and $m$ its length at $t$ when started empty. For each initial $k$ its value then is $\max(m,k+B)$ by the queue reflection formula. Put
$$
\gamma=\max_{1\le i\le N}\left(p_i-\sum_{j=i}^{N-1}Y_j(t)\right)\ge0 .
$$
On a vector with old coordinates $Y(t)$ and last coordinate $h$ we have
$$
\Delta_N^* F_p=z^{-1}\mathbf1_{\{h\ge\gamma+1\}}-\mathbf1_{\{h\ge\gamma\}}.
$$

In (NH3) multiply this last expression evaluated at $h=\max(m,k+B)$ by $b_N(k)-z$ and average over geometric $k$. This equals $z$ times the mean forward difference in $k$, namely
$$
\nu(\gamma-B)\mathbf1_{\{\gamma\ge m\}}
-z\,\nu(\gamma-1-B)\mathbf1_{\{\gamma>m\}}
=(1-z)z^{m-B}\mathbf1_{\{\gamma=m\}} ,
$$
where $\nu(j)=(1-z)z^j$ on the nonnegative integers and zero otherwise. Each term in the latter form is nonnegative. Multiplying by $g(y)\ge0$ proves (NH2). In particular the adjoint of the transfer applied to $F_p$ has the explicit representation
$$
(1-z)\mathbb E_y\int_0^\infty z^{L(t)}\mathbf1_{\{\gamma(t)=m(t)\}}\,dt ,
\tag{NH4}
$$
where $L=m-B$ is the number of unused service attempts of the last queue started empty. Finiteness at each $y$ follows by applying (NH3) to the indicator of that old state.

**Step 3. A negative output.** In the notation of [Theorem 13](cycles.md), let $K^0$ be the old generator with no input. Split the evolution before the first jump of $A$ or $S$ in that theorem. If $A$ jumps first, the cycle ends. If $S$ jumps first, two independent further record cycles are needed, with the first terminal state transferred by $P$. Thus for bounded $g$,
$$
Q g=\big((1+z)I-K^0\big)^{-1}
\left[(1-z)g+z Qg+z P Qg\right].
$$
The resolvent is the integral before the exponential first jump, and all rates of the old finite system are bounded. Rearrangement gives
$$
(I-zP)Q=(1-z)I+K^0 Q.
\tag{NH5}
$$
For one old queue take $g(y)=\mathbf1_{\{y\ge2\}}$. Then by (NC1),
$$
d(1,0)=\frac{Qg(0)-Qg(1)}{1-z}<0 .
$$
Indeed the two old systems can be coupled by shared arrivals and services, preserving their order. With positive probability the extra upstream queue receives one arrival and then serves one customer before any service attempt of the old queue. The cycle has not ended and the old lengths are one and two for a positive time. This gives strictness and proves the claim.

The projection identity rules out the conserved total mode for the selected source at every finite size. The cone in (NH2) concerns only one step. No preservation of this cone by the adjoint, or square-norm decay in (NG7), has been established.
