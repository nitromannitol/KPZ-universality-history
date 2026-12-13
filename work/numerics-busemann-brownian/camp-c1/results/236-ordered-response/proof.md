# The spatial variation of the response to one weight

Assume the general law and **(UM1)** as in [231](../231-one-layer-tilt/proof.md). For all finite integer intervals $I$, Borel $E$, $s\ge0$ and $k\ge1$, with $4<p<r-1$,
$$
 \sum_{i\in I}\nu_k\{W_i(-s)\in E\}
        \le C\mathbb E\left[
          \big(|I|+k+(s+1)^{2/p}+|\omega|^2\big)
                         \mathbf1_{\{\omega\in E\}}\right].       \tag{WR1}
$$
The improvement over (LT1) applies to arbitrarily wide intervals. In particular, for $T$ large and $W=W_T$, $A=\sqrt W$, $L\ge1$, $k\le C_0 L W$, $z\ge1$, on a slab of $T$ layers with ages between zero and $C_0 T$, and with **any prescribed interval** of at most $C_0 L W$ stations at each of these ages, the mass of a background weight above $z A$ somewhere in those intervals is at most
$$
                  C\big(L z^{-4-\alpha}+z^{-2-\alpha}\big)
                                                                  \tag{WR2}
$$
for the exponent in [145, (PP1)](../145-power-passage/proof.md).

## 1. One changed coordinate

Start with an arbitrary profile on the cut at age $s$ and evolve through $s$ ordinary layers with arbitrary finite weights. Change a single initial height at station zero by $\Delta$. For each terminal station $j\in\mathbb Z$ denote the signed response by $R_j$, the new maximum minus the old one. We have
$$
   \sum_j |R_{j+1}-R_j|\le 2|\Delta|,\qquad
   \sum_j (R_{j+k}-R_j)^2\le 2 k \Delta^2 .                  \tag{WR3}
$$
By interchanging the two profiles assume $\Delta\ge0$. Then $0\le R_j\le\Delta$ and the response vanishes off $[0,s]$. For $0<t<\Delta$, the inequality $R_j>t$ means that the candidate from zero with extra height $\Delta-t$ beats every other start strictly. If it holds at $i<l$ then it holds at every $j$ between them. In fact zero can reach every such $j$. A maximizing start there to the left of zero would contradict the strict preference at $i$ by crossing and exchanging paths from the two starts. A start to the right would contradict that at $l$. This uses the same initial profile including the extra height for all the stations. Thus each superlevel set is an interval. Integrating the variation of its indicator gives the first bound. Use $|R_{j+k}-R_j|\le\Delta$ and sum the first bound over the $k$ steps for the second.

## 2. Derivative of the sum over endpoints

Use the entire argument of 231 through (LT3), including the boundary derivative bound $C D$ with
$$
         D=k+(s+1)^{2/p}+\mathbb E_\rho U^2,\qquad
                          \rho=\operatorname{law}(\omega\mid E).
$$
The certain and impossible cases are immediate by (U2) of 117 and absolute continuity at every source. In the remaining case reconsider the two sums of output motions in 231 §3. With the original pin put $P_j=Q_j-dj$. The only quadratic terms in the two averages are
$$
              (P_{k+1}-P_1)^2/(2k),\qquad
                             (P_k-P_0)^2/(2k).
$$
The derivative of the expectation at zero of either term is a sum over $i\in I$ of changes on replacing just $W_i(-s)$ by $U$ of law $\rho$. For that change write $R^{(i)}$ for the responses. By spatial stationarity of the ordinary differences we have for $b=0,1$,
$$
     \sum_{i\in I}\mathbb E(R^{(i)}_{b+k}-R^{(i)}_b)^2
       \le \mathbb E\sum_j(R^{(0)}_{j+k}-R^{(0)}_j)^2
       \le C k(1+\mathbb E_\rho U^2).
$$
Indeed the replacement changes exactly one height at age $s$ by $U-W_i(-s)$, and (WR3) applies with the same later arrays in each individual comparison. The original differences satisfy $\mathbb E(P_{b+k}-P_b)^2\le C k$. Bound the absolute change of a square by twice the original square plus twice the square of the change. After division by $2k$ the derivative is at most $C(|I|+D)$ in absolute value.

For the linear term $-d(P_1-P_0)$ in the first average the derivative costs $C\sqrt D$ by the interval endpoint cancellation in 231. For the remaining linear term $-d(P_k-P_0)/k$ in the second average use Cauchy–Schwarz and the response bound, at cost $C\sqrt{|I|D/k}\le C(|I|+D)$. Thus (LT3) and the terminal pair count of 231 §3 give (WR1). Since $T\le C A^4$, the power $(s+1)^{2/p}$ is at most $C W$ on the specified slab. Sum (WR1), then use (PP1) for the probability term and its dyadic sum for the second moment to get (WR2). $\square$
