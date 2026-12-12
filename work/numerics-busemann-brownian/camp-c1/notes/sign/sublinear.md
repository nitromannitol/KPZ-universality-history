# Sublinear growth of the ordinary costs across scales

Take independent uniform $[0,1]$ weights and the direction $t$ satisfying [15, (AT1)](../../results/15-all-lengths/proof.md). Use $\mu=\nabla g(t,1-t)$, the reward $R_{m,x}(j)$ of [the ordinary mean](mean.md) with $j$ denoting displacement from column $x$, and the maximum $U_{m,x}$ of that reward. Write
$$
 U_m=U_{m,0},\qquad D_m=\mathbb E|U_m|,\qquad
 a_m(j)=-\mathbb E R_{m,0}(j),\qquad e_m=\min_{j\geq0} a_m(j),
 \qquad C_m=\max_{1\leq h\leq m}(e_h+D_h).
$$
Take $j_m$ the least minimizing displacement and let $w_m$ be the number of displacements with $a_m(j)\leq 2C_m$.

**Theorem 1.** Proved at author level, pending check. There are $0<\epsilon<1$ and $C<\infty$ depending only on the law and direction, including the contact coefficient, such that for every pair of integers $1\leq m\leq n$,
$$
 C_n\leq C(n/m)^{1-\epsilon} C_m .
\tag{SU1}
$$

We use the estimate for paths at every height [in (AB4)](../nondegeneracy/boxes.md) and the argument grouping consecutive slabs [in Step 4 of the profile maximum comparison](../nondegeneracy/equivalence.md). Their inputs are stated there. We also use the ordinary mean costs, crossing and lower tails in [15, (AT3)–(AT6) and (AT28)](../../results/15-all-lengths/proof.md). The argument below is independent of the conclusion (ME1).

A failure of (SU1) would allow intervals of arbitrarily many doublings with nearly linear growth of a subadditive cost. The expected negative part and the least mean cost must separately grow nearly linearly there. The negative part of a long score is bounded above by a sum of independent shorter negative parts. Equality at the level of expectations would force concentration near a constant. A short preceding slab then proves the same upper bound for the maximum over a whole interval of starts. If the constant were zero, two crossing paths would give a low mean cost to a deterministic column. If it were negative, grouping enough slabs would contradict the shape.

## Proof

**Step 1. Nearly linear intervals, proved under the contrary assumption.** Define
$$
 q_h=\mathbb E U_h^-,\qquad B_h=e_h+q_h,\qquad
 M_h=\max_{1\leq l\leq h} B_l .
$$
Concatenating minimizing displacements shows that $e_h$ is subadditive in $h$. Concatenating ordinary maximizing paths gives this property for $q_h$, since the negative part of a sum is at most the sum of the negative parts. Thus $B_h$ and $M_h$ are subadditive as well. For $M_{h+k}$, split a maximizing height above $h$ at height $h$. The elementary bounds $q_h\leq D_h\leq2q_h$ use $\mathbb E U_h\leq0$. Therefore
$$
 M_h\leq C_h\leq2M_h .
$$
It suffices that for some integer $K\geq2$ there be a number $\lambda\in(1,K)$ with $M_{Km}\leq\lambda M_m$ for every integer $m\geq1$. Indeed iterate up to the least $i\geq0$ with $K^i m\geq n$, giving (SU1) with $1-\epsilon=\log\lambda/\log K$.

Suppose this fails. For each positive integer $i$ take $k_i=2^{2i}$ and an integer $m_i\geq1$ with
$$
 M_{k_i m_i}\geq(1-o(1)) k_i M_{m_i}
$$
as $i\to\infty$, possible since $M_{k_i m}\leq k_i M_m$. Set $n=2^i m_i$ and $A=2^i M_{m_i}$, suppressing $i$. In particular $A\to\infty$ by the independent additive initial weight, which gives $D_h\geq1/4$. For every fixed positive dyadic rational $r$,
$$
 B_{rn}/A\longrightarrow r,\qquad M_{rn}/A\longrightarrow r .
\tag{SU2}
$$
For large $i$ the ratio $rn/m_i$ is an integer. Subadditivity gives the upper bound $M_{rn}\leq r A$. A maximizing height $l$ for $M_{k_i m_i}$ has $l/(k_i m_i)\to1$ since $B_l\leq\lceil l/m_i\rceil M_{m_i}$. Write $l=u rn+v$ with $0\leq v<rn$. Then $M_{k_i m_i}\leq u B_{rn}+r A$ and $u\leq 2^i/r$, giving (SU2).

On a subsequence let $q_n/A\to q\in[0,1]$. Then for all fixed positive dyadic rationals $r$,
$$
 q_{rn}/A\longrightarrow rq,\qquad e_{rn}/A\longrightarrow r(1-q).
\tag{SU3}
$$
Indeed for each fixed integer $k\geq1$ the difference $k B_{rn}-B_{krn}$ is $o(A)$ by (SU2), and the differences for $q$ and $e$ separately are nonnegative. First apply this at $r=2^{-a}$ and $k=2^a$ for integers $a\geq0$, then use arbitrary integer multiples.

**Step 2. Concentration at one start, proved under (SU2)–(SU3).** For every fixed positive dyadic rational $r$,
$$
 U_{rn}/A\longrightarrow -r q\quad\text{in probability}.
\tag{SU4}
$$
For a fixed power of two $L$, concatenate $L$ ordinary maximizing paths over $rn/L$ rows each. Let $Z$ be the sum of the negative parts of their rewards, so $Z\geq U_{rn}^-$. By (SU3) the expectations of $Z/A$ and $U_{rn}^-/A$ both tend to $rq$. Independence gives
$$
 \operatorname{Var}(Z/A)\leq C L (D_{rn/L}/A)^2\leq C' r^2/L
$$
for all sufficiently large $i$, using the lower tail [15, (AT5)](../../results/15-all-lengths/proof.md) and $D_{rn/L}\leq2M_{rn/L}$. First let $i\to\infty$, then $L\to\infty$. The nonnegative difference $(Z-U_{rn}^-)/A$ has vanishing mean for each $L$, so $U_{rn}^-/A\to rq$ in first norm. If $q>0$ this implies (SU4). If $q=0$ use $D_{rn}\leq2q_{rn}$.

**Step 3. The maximum over an interval of starts, proved under (SU2)–(SU3).** For every fixed $L\geq1$,
$$
 A^{-1}\max_{|x|\leq L w_n} U_{n,x}\longrightarrow -q\quad\text{in probability}.
\tag{SU5}
$$
The lower bound in probability follows by using $x=0$. For an upper bound fix $\delta>0$ and take $h=n/2^a$ with $a$ a sufficiently large fixed integer. Write $\tau=2^{-a}$. By convexity of $a_h$ the interval defining $w_h$ consists of $w_h$ consecutive displacements. By [the comparison on doubling, (IN4)](intrinsic.md) there is a constant $C(a)$ such that $w_n\leq C(a) w_h$. Indeed $C_{2l}\leq4 C_l$ by the subadditivity comparison of Step 1, so one can use the width parameters $C_l,C_{2l}$ in (IN4) at every doubling.

For an interval $I$ of at most $w_h$ consecutive starts choose $x_*$ maximizing $U_{n,x}$ there. Prepend an independent slab of height $h$ from a deterministic start reaching every column of $I$ at mean cost at most $2 C_h$. The optimal score to $x_*$ in that extra slab has conditional expected negative part at most $2 C_h+D_h\leq6\tau A$ given the original slab, since its positive part is bounded by the ordinary maximum. The last inequality holds for large $i$ by $M_h\leq\tau A$. Choose $a$ so that $6\tau<\delta/4$. With conditional probability at least $1/2$ the extra score is at least $-\delta A/2$. Concatenation gives
$$
 \mathbb P\left(\max_{x\in I} U_{n,x}>(-q+\delta)A\right)
 \leq2\mathbb P\left(U_{n+h}>(-q+\delta/2)A\right)\longrightarrow0
$$
by (SU4) with $r=1+\tau$. A fixed number of such intervals covers the required starts, proving (SU5).

**Step 4. Excluding zero, proved under (SU2)–(SU3).** Suppose $q=0$. Take an integer median $y$ of $J_n$, the ordinary maximizing displacement at height $n$. For a fixed $C_1$ sufficiently large, with probability at least $3/4$ one has $|J_n-j_n|\leq C_1 w_n$. Indeed $D_n\leq C_n$ gives $U_n\geq-8C_n$ with error at most $1/8$, and [the displacement bound (IN3)](intrinsic.md) applies with parameter $C_n$. Consequently each side of $y$, including $y$, has probability at least $1/4$ of containing $J_n$ in that window. For fixed $\delta>0$ and large $i$, the probability that some endpoint on that side in the window is reachable with reward at least $-\delta A$ is at least $1/8$ by (SU4).

Use the right event directly and the left event reversed around the terminal column $y$ and row $n-1$, as in [the crossing bound (IN12)](intrinsic.md). Both are increasing in the same slab and each has probability at least $1/8$. Thus with probability at least $1/64$ there are paths of these rewards from zero to a column $k\geq y$ and from $z=y-l\geq0$ to $y$, where $k,l$ are in the window. The second start is at most $2 C_1 w_n$. Exchange tails at an intersection. This gives
$$
 \mathbb P\left(R_{n,0}(y)+\max_{0\leq z\leq2 C_1 w_n} U_{n,z}
                        \geq-2\delta A\right)\geq1/64.
$$
By (SU5) this implies $\mathbb P(R_{n,0}(y)\geq-3\delta A)\geq1/128$ for all large $i$. The cost bound from log-concavity [15, (AT28)](../../results/15-all-lengths/proof.md) gives $e_n\leq C(\delta A+D_n)$ with a constant independent of $\delta$. As $D_n/A\to0$, sending $\delta$ to zero contradicts (SU3).

**Step 5. Excluding a strictly negative limit, proved under (SU2)–(SU3).** Now $q>0$. We give the grouping argument of [the profile maximum proof, Step 4](../nondegeneracy/equivalence.md) using (SU5). For a fixed integer $k\geq1$, partition the row at height $rn$ into cells of width $w_n$, with left endpoints $r j_n+s w_n$ for integers $s$. Let $Y^{(r)}_{s,t}$ be the largest reward divided by $A$ over paths in slab $r$ from cell $s$ to cell $t$ of the next partition, taking $-\infty$ for an empty family. The arrays in distinct slabs are independent. The exponential path estimate [in (AB4)](../nondegeneracy/boxes.md) applies with $C_n$ between $A/2$ and $2A$ for all large $i$ by (SU2). Thus there are fixed $\lambda,a>0$ such that
$$
 \mathbb E e^{2\lambda Y^{(r)}_{s,t}}\leq C e^{-a|t-s|}.
\tag{SU6}
$$
Indeed the final vertex has displacement relative to the slope $j_n/n$ from the starting cell boundary of at least $(|t-s|-1)w_n-j_n/n$ in absolute value, and $j_n/n$ is bounded. Also for fixed $s,r$ and every $\delta>0$ we have $\mathbb P(\sup_t Y^{(r)}_{s,t}>-q+\delta)\to0$ by (SU5) and translation.

Let $Z_{k,t}$ be the supremum of $\sum_{r=0}^{k-1}Y^{(r)}_{s_r,s_{r+1}}$ over intermediate cells with $s_0=0$ and $s_k=t$. By summing over cell sequences and using (SU6),
$$
 \sum_t e^{a|t|/2}\mathbb E e^{2\lambda Z_{k,t}}\leq C_2^k .
\tag{SU7}
$$
The same calculation bounds by $C_2^k e^{-aD/2}$ the expected sum of exponentials at $2\lambda$ over all lists of total jump length $\sum_r |s_{r+1}-s_r|>D$. For fixed $k$ we can first restrict to the finitely many other lists, on which all scores are at most $-q+\delta$ with probability tending to one. Letting $D\to\infty$ and using uniform integrability from (SU7) yields
$$
 \limsup_i\mathbb E e^{\lambda Z_{k,t}}\leq e^{-\lambda k q}
$$
for each fixed $k,t$. Cauchy–Schwarz and (SU7) bound the sum of these expectations over $|t|>L k$ by $C C_2^{k/2} e^{-aLk/4}$. Choose $L$ large enough that this decays exponentially in $k$. The other $2\lfloor L k\rfloor+1$ terms have total limit superior at most $(2\lfloor L k\rfloor+1)e^{-\lambda k q}$. Choose $k$ sufficiently large, then $i$ sufficiently large, giving
$$
 \theta=\sum_t \mathbb E e^{\lambda Z_{k,t}}<1.
$$
For these fixed $k,n$ take $l$ independent groups of $k$ slabs each. Every path from zero over all the slabs supplies a sequence of cells. Its score divided by $A$ is at most the sum of the group suprema along this sequence. Independence between groups, horizontal translation and summation over the $l$ cell choices at the group boundaries give $\mathbb E e^{\lambda U_{lkn}/A}\leq\theta^l$. Jensen's inequality yields $\mathbb E U_{lkn}\leq l A(\log\theta)/\lambda$, contradicting $D_h=o(h)$ as $l\to\infty$. This proves (SU1).

## What remains

Open. The exponent in (SU1) is existential. The estimate does not improve the absolute bound $C_m\leq C\sqrt{m\log(2m)}$ for $m$ large compared to one. Uniform lower growth across scales and the covariance estimate [in (PW2)](power.md) remain open.
