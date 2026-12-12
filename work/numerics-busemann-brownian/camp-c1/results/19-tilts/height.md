# Sublinear growth relative to height

Use [the notation and estimates of Proposition 1](basic.md).

**Proposition 2. Author claim.** On the same compact slope interval $I$ there are $C<\infty$ and $0<\eta<1$ such that for all integers $n\ge m\ge1$,
$$
 A_n\le C(n/m)^{1-\eta} A_m .
\tag{TU14}
$$
The following consequences apply at each fixed horizontal mean $a$, uniformly on $I$,
$$
 w_n\le C(n/m)w_m,\qquad
 Q_n\ge c Q_m,\qquad Q_m=w_m/A_m .
\tag{TU15}
$$

This is a proof of [the sublinear estimate](../../checks/r19/sublinear.md) with uniform constants. We first separate a useful summation argument.

## A test over several slabs

Take an integer height $m$, a parameter $V\ge A_m$ and cells of width $W=w_m(V)$ as in (TU12). The row shift per slab may also be any integer $d$ with $|d-j_m|\le C W$ at a fixed constant, since this only changes the constants in (TU12). Let $T_{q,l}$ be the maximum reward divided by $V$ of an actual path from any start in cell 0 to cell $l$ over $q$ full slabs. The sum leading to (TU13) gives
$$
 \sum_l e^{\delta |l|}\mathbb E e^{2\theta T_{q,l}}\le C_1^q .
\tag{TU16}
$$
The expected sum at $2\theta$ over cell lists of total absolute jump length $>R$, even using the sum of individual cell-pair maxima in place of a contiguous path, is at most $C_1^q e^{-\delta R}$.

For every $q\ge1$,
$$
 \sum_l\mathbb E e^{\theta T_{q,l}}\ge1 .
\tag{TU17}
$$
In fact if this sum equals $\tau<1$, concatenate $p$ groups of $q$ slabs. Translation of the cells and independence of the groups give
$\mathbb E\exp(\theta U_0^{pqm}/V)\le\tau^p$
by summing over the cells joining successive groups. Jensen implies $\mathbb E U_0^{pqm}\le p V(\log\tau)/\theta$, contradicting (TU1) as $p\to\infty$ with all other parameters fixed.

Consequently along no sequence of heights and slopes can the maximum $U_i^m/V$ over each fixed multiple of $W$ consecutive starts be $\le-b_0+o_{\mathbb P}(1)$ for fixed $b_0>0$. Otherwise for fixed $q$, this holds simultaneously in each slab for all cells reached along lists of total absolute jump length at most a fixed $R$. The probability of some other list with score above $-q b_0$ is at most $C_1^q e^{2\theta q b_0-\delta R}$ by the preceding bound. Let $R\to\infty$ and use (TU16) for uniform integrability to obtain
$\limsup\mathbb E e^{\theta T_{q,l}}\le e^{-\theta q b_0}$
at each $l$.
The sum over $|l|>Lq$ in (TU17) is at most $C C_1^{q/2} e^{-\delta Lq/2}$ by Cauchy–Schwarz. Taking $L$ large and then $q$ large makes this bound plus $(2Lq+1)e^{-\theta q b_0}$ less than one.

## Proof of Proposition 2

**Step 1. A sequence near equality.** Let $q_j=\mathbb E (U_0^j)^-$, $B_j=e_j+q_j$ and $M_j=\max_{1\le l\le j}B_l$. Concatenation of free optimizers gives subadditivity for $q_j$ and concatenation of minimizing displacements gives it for $e_j$. Thus $B_j$ and $M_j$ are subadditive, using a split at height $j$ if the maximizer for $M_{j+k}$ exceeds $j$. By (TU1) and $q_j\le D_j\le2q_j$, $A_j/2\le M_j\le C A_j$. If $M_{Kj}\le\lambda M_j$ for every $j$ and $a\in I$ with some integer $K\ge2$ and $1<\lambda<K$, iteration to the first power of $K$ exceeding the height ratio proves (TU14).

Otherwise take $k=2^i\to\infty$ and choose $m,a$ at each index with $M_{k^2m}\ge(1-o(1))k^2 M_m$. Put $n=k m$, $A=k M_m$. For every fixed positive dyadic rational $r$,
$$
 B_{rn}/A\to r,\qquad M_{rn}/A\to r .
\tag{TU18}
$$
Indeed $M_{rn}\le rk M_m$ for large indices. Splitting the maximizing height for $M_{k^2m}$ into as many complete pieces of height $rn$ as possible, then one remainder, gives $M_{k^2m}\le(k/r) B_{rn}+rA$. Take a subsequence with $q_n/A\to q_*\in[0,1]$. In (TU18) the subadditive defects for integer multiples of $rn$ are $o(A)$, so the nonnegative defects for both summands are $o(A)$. Using first $r=2^{-l}$ and then multiples,
$$
 q_{rn}/A\to r q_*,\qquad e_{rn}/A\to r(1-q_*).
\tag{TU19}
$$

**Step 2. Concentration for one and many starts.** We have $U_0^{rn}/A\to-r q_*$ in probability. Indeed concatenate $L$ ordinary free optimizers through independent slabs of height $rn/L$, for a fixed power of two $L$. Their negative parts are independent since new slabs are independent of the earlier terminal columns and horizontally stationary. Their sum bounds $(U_0^{rn})^-$ from above, and the difference divided by $A$ has vanishing mean by (TU19). The variance of the sum divided by $A$ is at most $C L(D_{rn/L}/A)^2\le C'r^2/L$ for large indices by (TU4) and (TU18). Let $L\to\infty$ after taking the upper limit to get concentration of the negative part. When $q_*=0$, use also $D_{rn}\le2q_{rn}$.

For every fixed $L>0$ it follows that
$$
 A^{-1}\max_{|x|\le L w_n}U_x^n\ \longrightarrow\ -q_*
 \quad\text{in probability}.
\tag{TU20}
$$
For the upper bound fix $\epsilon>0$. Take $h=\tau n$ with $\tau$ a sufficiently small fixed negative power of two. By (TU6) and $A_{2l}\le4A_l$, $w_n\le C(\tau)w_h$. For any interval of at most $w_h$ starts, attach an independent slab of height $h$ to the maximizing start in it, from a fixed column as in Step 2 of Proposition 1. Conditional on the original slab the expected negative part of the connection is $\le3 A_h\le6\tau A$. Thus the probability of an interval maximum above $(-q_*+\epsilon)A$ is at most twice the probability of $U_0^{n+h}>(-q_*+\epsilon/2)A$, by taking $\tau$ sufficiently small. This tends to zero by Step 2 at $r=1+\tau$. A bounded number of intervals suffices, and the lower bound follows from the single start zero.

If $q_*>0$, this contradicts the consequence of (TU17) with $V=A_n$ since $A_n/A$ stays bounded above and below. If $q_*=0$, apply the median crossing (TU10) at height $n$. In detail the maximizing displacement lies within $C w_n$ of $j_n$ with probability at least $7/8$ for fixed large $C$ by (TU5) and Markov. For any fixed $\epsilon>0$, each half cut at an integer median $y$, including ties, offers reward at least $-\epsilon A$ with probability at least $1/4$ for large indices by Step 2.
The crossing and (TU20) give probability at least $1/32$ that $R_0^n(y)\ge-3\epsilon A$. Then (TU4) gives $e_n\le C(\epsilon A+D_n)$, contradicting (TU19) as $\epsilon\downarrow0$. This proves (TU14).

**Step 3. Width.** Put $s_j=A_j/j$. Then $s_n\le C s_m$ by (TU14). The functions $\ell(s)$ and $\ell(s)/s$ are respectively nondecreasing and nonincreasing by convexity of the deficit about $\rho$. Hence $\ell(s_n)\le C'\ell(s_m)$ and $\ell(s_n)/s_n\ge c'\ell(s_m)/s_m$. Apply (TU1) to obtain (TU15).
