# Paying for the number of possible centers by the weight tail

Use the assumptions and notation of [216](../216-side-comparisons/proof.md), including **(UM1)**. Take $\epsilon,\lambda$ there sufficiently small in that order. At a fixed reference $(t_0,y_0)$, with $y_0$ a transverse coordinate $i-vt$, fix an integer $m$ large. We allow any path origin $O$ in
$$
             |t_O-t_0|\le T_m,\qquad
                    |i_O-vt_O-y_0|\le W_m .                 \tag{VC1}
$$
For $e=\pm1$ take a reference vertex $O_e$ with time the nearest integer to $t_0-2e T_m$ and transverse coordinate nearest $y_0$ at this time. At each index $j\ge m$ require all comparisons (SX2) centered on $O_e$, both $e$ and both $\sigma$, for $l\ge L$. Call $j$ bad if any of these comparisons fails. All tests are in ordinary product weights, with the array continued independently on extra layers if needed.

**Theorem.** There are $c,c'>0$ such that for all sufficiently large fixed $L$, all large $m$ and $n>m$, with $H=n-m$,
$$
     \mathbb P\big\{\#\{j\in[m,n): j\ {\rm bad}\}
                         \ge(1-c)H\big\}
             \le C\,2^{-c'H} V_m/V_n .                       \tag{VC2}
$$
The constants in this assertion are uniform in the reference and may be chosen independently of $n,m$. Each test at $j$ depends only on sites satisfying
$$
       |i-vt-y_0|\ \ge\ (a/4)2^{(1-\lambda)L} W_j .          \tag{VC3}
$$
The probability in (VC2) includes no conditioning on the path origins or a realization of the comparisons.

A passing $j$ gives the following pathwise statement with $B$ fixed in terms of $L$. Any path from any $O$ in (VC1), leftmost maximizing between all its vertices in the ordinary graph on its own time interval, has
$$
       |i(t)-vt-y_0|\le B W_j,\qquad |t-t_O|\le 10 T_j        \tag{VC4}
$$
on its interval, provided it satisfies either of these conditions.
1. It is infinite in the direction of travel $e$ with limiting physical velocity $v$.
2. It extends in direction $e$ to an endpoint $(i',t')$ with $u'=|t'-t_O|\ge10T_j$ and $|i'-vt'-y_0|\le(c_1/2)R_j u'$.

Indeed the reference in this orientation starts at most $4T_m$ before the path in its travel coordinate. At the actual start the path is below every signed comparison by (SX2) for large $L$. Its displacement from the reference there is at most $W_m+1$. For each sign a strict excursion to the upper side of a comparison forces the path to remain above up to the earlier of the two endpoints, by §4 of 216. This argument needs only the portion of the comparison in the time range of the path. In passing from one comparison to the next the strict separation of the tubes at $4S$ persists. In case 2 the endpoint cannot be above any of the tubes covering it, by (SX1) and the positive intercept, allowing the unit error. In case 1 the same holds for sufficiently late endpoints on the infinite path since $R_j>0$. Thus the first tube at $l=L$ gives the bound on both sides, as $10T_j+4T_m\le4\cdot2^LT_j$. For (VC3) both the restricted path existence and all comparisons in verifying optimality are in $y\ge u/2$ in the notation of 216. This proof does not require the original path to extend back to the reference.

## 1. Deterministic accounting of large weights

Use $s_j=\log_2(V_{j+1}/V_j)$, so $1\le s_j\le2$ because $W_j$ is increasing and $R_j$ decreasing. Write
$$
        \mathcal H(j,b)=\sum_{p=j}^{b-1}s_p=\log_2(V_b/V_j)
                                          \quad(b>j).
$$
For a site $x=(i,t)$ let $r=|i-vt-y_0|$. If it supplies (SX3) at $j\in[m,n)$ for any $l,q,e,\sigma$, then
$$
 c D^{1-\lambda} W_j\le r\le C P W_j,\qquad
        |t-t_0|\le C D T_j,\qquad
                    \omega_x>P^{1-\epsilon}A_j .           \tag{VC5}
$$
Constants absorb the reference shifts. Let $b$ be the first index with $W_b\ge r$ among indices starting at $m$. Then $b>j$, $W_b\le2r$ and with $U=W_b/W_j$ we have
$$
 \begin{split}
   U\ge c 2^{(1-\lambda)L},\qquad
       |t-t_0|\le C T_j U^{1/(1-\lambda)},\qquad
             \omega_x>c U^{1-\epsilon}A_j.                 \tag{VC6}
 \end{split}
$$
In particular $b-j\ge L/2$ for large $L$. For each such $b$ and $j$ count all sites satisfying (VC6) with this $b$. We bound the **expected number** by
$$
                    C\,2^{-(1+2\gamma)\mathcal H(j,b)}
                                                               \tag{VC7}
$$
for some fixed $\gamma>0$.

Indeed the number of positions before the weight restriction is at most $C T_j W_j U^{1+1/(1-\lambda)}$. By [145 §1](../145-power-passage/proof.md), $\mathbb P(\omega>x)\le C x^{-4}m(d,1/x)$ at large $x$. Here and below $m(d,\cdot)$ denotes the velocity spread. Since $A_b=\sqrt U A_j$, (UM2) at this latter height bounds the expected count by
$$
          C\, U^{-2+\lambda/(1-\lambda)+4\epsilon
                                   -\alpha(1/2-\epsilon)}
                         \frac{m(d,1/A_b)}{m(d,1/A_j)} .
$$
Take $\epsilon$ and then $\lambda$ sufficiently small that the exponent is at most $-2-\alpha/4$. The expression with exponent $-2$ equals $C V_j/V_b$. Also $V_b/V_j\le C U^{2+\beta/2}$ by (UM2). This proves (VC7) for some $\gamma>0$.

For each site take $Z_x$ to be the maximum of $\mathcal H(j,b)$ over all $m\le j<n$ with $b-j\ge L/2$ for which (VC6) holds, zero for an empty list. We fix the constants of (VC6) as above. The index $b$ is determined only by the site and reference. All $j$ affected via (SX3) at this site lie between the smallest such $j$ and $b-1$. Thus their total $s_j$ is at most $Z_x$. These variables are independent over sites. By (VC7),
$$
 \begin{split}
   \log\mathbb E\,2^{(1+\gamma)\sum_x Z_x}
     &\le \sum_x \mathbb E(2^{(1+\gamma)Z_x}-1)\\
     &\le C\sum_{j=m}^{n-1}\sum_{b\ge j+L/2} 2^{-\gamma\mathcal H(j,b)}
                      \le C H 2^{-\gamma L/2}.             \tag{VC8}
 \end{split}
$$
The countable product is justified first on finite sets and then by monotone convergence. The argument charges for all effects of one site simultaneously, without treating repeated use of its weight as independent.

