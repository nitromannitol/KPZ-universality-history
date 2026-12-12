# A lower bound on growth over every ratio of heights

Use the independent uniform model at any label in a fixed compact set. Write $A_m,w_m,j_m,b_m,D_m,U_x^m$ as in [the ordinary growth proof](growth.md). Suppose for some fixed $0<\beta<1$ and $c_0,C_0>0$,
$$
 c_0 n^\beta\leq\mathbb E|S_n|\leq C_0 n^\beta
 \qquad(n\geq1).
 \tag{DK1}
$$
This includes the scale of the Brownian target at $\beta=1/2$. We use both sides to compare $w_m^\beta$ and $A_m$ as in [the proof of (DJ2)](energy.md). All constants may depend on the specified bounds and compact set.

**Theorem 20. Author proof conditional on (DK1), pending check.** There are $\epsilon,c>0$ such that for every $n\geq m\geq1$,
$$
 w_n/w_m\geq c(n/m)^\epsilon,\qquad
 A_n/A_m\geq c(n/m)^{\beta\epsilon}.
 \tag{DK2}
$$
Together with [(DJ2)](energy.md), this bounds the relative growth of the low-cost width between two powers strictly inside $(0,1)$. It does not determine an exponent.

The main inputs are [the all-height tube estimates (MV25)–(MV30)](../moments/allscales.md), [the negative mean argument (SE1)](../../results/17-variance-power/separation.md), [the width bound (DI2)](comparison.md) and [the estimates (DH4)](width.md). We use runs of slabs where every start in an interval has negative score. A very long path confined to a narrow deterministic tube sees many opportunities for such a run. The ordinary maxima in all rows outside each deterministic run are independent of the event on the run. If the cost scales are comparable at the short and long heights, there are too few runs where the rest of the path can compensate.

## Proof

**Step 1. A shorter slab with negative scores, author proof under (DK1).** The two-terminal bound of [Step 1 of the regularity note](regularity.md), (DI2) and (DH4) give
$$
 c w_m^\beta\leq A_m\leq C w_m^\beta,\qquad
 A_m\geq c m^{\beta/(1+2\beta)}
 \tag{DK3}
$$
for all heights. By (MV25), $A_p\leq C A_m$ for every $p\leq m$.

We will use a height $h\leq m$ and constants $\delta,\zeta,p_*>0$ such that for every interval $J$ of at most $\delta w_m$ starts,
$$
 \mathbb P\{\max_{x\in J}U_x^h\leq-\zeta A_m\}\geq p_* .
 \tag{DK4}
$$
These choices are available uniformly at every sufficiently large $m$.

Indeed for each small fixed $\eta>0$ choose the first dyadic $s\leq m$ with $A_s\geq\eta A_m$, which exists by (MV25) and the remainder argument of [Step 1 of (DI2)](comparison.md). For sufficiently large $m$ we have $A_s\leq4\eta A_m$ by doubling. By (DK3), $c\eta^{1/\beta} w_m\leq w_s\leq C\eta^{1/\beta} w_m$. This supplies the earlier comparison (DI4) with multiplicative constants on both sides. Thus the median crossing and prepended rows argument of (DI5) applies with $\eta$ sufficiently small, giving a height $l\in\{s,m\}$ such that
$$
 D_l\geq c A_m,\qquad A_l\leq C A_m,\qquad
 c w_m\leq w_l\leq C w_m.
$$
It follows that $b_l\geq c' A_m$. For precision, the proof of (SE1) uses the negative tail (AT5), the box estimates (BX3), an upper bound on $j_l/l$, the ratio $D_l/A_l$ bounded below, $w_l\to\infty$ and the crossing at a deterministic displacement proved in (AT8). The all-height box extension supplies (BX3) without a record assumption, and (DH4), (DK3) and the displayed bounds give the remaining uniform inputs. The resulting negative mean applies also when $l$ is not dyadic. No arithmetic constraint on $l$ occurs in the two-path comparison, which uses consecutive slabs of equal height.

Now choose a smaller fixed $\eta'>0$ and take the first dyadic $u\leq l$ with $A_u\geq\eta' A_l$, so that $A_u\leq4\eta' A_l$. Take $\eta'$ sufficiently small for $2 A_u\leq b_l/2$. In particular $u<l$. By (DK3), $w_u\geq c(\eta')w_m$. Set $h=l-u$. Prepend $u$ independent rows to the slab of height $h$ as in (DG18). For each interval $J$ of length at most $w_u$ this gives
$$
 \mathbb E\max_{x\in J} U_x^h\leq -b_l+2 A_u\leq -c A_m .
$$
The negative part of this maximum has second norm at most $C A_m$ by comparison with one start, (AT5), and (MV25). Thus (DK4) holds by Cauchy–Schwarz at threshold $-c A_m/2$ and sufficiently small $\delta$.

**Step 2. Runs inside a tube, author proof under (DK1).** We prove that for each fixed $F>0$, the inequalities
$$
 n\geq m,\qquad A_n\leq F A_m
 \tag{DK5}
$$
force $n/m$ to be bounded by a constant depending on $F$ and the fixed parameters. Suppose to the contrary $n/m\to\infty$ on a sequence satisfying (DK5). Then $m\to\infty$ by (DK3), and $w_n\leq C(F)w_m$. Choose a sufficiently large fixed $R$. With probability at least $3/4$ the ordinary maximizing path for $U_0^n$ has score at least $-R A_n$ and stays inside
$$
 \mathcal T=\{(x,r):0\leq r<n,\ |x-r j_n/n|\leq R w_n\}.
 \tag{DK6}
$$
To see this use (AT5) to restrict first to scores at least $-R_0 A_n$, then use the intermediate displacement bound of (BX3) at height $n$ with $R$ large depending on $R_0$, and increase $R$ also above $R_0$.

Consider a slab of $h$ rows within $[0,n)$ with the height from Step 1. For its starting row the interval of columns in $\mathcal T$ is covered by a bounded number of intervals of size at most $\delta w_m$ by (DK5), with the bound allowed to depend on $F,R$. By (DK4) and positive association for decreasing events, the probability that *all* of these starts have ordinary score at most $-\zeta A_m$ in the slab is at least $p_1>0$. Indeed the maxima are increasing functions of the independent weights and the bound applies to every deterministic translate. One may exhaust finite sets of candidate endpoints for Harris's inequality. The event itself uses only this slab.

Fix a large integer $B$, independent of $m,n$. Divide the first $\lfloor n/(Bh)\rfloor Bh$ rows into disjoint sets of $B$ consecutive such slabs. Call a set marked when the event just obtained holds on all its $B$ slabs. The events for different sets are independent and each has probability at least $p_1^B$. If $N$ is the number of marked sets, then $\mathbb E N\to\infty$ for fixed $B$ since $h\leq m$. Also $\mathbb P(N<\mathbb E N/2)\to0$ by the bound $\operatorname{Var}N\leq\mathbb E N$.


For each candidate set of $B$ slabs let $P$ be the ordinary maximum from zero through the rows before the set, and let $Q$ be the largest ordinary maximum over the starts in the tube on the first row after the set, continuing through the remaining rows. Use value zero for an empty prefix or suffix. They are independent of this set's mark. Uniformly over candidate sets,
$$
 \mathbb P\{P+Q>z A_n\}\leq C(R)e^{-c z}\qquad(z>0).
$$
This follows from the all-height (BX3) with reference height $n$, translated to the first row for each maximum, restricting to paths through the relevant number of rows. The suffix interval needs at most $C(R)$ starting intervals of length $w_n$. Each actual prefix or suffix of a path in (DK6) is bounded above by the corresponding maximum.

Choose $B$ large depending on $F,R,\zeta$ so that $B\zeta/F-R>0$ and
$$
 \mathbb P\{P+Q\geq(B\zeta/F-R) A_n\}\leq1/16.
$$
On the high probability event of (DK6) including the score bound, every marked set must have this exterior sum. Indeed the score inside that set is at most $-B\zeta A_m\leq-(B\zeta/F) A_n$ and scores concatenate exactly on first entrances. But by independence at each deterministic candidate set the expected number of marked sets with this exterior sum is at most $\mathbb E N/16$. By Markov the probability that this latter number reaches $\mathbb E N/2$ is at most $1/8$. Together with the lower bound on $N$ this contradicts probability at least $3/4$ for (DK6) and the score condition. This proves the boundedness of $n/m$ under (DK5).

**Step 3. Iteration, author proof under (DK1).** Use Step 2 with $F=2$. There is an integer $K>1$ such that $A_{K m}\geq 2 A_m$ at every height $m$. For $K^j m\leq n<K^{j+1}m$ iterate this estimate and apply (MV25) to get $A_n\geq c 2^j A_m$. Use (DK3) to convert this lower bound into (DK2) with $\beta\epsilon=\log_K 2$, decreasing the exponent if needed.


## A lower tail simultaneously at all starts in an interval

**Corollary 22. Author proof under (DK1), pending check.** For any fixed $R,F>0$ there is $p=p(R,F)>0$ such that for every sufficiently large $m$ and every deterministic interval $J$ of at most $R w_m$ consecutive columns,
$$
 \mathbb P\left\{\max_{x\in J} U_x^m\leq-F A_m\right\}\geq p.
 \tag{DK7}
$$

**Proof.** Translate the interval to start at zero. There is a fixed $R'$ sufficiently large that with probability at least $1/2$ every path from those starts through $m$ rows leaving the tube
$$
 \{(x,r):0\leq r<m,\ |x-rj_m/m|\leq R' w_m\}
$$
has score at most $-F A_m$. Indeed use the intermediate version of (BX3) at $m$ on at most $C(R)$ subintervals. Every path leaving the displayed tube has a transverse deviation of at least $(R'-R-1)w_m$ from the center chosen for its subinterval. Choose $R'$ large using the exponential tail. This event is decreasing in all weights, since the family of paths leaving the deterministic tube is fixed.

Choose a large fixed integer $K$ and put $s=\lfloor m/K\rfloor$. Use (DK4) at height $s$ with a slab length $h\leq s$. Partition the first $q h$ rows, $q=\lfloor m/h\rfloor$, into equal slabs of height $h$. Within the tube each starting row has a deterministic interval of possible columns, covered by at most $C(K,R')$ intervals of size $\delta w_s$ rounded down. Indeed $w_s\to\infty$ and $w_m\leq C(K)w_s$ by (DK3) and [the upper growth estimate (DJ2)](energy.md). Also $A_h\geq c A_s$: at one start (DK4) implies $D_h\geq p_*\zeta A_s$. By (DK2) this gives $h\geq c s$, hence $q\leq C K$.

The event that every path beginning at a tube site on the first row of each full slab scores at most $-\zeta A_s$ through that slab has probability at least $p_*^{C(K,R')q}$ by (DK4) and Harris's inequality. No restriction on the paths inside each slab is needed here. For the remaining fewer than $h$ rows, all starts in the tube have ordinary maximum at most $C(R') A_m$ with probability at least $1/2$ by (BX3) translated to the start of these rows, using reference height $m$. For an empty remainder use the certain event. These are also decreasing events. Intersect them with each other and with the first event of this proof, retaining probability at least $p_*^{C(K,R')q}/4$. Every path confined to the tube then has score at most
$$
 -q \zeta A_s+C(R') A_m\leq
 \big(-c K^{1-\beta(1-\eta')}+C(R')\big) A_m
$$
by (DJ2), since $q\geq K$. Fix $K$ sufficiently large for the right side to be at most $-F A_m$. The paths leaving the tube already satisfy the same bound, proving (DK7).

In particular $\operatorname{Var} U_0^m\asymp A_m^2$ under (DK1). The upper bound follows from the two tails of (BX3) and (AT5). For the lower bound use (DK7) at $F=2$ and $\mathbb E U_0^m\geq-A_m$. Another direct consequence is $\operatorname{Var} R_0^m(j)\asymp_C A_m^2$ whenever $a_m(j)\leq C A_m$: the upper tail follows by domination by $U_0^m$, the lower by (AT5) using the first absolute moment at most $(2+C) A_m$, and the variance lower bound uses (DK7) at $F=C+1$.

