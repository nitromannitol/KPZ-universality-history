# A nonrandom fluctuation estimate inside almost affine intervals

Let the vertex weights on $\mathbb Z^2$ be i.i.d. uniform on $[0,1]$. Use $L$ omitting the last weight, $g$ for the shape, $f(t)=g(t,1-t)$ and $G(r)=g(r,1)$. Use the deterministic point-to-point Busemann limits $B^a$ and labels $a=f'(t)$ of [the direction report](REPORT.md). Write $\mu_i(a)=\mathbb E B^a(0,e_i)$. Every direction with this label gives the same cocycle almost surely for each fixed choice. Define
$$
 \Delta_a(r)=\mu_1(a)r+\mu_2(a)-G(r),\qquad
 S_k^a=B^a(0,ke_1)-k\mu_1(a)\,.
$$
All logarithms are natural.

**Theorem 8. Author proof pending check.** Fix $0<d<D<\infty$ and $0<\epsilon<1/2$. For any slope label $a$, any $r\in[d,D]$, $0<h\leq\min(1,d/2)$ and $b_0\geq0$ satisfying
$$
 \Delta_a(u)\leq b_0\qquad(r-h\leq u\leq r+h), \tag{DF1}
$$
we have, uniformly for all sufficiently large integers $n$ with $h\geq1/\log n$,
$$
 0\leq nG(r)-\mathbb E L(0,(\lfloor rn\rfloor,n))
  \leq C\left(\frac{\sqrt n}{(\log n)^{1/2-\epsilon}}
                    +\frac{n b_0}{(\log n)^2}\right). \tag{DF2}
$$
The constant and lower threshold depend only on $d,D,\epsilon$. In particular on any closed interval strictly inside a nontrivial affine interval of $G$ the ordinary bias is $o(\sqrt n)$ uniformly.

**Corollary 9. Author proof pending check.** If the supporting line of $f$ with label $a$ contains a nontrivial interval, then for each $0<\epsilon<1/2$ there is $C_{a,\epsilon}<\infty$ such that
$$
 \mathbb E|S_n^a|\leq
 C_{a,\epsilon}\frac{\sqrt n}{(\log(2n))^{1/2-\epsilon}}
 \qquad(n\geq1). \tag{DF3}
$$
Thus the normalized process cannot have a nondegenerate Brownian limit at such a label. These labels are excluded from the target. We give a consequence for the permitted directions below.

The proof uses the ordinary bounds [01, (M3)](../../results/01-moments/proof.md) and a moment version of the Walsh estimate [the sign report, (SG4)](../sign/REPORT.md). The upper bound on the bias comes from splitting a twice-long path at a horizontal row, rounding the midpoint and appending two independent connections to rounded target columns. Convexity of the negative mean at fixed row controls the two new means simultaneously. Only polylogarithmically many targets are needed in the resulting comparison.

## Proof of Theorem 8

**Step 1. Moment bounds for fixed targets, author proof.** Set
$$
 W_n(j)=L(0,(j,n-1))+\omega_{(j,n-1)},\qquad
 M_n(j)=\mathbb E W_n(j)
 \quad(n\geq1,\ j\geq0).
$$
The algebra below uses the convention of including both endpoints. This convention allows concatenation on disjoint slabs, with a vertical edge supplied between consecutive slabs. The sequence $M_n(j)$ is nondecreasing and concave in $j$. Indeed extend horizontally for monotonicity. For $j\geq1$ use optimal paths from zero to $(j+1,n-1)$ and from $(1,0)$ to $(j,n-1)$. They meet, so exchanging tails and taking expectations gives $2M_n(j)\geq M_n(j-1)+M_n(j+1)$. By reflection the same holds as a function of $n-1$. In particular for positive $j$,
$$
 M_n(j+1)-M_n(j)\leq (M_n(j)-M_n(0))/j\leq(n+j)/j\,. \tag{DF4}
$$

For each fixed integer $p\geq1$ and fixed $c_0,C_0>0$ we claim, uniformly for all sufficiently large integers $n$ and
$c_0 n/(\log n)^3\leq j\leq C_0 n$, that
$$
 \mathbb E |W_n(j)-M_n(j)|^{2p}\leq C_p(n/\log n)^p\,. \tag{DF5}
$$
Here $C_p$ also depends on $c_0,C_0$.

Write $W_s$ temporarily for the translate of $W_n(j)$ by $(s,-s)$ and put $X_s=W_s-M_n(j)$. Set $m=\lfloor n^{1/8}\rfloor$ and average over $s=0,\ldots,m-1$. For these $s$,
$$
 \mathbb E|X_s-X_0|\leq C s\log^3 n\,.
$$
Indeed the maximum from $(0,-s)$ to $(j+s,n-1)$ including both endpoints dominates both translates by nonnegativity. Its mean exceeds their common mean by at most $C s\log^3 n$ by (DF4) and its reflected version on the given range. Each $W_s$ has concentration at scale $C\sqrt n$ by bounded differences on the independent antidiagonal levels as in (M3). Thus with $Y=m^{-1}\sum_{s=0}^{m-1}X_s^p$,
$$
 \mathbb E|Y-X_0^p|^2
 \leq C_p(\sqrt{n\log n})^{2p-1}m\log^3 n+1=o((n/\log n)^p).
 \tag{DF6}
$$
For this inequality average the squared differences. On $|X_s|+|X_0|\leq C_p'\sqrt{n\log n}$ bound each by $C_p(\sqrt{n\log n})^{2p-1}|X_s-X_0|$. On the complement use the deterministic $O_p(n^{2p})$ bound and choose $C_p'$ sufficiently large.

Represent each weight by independent fair binary digits. For a site $z$ and digit $q\geq1$ write $D_i$ for half the difference with that bit flipped, where $i=(z,q)$. We claim
$$
 \begin{aligned}
 A&=\sum_i\|D_i Y\|_2^2\leq C_p n(1+\mathbb E |X_0|^{2p-2})=:A_0,\\
 B&=\sum_i\|D_i Y\|_1^2\leq (2/m)A_0\,.
 \end{aligned}\tag{DF7}
$$
For fixed $s$, write $\pi_s$ for its maximizing path. In the field with digit $i$ forced to one use superscript $+$. A change requires $z\in\pi_s^+$ and changes the maximum by at most $2^{-q}$. Thus
$$
 |D_i X_s^p|^2\leq C_p 4^{-q}(1+|X_s^+|^{2p-2})
                        \mathbf1_{\{z\in\pi_s^+\}}\,.
$$
For each $i$ the field with that digit forced to one has density bounded by two. After expectation, replace it by the original field with this factor. Summing over sites costs exactly the deterministic path length $n+j$ inside the expectation, and summing over $q$ is geometric. This proves the bound $A_0$ also for $\sum_i m^{-1}\sum_s\|D_i X_s^p\|_2^2$. For fixed $i$, the mean probability over $s$ of $z\in\pi_s^+$ is at most $2/m$. Indeed remove the forced bit at cost two and translate the sites while fixing the original starting point. All the resulting sites are distinct on a single level, of which at most one belongs to the path. Cauchy–Schwarz over the joint law of the field and uniform $s$ now bounds $\|D_i Y\|_1^2$ by $2/m$ times the corresponding average second moment. This proves (DF7).

Inequality (SG4) applies to this function of countably many bits. With $k=\lfloor \log n/(32\log 3)\rfloor$ it gives
$$
 \operatorname{Var}Y\leq A/k+3^k\sqrt{AB}\leq C A_0/\log n.
$$
For $p=1$ the mean of $Y$ vanishes, which with (DF6) gives (DF5). For $p\geq2$ use induction at $p-1$ in the bound for $A_0$. Also
$$
 |\mathbb E Y|^2=|\mathbb E X_0^p|^2
 \leq(\mathbb E |X_0|^{2p-2})^{p/(p-1)}\leq C_p(n/\log n)^p\,.
$$
Together with (DF6) this completes the induction.

**Step 2. Two independent connections at a midpoint, author proof.** Fix the parameters of (DF1), including $r$. Let
$$
 e_n=nG(r)-M_n(\lfloor rn\rfloor).
$$
This is nonnegative since a path counted by $W_n$ reaches row $n$ by an extra vertical step, so its reward is at most $L(0,(\lfloor rn\rfloor,n))$. Use (M3) and monotonicity of $g$. Also $e_n\leq C\sqrt{n\log(2n)}$ by (M3) at $(\lfloor rn\rfloor,n-1)$ and local Lipschitz continuity of $g$ in the interior for the bounded changes of the arguments.

For large $n$ with $h\geq1/\log n$, set
$$
 l=\lceil n/(\log n)^3\rceil,\quad m=n-l,\quad
 j=\lfloor r m\rfloor,\quad c=\lfloor r n\rfloor-j,\quad b=\lfloor h l/4\rfloor\,.
$$
Then $b\geq1$ and $|c-r l|\leq1$. Use two independent slabs of $m$ rows. Denote their ordinary rewards by $W_m^1,W_m^2$. Splitting a path at the vertical step from row $m-1$ to row $m$ and rotating the second slab by half a turn gives
$$
 M_{2m}(2j)=
 \mathbb E\max_{0\leq k\leq2j}\{W_m^1(k)+W_m^2(2j-k)\}\,.
 \tag{DF8}
$$
More explicitly, in the original second slab the path starts at $(k,m)$ and ends at $(2j,2m-1)$. Reflection of all vertices through the midpoint of $(0,m)$ and $(2j,2m-1)$ followed by translation down $m$ rows reverses each such path to one from zero with horizontal displacement $2j-k$. Both endpoints are counted.

Let $k$ attain the maximum and put $k'=b\lfloor k/b\rfloor$. Independently append $l$ rows to each slab, producing two fields of height $n$. Call their ordinary rewards $W_n^1,W_n^2$. In slab one continue the chosen path by a vertical step and then an optimizing path through these fresh rows of displacement $c+k'-k$. In slab two use displacement $c+k-k'$. Both are nonnegative integers whose ratios to $l$ lie in $[r-h,r+h]$ by the choice of $b$ for all large $n$. Conditional on the initial slabs the two appended rewards have means $M_l(c+k'-k)$ and $M_l(c+k-k')$.

For each used displacement $u$ we have
$$
 M_l(u)\geq lG(u/l)-C\sqrt{l\log(2l)}
$$
by the same argument as for the upper bound on $e_n$. Since (DF1) controls the two deficits and their displacements add to $2c$, the sum of their means is at least
$$
 2lG(r)-2l b_0-C\sqrt{l\log(2l)}-2|\mu_1(a)|\,.
$$
The last term is at most $C(1+b_0)$ since $\mu_1(a)\geq0$, $\mu_2(a)\geq0$ and $r\mu_1(a)+\mu_2(a)\leq G(r)+b_0$. We absorb it into the other errors below.

The two extended paths now end at displacements $k'+c$ and $2j-k'+c$ respectively. These belong to $[c_0 n/(\log n)^3,C_0 n]$ for fixed constants depending only on $d,D$, and there are at most $C(\log n)^4$ candidate pairs, since $b\geq c_0 n/(\log n)^4$ after decreasing $c_0$. By concavity,
$$
 M_n(k'+c)+M_n(2j-k'+c)\leq 2M_n(\lfloor rn\rfloor).
$$
Choose an integer $p$ with $4/(2p)\leq\epsilon$. The expected maximum of the absolute centered values of the two extended ordinary rewards over all candidate displacements is at most
$$
 C(\log n)^{4/(2p)}\sqrt{n/\log n}
 \leq C\sqrt n/(\log n)^{1/2-\epsilon}
$$
by (DF5), summing their $2p$-th moments. This calculation is unconditional on the first slabs. It bounds the expected error for the random pair even though both maximizing displacements depend on the original fields.

Each extended path is bounded above by the corresponding extended ordinary maximum. Comparing with (DF8), using the conditional lower bound for the two appended pieces, gives
$$
 M_{2m}(2j)+2lG(r)\leq 2M_n(\lfloor rn\rfloor)
       +C\left(\frac{\sqrt n}{(\log n)^{1/2-\epsilon}}+l b_0\right).
$$
By (DF4), replacing $2j$ by $\lfloor 2m r\rfloor$ costs a bounded error. It follows that
$$
 e_n\leq \frac12 e_{2m}
       +C\left(\frac{\sqrt n}{(\log n)^{1/2-\epsilon}}
                       +\frac{n b_0}{(\log n)^3}\right). \tag{DF9}
$$

**Step 3. Iteration, author proof.** Start at $n_0=n$ and take $n_{i+1}=2(n_i-\lceil n_i/(\log n_i)^3\rceil)$. Then $3n_i/2\leq n_{i+1}\leq2n_i$ for all large $n$. The same $r,h,b_0$ remain admissible. The error terms in (DF9), summed with weights $2^{-i}$, are bounded by
$$
 C\frac{\sqrt n}{(\log n)^{1/2-\epsilon}}\sum_{i\geq0}2^{-i/2}
 + C n b_0 \sum_{i\geq0}(\log n+i\log(3/2))^{-3}
 \leq C'\left(\frac{\sqrt n}{(\log n)^{1/2-\epsilon}}
                  +\frac{n b_0}{(\log n)^2}\right).
$$
The remaining term $2^{-i}e_{n_i}$ tends to zero by the initial bound on $e_n$. This proves (DF2), since $L(0,(\lfloor rn\rfloor,n))\geq W_n(\lfloor rn\rfloor)$.

## Proof of Corollary 9

**Step 4. Two target columns, author proof.** A nontrivial affine piece for $f$ with label $a$ gives a nontrivial interval of positive $r$ on which $\Delta_a(r)=0$ by homogeneity, using $r=t/(1-t)$. Choose $r_0>0$ and $w>0$ with $[r_0-w,r_0+2w]$ contained in that interval. For $n$ large put $m=\lceil n/w\rceil$, $r_1=r_0+n/m$ and
$$
 y_i=(\lfloor r_i m\rfloor,m),\qquad i=0,1\,.
$$
Then $y_1-y_0=ne_1$ and both ratios $r_i$ satisfy (DF1) with $b_0=0$, a common fixed positive $h$ and compact displacement bounds. The preceding estimate on $e_m$ and (DF5) at $p=1$ give
$$
 \mathbb E|W_m(\lfloor r_i m\rfloor)-\mu(a)\cdot y_i|
       \leq C\sqrt m/(\log m)^{1/2-\epsilon}
$$
since $\mu(a)\cdot y_i=mG(r_i)+O(1)$. By domination $B^a(0,y_i)\geq W_m(\lfloor r_i m\rfloor)$ and by stationarity $\mathbb E B^a(0,y_i)=\mu(a)\cdot y_i$. The negative part of its centered value therefore has mean bounded by this same expression, and so does the positive part. Subtract at the two target sites and use stationarity and additivity to obtain (DF3), enlarging the constant at bounded lengths.


## A consequence for the primary goal

**Corollary 10. Author proof of a disjunction.** At least one of the following statements holds for the uniform law.

1. There is a deterministic interior direction outside every closed nontrivial affine interval of $f$ at which either $\limsup_n v_a(n)/n=\infty$ or the centered sums divided by $\sqrt n$ tend to zero in probability along some subsequence. Here $v_a(n)=\mathbb E(S_n^a)^2$.
2. There is a dense open set $U$ of slope labels such that no label in $U$ supports a nontrivial affine interval. For every compact subinterval $I\subset U$ there are $c,C>0$ such that
$$
 c\sqrt n\leq\mathbb E|S_n^a|\leq \sqrt{v_a(n)}\leq C\sqrt n
   \qquad(a\in I,\ n\geq1). \tag{DF10}
$$
Moreover for each $\delta>0$ there are $h_0,C_\delta>0$ with
$$
 f(t)+a h-f(t+h)
 \ \geq\ \exp(-C_\delta |h|^{-1-\delta})
 \qquad(a=f'(t)\in I,\ 0<|h|\leq h_0). \tag{DF11}
$$

In particular if flat labels are dense on any open interval of labels then the first alternative holds. That alternative would give a negative answer in the sense of [the primary addendum](../../inputs/notes/2026-12-07-supervisor-addendum-primary-goal.md). No such density, and no choice between the alternatives, is asserted.

**Step 5. Baire argument, author proof.** Suppose the first alternative fails. For each strict label $a$ (one with a singleton contact) the bounds in (DF10) hold with constants depending on $a$. Indeed the upper bounds follow directly and failure of the lower bound would give the specified subsequence by Markov. Here the finite-length values are positive by the independent additive uniform weight at the origin. The quantities $v_a(n)$ and $\mathbb E|S_n^a|$ are continuous in $a$ for each fixed $n$ by monotone coupling and the uniform moments on compacts, as detailed in [the moments report, Corollary 3](../moments/contact.md). Thus the sets of labels with (DF10) holding at $c=1/j,C=j$ are closed for each positive integer $j$. Their union contains all strict labels. The others are at most countably many since the interiors of the affine intervals are disjoint. By the Baire category theorem the union $U$ of the interiors of these closed sets is dense. No flat label belongs to any of these closed sets by (DF3). A finite subcover on each compact subinterval now gives (DF10).

**Step 6. Quantitative estimate, author proof under (DF10).** The ratios $r=t/(1-t)$ with $a=f'(t)\in I$ lie in a compact positive interval since $f'$ is continuous, unbounded at either end with opposite signs, and nonincreasing. Choose $d,D$ to leave a margin on either side of this interval. For sufficiently small $w>0$ and either sign $\sigma=\pm1$, set $b_0=\Delta_a(r+\sigma w)$. Convexity gives $\Delta_a\leq b_0$ on the interval between $r$ and $r+\sigma w$ since $\Delta_a(r)=0$. Apply (DF1)–(DF2) at $r_i=r+\sigma i w/3$ for $i=1,2$, using $h=w/6$, and set
$$
 n=\lceil\exp(w^{-1-\delta})\rceil,\qquad
 k=|\lfloor r_1 n\rfloor-\lfloor r_2 n\rfloor|\geq n w/4\,.
$$
Here $h\geq1/\log n$ for all sufficiently small $w$. The argument of Step 4 with the bound on $e_n$, now retaining an additional $n b_0$ for each target due to the possible positive tangent deficit, yields
$$
 c\sqrt{n w}\leq \mathbb E|S_k^a|\leq
 C_\epsilon\left(\sqrt n\,(\log n)^{-1/2+\epsilon}+n b_0\right)
$$
by (DF10), with constants independent of $a,w,\sigma$. Fix $0<\epsilon<\delta/(2(1+\delta))$. The first term on the right is $o(\sqrt{n w})$. Hence $b_0\geq c'\sqrt{w/n}\geq\exp(-C_\delta w^{-1-\delta})$. The tangent deficit for $f$ at $u$ equals $(1-u)\Delta_a(u/(1-u))$. The coordinate change has derivative bounded away from zero and infinity on the compact interval in use. Decrease $h_0$ and enlarge $C_\delta$ to obtain (DF11).

## Scope

This gives a necessary local regularity property if no negative direction exists. It leaves open linear variance, the same-field covariance sign and the functional limit at every strict label.

