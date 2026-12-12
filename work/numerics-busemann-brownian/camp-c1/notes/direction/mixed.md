# Two horizontal means in the same environment

Use [the independent uniform model and (DO1)](predictors.md) with $0<\beta<1$ on $J$, and two means $p,p'\in J_0$. Write
$$
 \alpha=1-\beta,\qquad d=|p-p'|,\qquad \Delta=|\rho(p)-\rho(p')|.
$$
For $p\in J_0$ and integer $n\geq1$ let $Z_n^p$ be the continuous piecewise linear path obtained by interpolating
$$
 Z_n^p(j/n)=n^{-\beta} S^p[0,j),\qquad 0\leq j\leq n.
$$

**Theorem 30. Conditional on (DO1), author proof pending check.** For $p\geq p'$ and nonempty finite $A,B\subset\mathbb Z$ with $D=\min B-\max A>0$, let $F,G$ be as in [(DP11)](decay.md) and put $L=\sum_{i\in A}L_i$, $M=\sum_{j\in B}M_j$. For every $s>0$,
$$
 |\operatorname{Cov}(F(X_A(p)),G(X_B(p')))|
 \leq C_s L M D^{-2\alpha}(1+d D^\alpha)^{-s}.
 \tag{DS1}
$$
Thus for $\beta=1/2$ and $p>p'$ the absolute covariance between the two sums over adjacent intervals in this order is bounded by $C d^{-2}$ independently of the two lengths.

For all $p,p'$ there exists a coupling of $(Z_n^p,Z_n^{p'})$ with independent paths $\widetilde Z_n^p,\widetilde Z_n^{p'}$ having the respective marginal laws, such that for some $\kappa>0$ and all $1\leq q<\infty$,
$$
 \big\|\,\|Z_n^p-\widetilde Z_n^p\|_\infty+
         \|Z_n^{p'}-\widetilde Z_n^{p'}\|_\infty\,\big\|_q
 \leq C_q (1+d n^\alpha)^{-\kappa}.
 \tag{DS2}
$$
The tilde notation refers to two separate draws also when the means coincide. No ordering of starting blocks is used in (DS2).

We use the two rates of growth of the characteristic widths [in (DL5)](balanced.md), the path and slope bounds [(DO4)–(DO5)](predictors.md), the covariance decomposition [in Theorem 27](decay.md) and the characteristic height bound [(DQ1)](spectral.md). In (DS2) the coupling uses disjoint portions of the environment beyond a common row. For equality of the increments when the tested paths stay inside those regions, we compare with nearby means and use intersections.

## Proof

**Step 1. Comparing widths, conditional on (DO1).** For $T\geq1$ set
$$
 W_T=\max(w_T(p),w_T(p')),\qquad v_T=\min(w_T(p),w_T(p')).
$$
There are $C,a<\infty$ with
$$
 d W_T^\alpha + W_T/v_T
 \leq C(1+T\Delta/W_T)^a .
 \tag{DS3}
$$
The first bound is (DO5) for the point of larger width. For $d>\delta$ as in that estimate, use the intermediate mean at distance $\delta$ and enlarge the constant, using monotonicity and boundedness of the set of means. All bounded $T$ are covered by increasing $C$, by (DL5). If $d\geq v_T^{-\alpha}$ this already bounds $W_T/v_T$. If $d<v_T^{-\alpha}$, the interval to the right of the point of larger width of length $W_T^{-\alpha}$ lies within distance $2 v_T^{-\alpha}$ of the point of smaller width. The drop of $\rho$ on the former interval is at least $c W_T/T$ and the drop on the latter at most $C v_T/T$, by [(DL2), (DL5), (DL9)](balanced.md), for large $T$. This proves (DS3).

For $d>0$ and integer $n\geq1$, put
$$
 T_0=\lceil 16 n/\Delta\rceil,\qquad H=1+d n^\alpha .
$$
Then
$$
 W_{T_0}/n\leq C H^{-\nu}
 \tag{DS4}
$$
for some $\nu>0$ whenever $H\geq2$. Indeed $T_0\Delta\asymp n$ by boundedness of $\rho$. If $W_{T_0}\geq n$ then (DS3) bounds $d W_{T_0}^\alpha$, whence both $H$ and $W_{T_0}/n$ are bounded using $d n^\alpha\geq1$. Otherwise (DS3) gives $d n^\alpha\leq C(n/W_{T_0})^{a+\alpha}$.

**Step 2. Diverging means, conditional on (DO1).** For positive dyadic $T$ consider $V_T$ [as in the proof of (DP17)](decay.md). For the observables of (DS1) one has, for any $s>0$,
$$
 \begin{split}
 &|\mathbb E[V_T(F(X_A(p)))V_T(G(X_B(p')))]|\\
 &\hspace{12mm}\leq C_s L M W_T^{-2\alpha}
                  (1+(D+T\Delta)/W_T)^{-s}.
 \end{split}
 \tag{DS5}
$$
Indeed the centers in (DP14) before the auxiliary shifts are separated by at least $D+T\Delta$ throughout the tested rows because $\rho(p)\leq\rho(p')$. For $D+T\Delta\geq64 W_T$ apply (DP15) at both means with distance parameter $\lfloor D+T\Delta\rfloor$ and the respective widths, and use (DP13). The enlarged regions with the two independent shifts are disjoint, and the conditional independence and centering argument of (DP17) applies. This first gives the desired bound with $(W_T v_T)^{-\alpha}$ in place of $W_T^{-2\alpha}$, with arbitrary decay power. For smaller $D+T\Delta$ the same statement follows directly from (DP13). Absorb the width ratio by (DS3), giving (DS5). For $T=0$ the same bound with $W_0=1$ follows from the row-zero argument in (DP17).

Since
$$
 1+dD^\alpha\leq C(1+(D+T\Delta)/W_T)^{a+\alpha}
$$
by (DS3), we can extract any inverse power of the left side in (DS5) and still retain the factor $(1+D/W_T)^{-2\alpha-1}$. The same holds for $T=0$ as $d$ is bounded. The sum over $T$ of $W_T^{-2\alpha}(1+D/W_T)^{-2\alpha-1}$ is at most $C D^{-2\alpha}$ by (DL5). This proves (DS1) by orthogonality. At $\beta=1/2$ in adjacent blocks there are at most $j$ pairs of sites at distance $j$ for each $j\geq1$. Apply (DS1) with $s>2$ separately to every pair and sum to get $C d^{-2}$.

**Step 3. Moving to a higher row, conditional on (DO1).** For (DS2) it suffices to treat sufficiently large $H$, since the $q$th norms of both path maxima are bounded uniformly by [(MV38)](../moments/linear.md). Write $T=T_0$ and $w=w_T(p)$. Move the path of mean $p$ to row $T$, starting from $(\lfloor\rho(p)T\rfloor,T)$. The moved path has the correct marginal law by stationarity. The change at site $i$ in the path is up to sign
$$
 n^{-\beta}\big(H_T(0)-H_T(i)\big)
$$
with the notation of [the spectral proof](spectral.md). On every interval of length $w$ the $r$th norm of the maximum of $|H_T(i)|$ is at most $C_r w^\beta$. In fact use (DQ1) for the first site and bound all differences from it by (MV38) on rows zero and $T$. Taking the maximum over at most $1+n/w$ such intervals costs at most $(1+n/w)^{1/r}$. By (DS4), the $q$th norm of the uniform distance between the original and moved paths is thus at most $C_q H^{-\nu\beta/2}$ on using $r\geq\max(q,2/\beta)$. The estimate at $p'$ is identical.

**Step 4. Independent fields for the moved paths, conditional on (DO1).** Keep the original weights in the cone of sites
$$
 r\geq T,\qquad |x-\rho(p)r|\leq \Delta r/4,
 \tag{DS6}
$$
and use fresh independent weights everywhere else for the moved path of mean $p$. Do the same for $p'$ with a separate fresh field. The two resulting fields are independent since their kept regions are disjoint. We show that each moved path of partial sums agrees with the path in its modified field except with probability at most $C_s H^{-s}$ for every $s>0$.

Use the original recovering rays with mean $p$ and the modified rays at means $p\pm\epsilon$ from all $n+1$ sites of the moved block at row $T$. Choose $\epsilon>0$ sufficiently small depending on $p,p',n$. We require
$$
 |\rho(p\pm\epsilon)-\rho(p)|\leq\Delta/64,\qquad
 w_T(p\pm\epsilon)\leq C w_T(p)
$$
and use a slightly larger compact interval of means. The second inequality holds uniformly for small $\epsilon$ by (DS3), taking $T|\rho(p\pm\epsilon)-\rho(p)|\leq1$.

For each of these three means $p''$ the probability that any tested ray leaves (DS6) is at most $C_s H^{-s}$. To check it cover future row distances from $T$ by $[0,T]$ and $(2^{l-1}T,2^l T]$, $l\geq1$. Write $t=2^l T$, including $l=0$ for the first interval. The starting offsets from $\rho(p)T$ are at most $n+1\leq\Delta T/8$. The additional deterministic displacement relative to $\rho(p)$ has size at most $\Delta t/64$. The remaining margin in (DS6) is at least $c\Delta t$ on each indicated interval. By (DO4) the exceptional probability is at most
$$
 C_N(1+n/w_t(p''))\big(w_t(p'')/(\Delta t)\big)^N .
$$
For horizontal segments on the last row of an interval, apply (DO4) through height $2t$ instead, at a bounded change of constants by (DL5). Again by (DL5) and (DS4),
$$
 w_t(p'')/(\Delta t)\leq C 2^{-\eta l} H^{-\nu}.
$$
Since $n\leq\Delta t$, the preceding probability bound is summable with any prescribed inverse power of $H$ by taking $N$ sufficiently large.

When all these rays stay inside (DS6), the increment of mean $p$ in the original field between each consecutive pair of sites of the moved block is bracketed by the two modified increments of means $p-\epsilon,p+\epsilon$. In fact the modified ray of mean $p+\epsilon$ from the right site eventually lies strictly to the left of the original ray from the left site by the distinct contact ratios and convergence of ray directions, as in [09, (L1)](../../results/09-labels/proof.md). The two paths intersect. Both prefixes use only common weights, so comparing their scores to the meeting point, using recovery for each ray and domination for the other path, gives the upper bound by the modified increment. Use the original ray from the right site and the modified ray of mean $p-\epsilon$ from the left site for the lower bound.

Choose a sequence $\epsilon\downarrow0$. In the modified field the two bounding increments converge almost surely to its increment at $p$, by monotonicity and the equality of expectations with their means. The limsup of the good events has probability at least $1-C_s H^{-s}$. On this limsup every increment agrees between the original and modified paths. The argument at $p'$ is the same. Hölder with (MV38) and Step 3 prove (DS2). $\square$

## Scope

In (DS1) the gain on the natural spatial scale $D$ only holds when $d D^\alpha$ is large. For equal means (DS1) reduces to (DP11). The coupling (DS2) gives marginal independence asymptotically at angular separation $d\gg n^{-\alpha}$, with no assertion of independence at one mean.

