# A terminal chosen from a common lower slab and two independent upper fields

Use the uniform model, interval assumption [(DT1)](diagonal.md), compact interval $I$ of horizontal means and $Q_T$ of [the thin interval proof](inner.md). Let $a\in I$, write $\mu_a=(a,b(a))$, $W=w_T(a)$ and use the notation of that proof. Recall that $Q_T$ bounds the probability that zero is reached in both histories by recovering rays from level $-T$. The starting sites may be different.

**Theorem 4. Conditional author proof pending check.** There are $C<\infty$ and $\zeta>0$ depending only on (DT1), $I$ and the model such that
$$
 Q_T\le C W^{-1-\zeta}.
 \tag{CT9}
$$
Consequently for each $\epsilon>0$, for $1\le K\le W$ the sum in [(CT2)](inner.md) satisfies
$$
 \sum_{s\ge T}\max_{1\le m,n\le K} b_s^{\rm in}(m,n)
 \le C_\epsilon \frac{KT}{W}
       (K/W)^{1/(1-\delta)-\epsilon} W^{-\zeta+\epsilon}.
 \tag{CT10}
$$
At any $a$ also satisfying [(DL3)](../direction/balanced.md) the bound can be replaced by
$$
 C_\epsilon K^{3-\beta}W^{-1-\zeta+\epsilon}.
 \tag{CT11}
$$
We may take a smaller $\delta$ than in (CT2). The proof gives no numerical lower bound on $\zeta$ and establishes neither side of (DT1) at the selected $t_*$.

The proof conditions on the common slab and the first field. In a reversed extension of the common slab, stationary increments at two slightly different horizontal means bound the ordinary comparisons that any second path through zero must satisfy. This leaves an event involving only the independently sampled upper heights of the second field. We use [the estimate for two side points (CT4)](sides.md) for this event.

## A positive fraction of scales with a bounded increment

**Step 1. Transposition, conditional on (DT1).** In addition to (DT1) use a slightly enlarged compact interval $I'$ strictly inside $J$ with $I$ in its interior. The same two-sided moment bounds hold for vertical sums at the means in $I'$. Indeed let $\rho=\rho(a)$, $j=\lfloor\rho n\rfloor$ and $X=B_a(0,(j,n))-\mu_a\cdot(j,n)$. By domination $X\ge R$, the centered ordinary first-entrance reward through $n$ rows to that column. Since $\mathbb E X=0$, (DL11), (DL5) and the bound on the first absolute moment of the ordinary maximum give
$$
 \mathbb E |X|\le2\mathbb E|R|\le C A_n(a)\le C n^{(1-\delta)\beta}.
$$
Subtract the centered horizontal increment on row $n$ of length $j$ and use $j\asymp n$. This proves both bounds by (DT1) for all sufficiently large $n$. The upper bound at smaller lengths follows by integrability and bounded means. For the lower bound $B_a(0,n e_2)$ has the form $\omega_0$ plus a variable independent of $\omega_0$ by the point-to-point limit. The absolute centered moment is at least $1/4$ by conditioning. The vertical mean $b(a)$ is strictly decreasing and continuous, since the two supporting lines at $a$ and $a'$ bound their secant ratio between $-\rho(a)$ and $-\rho(a')$ and the ratios are positive and bounded on $I'$. By coordinate exchange this supplies the required horizontal interval hypothesis on a transposed model on the interval $b(I')$.

**Step 2. Frequencies in a dyadic interval, conditional on (DT1).** For each $D>0$ choose $C_D<\infty$. There is a fixed small $\alpha>0$ such that for large $N$ and
$$
 \mathcal I_N=[(1-\alpha/2)N,N]\cap\mathbb Z,
$$
except for probability $C_D 2^{-DN}$, at least $3|\mathcal I_N|/4$ of its indices satisfy
$$
 \left|B_a(0,2^i e_k)-2^i \mu_a\cdot e_k\right|\le C_D 2^{i\beta}.
 \tag{CT12}
$$
Here $k=1$ or $2$, and $a$ may vary in a fixed smaller compact interval inside $I'$ with $I$ in its interior. The assertion is for any one deterministic pair $a,k$ at a time.

To verify the frequency statement, use [the proof of the typical oscillation estimate (MV43), Steps 4–5](../moments/annuli.md), with transposition from Step 1 if $k=2$. Take $L=2^N$, $k_{\rm small}=1$ and $s=N$ there, and the same $\alpha$ satisfying the inequality in Step 5 for both versions. The estimate at the initial index $l_0=\lceil(1-\alpha)N\rceil$ has failure cost $C_D 2^{-DN}$ by (MV38). On its success, every index failing (CT12) with the prescribed sufficiently large constant is covered by one of the integer intervals of (MV51), by the telescoping argument there. If more than $|\mathcal I_N|/4$ indices fail, select disjoint intervals greedily in decreasing length. The sum of their cardinalities is at least $|\mathcal I_N|/12\ge\alpha N/36$ for large $N$. The product bound in Step 5 therefore has prefactor $e^{-b\alpha N/36}$ in place of $e^{-b\alpha N/9}$. First take $b$ large enough and then increase the threshold constant as there to prove (CT12).

## A necessary comparison for the second field

**Step 3. Starts and paths at the reversed means, conditional on (DT1).** Use an auxiliary reversed environment with weights $\tilde\omega_z=\omega_{-z}$ on strictly positive levels from the common lower field, completed independently by fresh i.i.d. uniforms on nonpositive levels. Write $\widetilde B$ for its cocycles. Let
$$
 u=W^{1/2},\qquad d=u^{\beta-1},\qquad p_+=a-d,\qquad p_-=a+d,\qquad H=M_a(u).
$$
It is enough to work with $T$ large. The estimates of [the bracketing proof, (DT7)–(DT9)](diagonal.md) give
$$
 \rho(p_+)-\rho(a)\asymp \rho(a)-\rho(p_-)\asymp u/H,\qquad
 w_H(p_\pm)\asymp u,\qquad
 H/T\le C W^{-1/(2(1-\delta))}.
 \tag{CT13}
$$
For the last estimate use $w_H(a)\asymp u= W^{1/2}$ and (DT7). In particular $T u/H$ exceeds all three widths at height $T$ by a factor at least $c W^{\delta/(2(1-\delta))}$. Fix $0<\nu<\delta/(2(1-\delta))$ and put $R=W^\nu$.

Let $\lambda=\rho(a)/(1+\rho(a))$. An original ray from level $-T$ reaching zero must start at $-e$ with $e=(j,k)$, $j,k\ge0$ and $j+k=T$. In the second field, outside an event of probability $O_D(W^{-D})$ for any $D$, all such starts have
$$
 |j-\lambda T|\le R W .
 \tag{CT14}
$$
Indeed for $j<\lambda T-RW$ the ray would need its first entrance to row zero at a nonpositive column although the central column $-j+\rho(a)k$ exceeds $RW$. For $j>\lambda T+RW$ it needs first entrance to row one at a nonnegative column although $-j+\rho(a)(k+1)\le-c RW$ for large $T$. By [(DN11)](../direction/counts.md), (DL6), (DL5) and a union bound over $T+1$ sites this costs an arbitrarily large inverse power of $W$, since $w_m(a)\le C W$ for $m\le T+1$ and $T$ is at most a fixed power of $W$. In (CT14), $j,k\asymp T$, since (CT13) gives $R W=o(Tu/H)=o(T)$.

Take $N=\lfloor\frac14\log_2 W\rfloor$. For $i\in\mathcal I_N$ write $t=2^i$ and use
$$
 d_i^+=\left\lfloor\frac{\rho(a)t}{1+\rho(a)}\right\rfloor,\qquad
 d_i^-=\left\lfloor\frac{t}{1+\rho(a)}\right\rfloor,\qquad
 z_i^\pm=(\pm d_i^\pm,\mp d_i^\pm),\qquad \hat z_i^\pm=-z_i^\pm .
 \tag{CT15}
$$
For every $e$ as in (CT14), the reversed ray from $\hat z_i^+$ at $p_+$ has column at least $j$ on level $T$, and the reversed ray from $\hat z_i^-$ at $p_-$ has column at most $j$ on level $T$, up to probability $O_D(W^{-D})$ for any $D$. To see this, apply (DN11) to first entrance on row $k$ by the first ray and row $k+1$ by the second. Their central columns differ from $j$ respectively by at least $c T u/H$ and at most $-c T u/H$, by (CT13) and $\max_i d_i^\pm=O(W^{1/4})$. These deviations dominate $R$ times the widths for the two labels at all the heights used. The union bound is again polynomial in $W$. Reaching row $k$ to the right of column $j$ forces a column at least $j$ on level $T$. Reaching row $k+1$ strictly left of $j$ forces a column at most $j$ on level $T$.

**Step 4. Reversing the comparison, conditional on (DT1).** Suppose the second ray from $-e$ reaches zero and none of the exceptions of Step 3 occur. Let $L$ denote the ordinary passage in the common field, omitting the final weight. By recovery and domination, for $z=z_i^\pm$,
$$
 B_a^2(z,0)\le L(-e,0)-L(-e,z).
 \tag{CT16}
$$
Here $z$ is reachable because $j,k\asymp T$. Reversing paths changes the difference of the ordinary scores on the right into
$$
 \widetilde L(0,e)-\widetilde L(\hat z,e)
      +\tilde\omega_{\hat z}-\tilde\omega_0 ,
 \qquad \hat z=-z.
$$
The first two terms have sum at most $\widetilde B_{p_\pm}(0,\hat z)$. Indeed the reversed ray from $\hat z$ in Step 3 meets the optimizing path from zero to $e$ by opposite order at level $T$. At the meeting, the prefix from zero is bounded by the corresponding cocycle, and the prefix from $\hat z$ equals its cocycle. Attach the remainder of the path to $e$ to this second prefix to get the upper bound on the difference.

For $\hat z=\hat z_i^+$ choose $v=2^i e_2$ and for $\hat z=\hat z_i^-$ choose $v=2^i e_1$. For the corresponding $p=p_\pm$ we have
$$
 \widetilde B_p(0,\hat z)\le
 \widetilde B_p(0,v)-\widetilde L(\hat z,v).
 \tag{CT17}
$$
The displacement from $\hat z$ to $v$ has height $m\asymp t=2^i$ and column displacement within a bounded distance of $\rho(a)m$ by (CT15). It is thus within $C w_m(p)$ of $\rho(p)m$. Indeed $m\le H$ for large $T$ since $H\ge c u$, and $m u/H\le C w_m(p)$ by $w_H(p)\asymp u$ and (DT7). By (DL11), (AT5) and (DL5),
$$
 \widetilde L(\hat z,v)\ge \mu_p\cdot(v-\hat z)- t^\beta
$$
simultaneously for all the chosen points except with probability $O_D(W^{-D})$ for every $D$. To verify this use the first-entrance lower bound, whose centered absolute first moment is at most $C A_m(p)\le C t^{(1-\delta)\beta}$. The failure probability is at most $C\exp(-c t^{\delta\beta})$ at each point and $t$ is at least a fixed positive power of $W$.

Apply (CT12) twice to the reversed field, with the corresponding means and coordinates, taking $D$ sufficiently large that the two exceptions cost at most $C W^{-2}$. For a set $\mathcal J\subseteq \mathcal I_N$ of at least $|\mathcal I_N|/2$ indices both estimates hold. Choose this set from the reversed field alone. Equations (CT16)–(CT17) and $|\mu_p-\mu_a|\le C d$ now imply
$$
 B_a^2(z_i^\pm,0)+\mu_a\cdot z_i^\pm
     \le C_3 2^{i\beta}\qquad(i\in\mathcal J),
 \tag{CT18}
$$
where $C_3$ is fixed. We used $dt\le t^\beta$ since $t\le u$ and included the bounded terminal corrections.

## Independence and summation

**Step 5. The second profile, conditional on (DT1).** Complete the strictly positive levels of the second field with fresh independent i.i.d. weights on nonpositive levels to define a cocycle $B'_a$. This field is independent of the first field and the reversed field jointly, including their base weights. For two sites on level zero the difference of the two cocycle values in $B'_a$ and $B^2_a$ is bounded by two. Indeed only the two starting weights change in differences of ordinary passage times to a common distant point, and one passes to the deterministic limits. Hence (CT18) implies the same bound with $B'_a$ and $C_3+2$. Given the first and reversed fields and a set $\mathcal J$ of the required size, the conditional probability of these bounds is at most $C e^{-c|\mathcal J|}$ by (CT4), since $d_i^\pm\asymp 2^i$. This is at most $C W^{-\zeta}$ for some $\zeta>0$. In using this implication we drop the requirement of no exceptions in the second field, which was needed to deduce (CT18) but is not among the conditioning data. The event of first-field occupancy has probability at most $C/W$ by [(MV52)](../moments/extinction.md). Adding the unconditional probabilities of all the exceptions in Steps 3–4 gives, uniformly in the retention parameter, $C W^{-1-\zeta}+C W^{-2}$ for joint occupancy. Decrease $\zeta$ if needed. This proves (CT9).

**Step 6. Summing, conditional on (DT1).** Use (CT1) as in Step 3 of [the thin interval proof](inner.md) with $L=\lceil 2K W^\tau\rceil$ and $0<\tau$ sufficiently small depending on $\epsilon$. By (DT7), $M_a(L)\le C W^{\tau/\delta} M_a(K)$ and $M_a(K)\le C T (K/W)^{1/(1-\delta)}$. The new estimate on $Q_{\lfloor cT\rfloor}$ is $C W^{-1-\zeta}$ by (CT9) and (DT7). Since $T$ is bounded by a fixed power of $W$ we may take $d$ in (CT1) sufficiently large depending on $\tau$ to absorb the other terms even at $K=1$. As there increase $L$ by a factor $2^{\sigma i}$ on each successive dyadic interval, rounded up, with $\sigma<\delta^2$ and $d\sigma>1$. The series gives (CT10). At the contact of (DL3) use $M_a(K)\asymp K^{2-\beta}$ for (CT11).

**Scope.** These estimates concern the adverse term without favorable compensation. The power $\zeta$ in the argument is not known to reach the value that would match the signed estimate [(DT3)](diagonal.md). The proof uses (DT1) on an interval in both the ordinary comparison and the frequency estimate for the reversed environment. The initial levels of (ST7), and the original (B4), remain open.

