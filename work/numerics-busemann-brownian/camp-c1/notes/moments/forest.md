# Visits to a family of paths with a different direction

In the uniform model fix two distinct strict supporting labels $s,t$ in the interior. As before all assertions use [01](../../results/01-moments/proof.md) and [09](../../results/09-labels/proof.md) at the labels under consideration. For $a\in\{s,t\}$ let $\pi_a(i)$ be the path at $a$ from $i e_1$. The fields for the two labels may be coupled arbitrarily, each consisting of independent uniform weights. Define
$$
 C_N=\max_{|i|,|j|\leq N}\#(\pi_t(i)\cap\pi_s(j)),\qquad
 L_N=\max_{|i|\leq N}\#\left(\pi_t(i)\cap\bigcup_{|j|\leq N}\pi_s(j)\right).
$$
The second quantity counts each site only once even if many paths at $s$ visit it.

**Lemma 20.** Author proof pending the lead's check. For $1\leq p<\infty$ and $\epsilon>0$,
$$
 \|C_N\|_p\leq C_{p,\epsilon} N^\epsilon,\qquad
 \mathbb E[C_N L_N]\leq C_\epsilon N^{\gamma+\epsilon}
 \quad(N\geq2),
 \tag{MP32}
$$
where $\gamma=2/3$. If the horizontal variances at label $s$ are bounded by $Cl$ at every length $l\geq1$, one can use $\gamma=4/7$. Both constants may depend on the fixed labels and the latter also on the variance bound when imposed. These estimates are uniform in the coupling. A consequence is the [coupling of two entire horizontal profiles](profiles.md).

## Proof

**Step 1. Three paths at spacings one and $k$, author proof.** Use the label $s$. For $h\geq1$ let $p_h$ be the probability of distinct positions after $h$ steps from adjacent starts on an antidiagonal. Let $r_h(k)$ be the probability of three distinct positions after $h$ steps on starting at $(-1,1),(0,0),(k,-k)$. Write $\alpha=1/3$ unconditionally and $\alpha=1/2$ under the additional variance assumption. Then
$$
 p_h\leq C h^{-\alpha},\qquad
 r_h(k)\leq C k^3\log^{13}(2h)h^{-1-\alpha}.
 \tag{MP33}
$$
The first assertion is [11, (BA13) and (BA14)](../../results/11-basins/occupancy.md). The same proof applies at $s$. It uses the axis estimate (L1), strict support for the path bound in that estimate, the stationary moment and recovery properties, and the variance bound with exponent one only for the conditional assertion.

For the second assertion we detail the modification of [the growing-spacing proof, (G1)](../diffusivity/growing.md). In the notation of [11, (BA3)](../../results/11-basins/proof.md) let $N_u$ be the number of sites on level $-u$ with path reaching zero on level zero. The preimage is an interval. The distinguished middle start for the triple must be its first element, and the preimage has size at most $k$. Conversely every nonempty preimage of size at most $k$ contributes exactly its first element. Translation along the antidiagonal, as in (BA3), gives
$$
 r_u(k)=\mathbb P(1\leq N_u\leq k).
$$
Here $r_u(k)$ is nonincreasing in $u$ by its triple definition. Consequently, for dyadic $h=2b$, $k\leq h$,
$$
 b r_{2b}(k)\leq\mathbb E\sum_{b<u\leq2b}\mathbf1_{\{1\leq N_u\leq 2k-1\}}
 \leq C k^2(k+\log(2h))\log^{12}(2h)\,p_b .
$$
For the last inequality use the bound on $\mathbb E M$ immediately before the last counting step in (G1), with $K=2k-1$, $R=C K\log^4(2h)$ and window length of order $\log(2h)$. In particular the final multiplier $k$ in that proof for the symmetric triple is absent here. Its earlier steps only need the same recovery, moment and stationarity properties at label $s$. Round a general $h$ down to a power of two, using the bound one when $k$ exceeds that power. This proves (MP33).

**Step 2. Horizontal starts, author proof.** Write $K_T(j)$ for the first entrance column on row $T$ of $\pi_s(j)$. The map $j\mapsto K_T(j)$ is nondecreasing. For $T\geq2$ and $1\leq k<T$,
$$
 \begin{aligned}
 \mathbb P(K_T(j)<K_T(j+1))&\leq p_{T-1},\\
 \mathbb P(K_T(j)<K_T(j+1)<K_T(j+k+1))&\leq r_{T-1}(k).
 \end{aligned}\tag{MP34}
$$
Translate $j$ to zero. When the first two entrances differ, the path from zero begins at $e_2$ after one step. The paths from $e_2,e_1$ must remain distinct through $T-1$ further steps, since by then the second has not reached row $T$. For the triple use the three starts $e_2,e_1,(k+1,-k)$ on level one. At level $k+1$ the last path is weakly to the right of the original third start $(k+1,0)$. From this level the last two extended paths stay distinct up to level $T$ by monotonicity and the assumed strict entrance order. If they had met earlier they would also agree at level $k+1$. Thus all three paths from level one are distinct at level $T$. This proves the bounds.

On the interval of starts $[-N,N]$ a boundary at $j$ means $K_T(j)<K_T(j+1)$ with $-N\leq j<N$. Call it close if there is another such boundary among the next $k$ indices. Every close boundary forces the event in the second line of (MP34), using the unrestricted map if $j+k+1>N$. The expected total number of close boundaries on $[-N,N]$ is thus at most $2N r_{T-1}(k)$. All other boundaries are separated from one another by more than $k$. For any fixed $C_1$, let $M_T$ be the maximum number of distinct entrance sites $K_T(j)$ over intervals of at most $C_1 T+1$ starts in $[-N,N]$. Then
$$
 \mathbb E M_T\leq C\min\{T,\ 1+N T^{-\alpha},\
     1+T/k+N k^3\log^{13}(2T)T^{-1-\alpha}\}.
 \tag{MP35}
$$
The second bound counts all boundaries by the first line of (MP34), and the third uses the preceding division into two kinds of boundaries.

For $2\leq T\leq C_2 N$ these estimates imply
$$
 \mathbb E M_T\leq C N^\gamma\log^{13}(2N),\qquad
 \gamma=\frac{2}{2+3\alpha}.
 \tag{MP36}
$$
Use the first bound in (MP35) for $T\leq N^\gamma$. The second gives (MP36) for $T\geq N^{3/(2+3\alpha)}$. In the remaining range take $k$ of order $(T^{2+\alpha}/N)^{1/4}$, rounding up. This is between one and $T-1$ for large $N$, and the third bound is at most $C N^{1/4}T^{(2-\alpha)/4}\log^{13}(2N)$, as required.

**Step 3. Counting the common visits, author proof.** At any common site of a path from $i$ and a path from $j$ the two step counts differ by at most $2N$. Thus if the first step count is $u>C_3 N$ with $C_3$ large, at least one of the two paths has a displacement outside its fixed cone, since the slopes are separated. By (L1) and summation over the two starts and the possible step counts, the probability of any common visit at a first step $u\ge U\ge C_3N$ is at most $C_A U^{-A}$ for every $A>0$. This controls the moment cost of all visits beyond $C_3 N$ since there is at most one site per step of the first path. Up to that distance, $C_N\le C N^\eta$ outside probability $O_A(N^{-A})$ for any fixed $0<\eta<1$ and any $A>0$, by the two-visit observation of [09, Theorem 2, Step 1](../../results/09-labels/proof.md). This proves the first bound of (MP32).

Use dyadic $T$ between $N^\eta$ and $C_3 N$, and the strips of rows $[T,2T)$. Outside probability $O_A(N^{-A})$, simultaneously for all these strips and all the starts, the horizontal displacement to any site of either path in the strip is at most $C_4 T$. Otherwise the first $\lfloor C_4 T\rfloor$ steps have excessive horizontal fraction, so (L1) applies. The rows below the first such strip cost at most $C N^\eta$ visits per path at $t$ on the same good event. In one of the strips, a common site for the path from $i$ can thus involve only $s$ paths from $|j-i|\le 2C_4 T$. By coalescence after entrance, they follow at most $M_T$ distinct suffixes, taking $C_1\ge4C_4$ in (MP35). Hence the number of their common visits with the first path in this strip is at most $M_T C_N$. Taking the maximum over $i$ does not change this bound. Summing over strips and applying (MP36) gives
$$
 \mathbb E[C_N L_N]\le C N^{2\eta+\gamma}\log^{14}(2N)+C.
$$
The exceptional costs here are bounded by the far-visit estimate and the deterministic bound $1+C_3 N$ on the number of steps up to the cutoff. Taking $\eta$ small proves (MP32).
