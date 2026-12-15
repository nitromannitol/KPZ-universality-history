# Translating the input to a Poisson growth process

## Proved, finite horizons

The vertical reward is one. A lateral arrival has reward $a\in[0,1]$. For each $i\in\mathbb Z$, its clock, of rate one, updates
$$
 H_i\gets\max(H_i+1,H_{i-1}+a,H_{i+1}+a).
$$
The clocks are independent. Use the initial state $H_i(0)=di$ with $d$ real. Write $D_T(k)=H_k(T)-H_0(T)-dk$ and $V_T(k)=E D_T(k)^2$.

For each target $j$ use any measurable maximizing path from the line. Let $Y^j(u-)$ be its column just before the possible update at $u$. Set
$$
 C^j_\pm(n)=\max_{0<u\le T}
 [H_{Y^j(u-)}(u-)-H_{Y^j(u-)\pm n}(u-)\pm dn]^+
$$
with value zero at $T=0$. Then for integers $k,n\ge1$,
$$
 0\le V_T(k+n)-V_T(k)
 \le E[(C^k_+(n))^2+(C^0_-(n))^2].
 \tag{1}
$$
Moreover $D_T(k+n)$ dominates $D_T(k)$ in convex order. This is the Poisson analogue of [C1's spatial deletion calculation](../../../work/numerics-busemann-brownian/camp-c1/results/285-spatial-deletion/proof.md). Below is the full proof, including the clock comparison.

**Construction and integrability.** For fixed targets and $T$, the graph of dependencies is almost surely finite. A backward traversal of $r$ marks uses a word with at most three continuations per mark. The expected number of realizations of each word is at most $T^r/r!$, by integrating the Poisson factorial moment measure over the ordered simplex. The same bound from a prescribed start includes a choice of any of the three next columns. Thus the maximum word length has moments of every order. Scores and positions on this graph are bounded by $C(1+|d|)$ times one plus the length plus the maximum absolute target. Translates of its stations through any time in $[0,T]$ have the same type of moment bounds for past heights. Indeed, first bound the radius of the graph, then take a union bound on the pasts of the deterministic columns out to this radius plus $n$, tracing from time $T$ since one can always stay. All statements also hold after forcing one extra clock occurrence in a fixed column. A path may ignore a mark at its current site, since earning one in its place only improves the score.

**Competing endpoints.** Give target $0$ price zero and target $k$ price $\lambda$. At a cut at $u$ let $g_i$ be the best suffix score including the price, in $(u,T]$, starting at $i$. The reachable stations have finite scores. Label them L or R according to their preferred target. Outside a finite set of $\lambda$ for each realization there are no preference ties on any cut. The L stations lie before the R stations. Indeed any paths with strictly reversed endpoint order meet, since a single event can only move a path to a neighboring site, and exchanging suffixes at a meeting proves the required inequality. This also covers the absence of a route to one of the targets.

For two profiles $h,p$ on the cut write
$$
 S(h,p;g)=\max\{\max_{\rm L}(h_i+g_i),\max_{\rm R}(p_i+g_i)\}.
$$
Use $-\infty$ for a missing maximum. Put $h_i=H_i(u)$, $p_i=H_{i+n}(u)-nd$. The expected change of $S$ from cut $0$ to cut $T$ is
$$
 E[(D_T(k+n)+z)^+-(D_T(k)+z)^+],\qquad z=\lambda+dk.
 \tag{2}
$$

**Pass one clock.** For an inserted clock at $(j,u)$ denote its forward map by $F_j$. Write $F_j^*g$ for the suffix before the insertion. At $j$ it has value $g_j+1$ and at $j\pm1$ it is the greater of $g_{j\pm1}$ and $g_j+a$. Keep the corresponding labels from the chosen options. Ties between options with the same label have no effect. Put
$$
 P_j=S(F_j h,F_j p;g),\qquad Q_j=S(h,p;F_j^*g).
$$
Then (2) is
$$
 \int_0^T E \sum_{j\in\mathbb Z}(P_j-Q_j)\,du.
 \tag{3}
$$
Indeed sum actual changes as the cut passes the marks and apply Poisson insertion, using $h,p$ before the inserted mark and $g$ after it. In the forward term the inserted mark at column $i$ can change the L expression at $i$, or the R expression at $i-n$. Both cannot occur, since the L columns precede the R columns and $n>0$. Subtract the unchanged $S(h,p;g)$ from the forward and backward terms separately. The sum of forward differences is unchanged if we reindex $i=j$ for L, $i=j+n$ for R. This gives (3). All sums are integrable. For the insertion sum only columns in the suffix graph and its translate can contribute, with moment bounds as in the construction. For the original sum one bounds the number of marks in the resulting random interval by using the factorial tail of the radius and the moments of Poisson counts on deterministic intervals.

In $P_j$ each predecessor can use every suffix option with the profile of its label. In $Q_j$ only the suffix with greatest priced score at that predecessor can be used. Thus $P_j\ge Q_j$. This proves the call inequalities for almost every price and hence for every price by continuity. The means are equal by translation. Integration of (2) in $\lambda$ gives $(V_T(k+n)-V_T(k))/2$, since
$$
 \int [(D+z)^+-z^+-D{\bf1}_{z>0}]\,dz=D^2/2
$$
and the integrand is nonnegative. This proves the first inequality of (1).

**Ordinary paths and disjoint intervals.** Expand $P_j$ by L and R. If its L term strictly exceeds $Q_j$, count the excess in the first sum. If its R term strictly exceeds $Q_j$, count that excess in the second. Their sum bounds $P_j-Q_j$. In fact only the neighbor on the opposite side of the preference boundary can have two labels among its options, so there is equality.

For the first sum use insertion in reverse. All quantities are now on one ordinary chain, with $p$ the forward translate on the older cut. Follow the cuts backwards. The ordinary restricted maxima $\mathcal L,\mathcal R$ use $h$ throughout and are nonincreasing as the cut ages. Their maximum stays at
$$
 M=\max(H_0(T),H_k(T)+\lambda).
$$
This follows by expanding the forward update. Discarding predecessor options cannot increase either restricted maximum and preserves the ordinary best value. The first excess needs a strict drop of $\mathcal L$, so $\lambda>\lambda_*=H_0(T)-H_k(T)$ up to price ties. The chosen path to $k$ realizes $M$ on every cut and has label R. Consequently $Q_j\ge M-C^k_+(n)$. It is also at least the older ordinary left maximum. The excess is thus at most the length of
$$
 [M-\mathcal L_{\rm newer},M-\mathcal L_{\rm older})\cap[0,C^k_+(n)).
$$
For fixed price the intervals are disjoint and start no lower than $\lambda-\lambda_*$. Integration gives at most $(C^k_+(n))^2/2$.

For the second sum change the coupling before undoing insertion. Use $p_i=H_i(u-)$ and $h_i=H_{i-n}(u-)+nd$. This preserves their joint law including absolute heights, by translation, independently of the suffix. A strict drop of the ordinary right maximum is necessary. Target zero gives $Q_j\ge M-C^0_-(n)$ and the intervals now start at least at $\lambda_*-\lambda$. This proves (1).

## Open

The selection of the age of the cut and the predecessor is biased. The bound (1) alone does not give a uniform bound on $V_T(k)/k$. The remaining questions are the moments of the selected increments and the average excess under tests of the competing price.

