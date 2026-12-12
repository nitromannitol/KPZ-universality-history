# The scores and displacements of consecutive segments

Use independent uniform weights, the direction $t$ of [01, Corollary 2](../../results/01-moments/proof.md), and the notation of [the mean costs](intrinsic.md). In particular $R_m(j)$ is the centered reward to first entrance at column $j$ in row $m$ from zero, $U_m=\max_{j\geq0}R_m(j)$, $D_m=\mathbb E|U_m|$, $a_m(j)=-\mathbb E R_m(j)$, $j_m$ is its least minimizing column and $e_m=a_m(j_m)$. For a number $A\geq D_m+e_m$ put
$$
 w=w_m(A)=|\{j\geq0:a_m(j)\leq2A\}|\,.
$$
Let $K_r$ be the column of the first entrance from zero on row $r$ along the recovering path, and $C_r=R_r(K_r)$. For an integer $T\geq1$ define
$$
 Q_T f=\frac1T \sum_{r=T}^{2T-1}\mathbb E f(\theta_{(K_r,r)}\omega)
$$
on the future rows, where $\theta_z$ translates the origin to $z$.

**Theorem 1.** Conditional on the moment bounds below. Fix finite $C_0,C_1$ such that
$$
 \mathbb E |C_r|\leq C_0 r^{1/2}\qquad(r\geq1)\,.
\tag{GS1}
$$
There is a finite $C=C(C_0,C_1)$, depending also on the law and direction, with the following property. For every pair of integers $T\geq1$, $1\leq m\leq T^{1/4}$ and every $A\geq D_m+e_m$ with
$$
 \|U_m\|_4+\|U_{2m}\|_4\leq C_1 A\,,
\tag{GS2}
$$
one has
$$
 Q_T\left[\left(\frac{|K_m-j_m|}{w}\right)^{2/5}
             +\left(\frac{U_m^+}{A}\right)^{21/20}\right]\leq C\,.
\tag{GS3}
$$

The theorem has author status pending check. The hypothesis (GS1) follows in particular under $v(n)\leq C n^{7/10}$ by [the finite comparison, Step 5](clipping.md), where $v(n)$ is the variance of the horizontal Busemann sum. Indeed the estimate for $C_r$ there uses [04, (P8)](../../results/04-spread/proof.md) and has exponent $a/(2-a)<1/3$. One means of verifying (GS2) is [the mean comparison, (HM1)](higher.md). The proof uses [the mean costs, Steps 1, 5, 6 and 11](intrinsic.md) and [the fixed-aperture estimate, (L1)](../../results/09-labels/proof.md).

For cost relative to the ordinary maximum at each start, a crossing bounds the probability of a long inexpensive displacement from some start in a whole interval of comparable width. These events are independent on disjoint slabs, even though the recovering path selecting the starts may depend on all slabs. We count the possible ordered lists of intervals visited by a path whose sum of the $2/5$ powers of its centered displacements is bounded. For large positive rewards the fourth moment suffices to use the same count with shorter intervals. The total cost along the recovering path is the sum of the ordinary maxima at its starts minus the actual score of the path. The last term has small mean after summing the consecutive segments.

## Proof of Theorem 1

**Step 1. Bounds in one slab, proved under (GS2).** Use superscript or subscript $x$ for translation to a start in column $x$, so $R_{m,x}(y)$ has the law of $R_m(y-x)$ when $y\geq x$. All intervals below are deterministic intervals of integers.

For an interval $I$ of at most $w$ starts,
$$
 \mathbb P\{\max_{x\in I} U_{m,x}>z A\}\leq C z^{-4}
 \qquad(z\geq1)\,.
\tag{GS4}
$$
Indeed fix a start $a$ in a preceding slab of height $m$ with $a_m(x-a)\leq2A$ for all $x\in I$, possible by convexity of $a_m$. Choose the maximizing $x$ in the original slab. The preceding slab has optimal reward $V$ to first entrance at that $x$, with $\mathbb E[|V|\mid x]\leq2A+2D_m\leq4A$, since its positive part is dominated by the preceding ordinary maximum. With conditional probability at least $1/2$ we have $V\geq-8A$. By concatenation and (GS2) this proves (GS4) for $z\geq16$, and increasing the constant covers smaller $z$.

For an integer $d\geq2$ and an interval $I$ of at most $dw$ starts, let $E(I,d)$ be the event of some $x\in I$ and $y\geq x$ with
$$
 |y-x-j_m|\geq 2dw,\qquad U_{m,x}-R_{m,x}(y)\leq d^{2/5} A\,.
$$
We claim
$$
 \mathbb P(E(I,d))\leq C d^{-3/5}\,.
\tag{GS5}
$$
First fix $x=0$ and let $p$ be the probability of some $j\geq j_m+dw$ with $R_m(j)\geq-zA$ for $z\geq1$. Put $y_*=j_m+dw$. As in [the mean costs, Step 6](intrinsic.md), a path from $y_*-j_m$ to $y_*$ has reward at least $-4A$ with probability at least $1/2$, by its first absolute moment. Harris's inequality and crossing imply
$$
 \mathbb P\{R_m(y_*)+U_{m,y_*-j_m}\geq-(z+4)A\}\geq p/2\,.
$$
When $p>0$, by (GS2) the second term exceeds $C A p^{-1/4}$ with probability at most $p/4$. Thus $R_m(y_*)$ exceeds $-H$ with probability at least $p/4$, with $H=(z+4+C p^{-1/4})A$. Its distribution function is log-concave by [the mean costs, Step 5](intrinsic.md). Its value at $C' A p^{-1/4}$ is at least $1-p/8$ by (GS2). Comparing logarithms at these two thresholds and integrating to the left, exactly as in the proof of (IN9), gives
$$
 d A\leq a_m(y_*)\leq C A(z/p+p^{-5/4})\,.
$$
The lower bound uses convexity and the definition of $w$ as in Step 6 there. Hence $p\leq C(z/d+d^{-4/5})$. The same bound holds for displacements at most $j_m-dw$, with an empty event for a negative threshold.

For the rightward part of $E(I,d)$ take $x'=\max I$. The paths from $x$ to $y$ and from $x'$ to $x'+j_m$ cross since $y\geq x'+j_m+dw$. Comparing the crossed pair and using the definition of the cost at $x$ gives
$$
 R_{m,x'}(y)\geq R_{m,x'}(x'+j_m)-d^{2/5}A\,.
\tag{GS6}
$$
Here the first term on the right has first absolute moment at most $3A$, and its lower tail below $-d^{2/5} A$ is at most $C\exp(-c d^{2/5})$ by log-concavity as in [the mean costs, Step 11](intrinsic.md). The fixed-start estimate just proved with $z=2d^{2/5}$ bounds this part of the event. For the leftward part take $x'=\min I$ and use the reversed ordering. This proves (GS5).

![A crossing transferring an inexpensive long displacement to the right endpoint of a whole interval](greedy.svg)

A path from a start in the interval to a far column meets the path from its right endpoint at the minimizing displacement. Crossing transfers the small loss to a bound on the reward from that endpoint.

**Step 2. Counting ordered visits, proved.** Consider $N$ independent slabs of $m$ rows each. In slab $i$, numbered from $0$, partition the starting row into cells of width $dw$ with left endpoints $ij_m+kdw$ for $k\in\mathbb Z$. Suppose each cell has a marked event measurable in that slab with probability at most $p$. No spatial independence is assumed. For a sequence $x_0,\ldots,x_N$ write
$$
 u_i=(x_i-ij_m)/w,\qquad
 L=N+\sum_{i=0}^{N-1}|u_{i+1}-u_i|^{2/5}\,.
$$
Take $N\leq T$, $0\leq x_0\leq C_2 T$, $L\leq C_2 T^2$ for some fixed $C_2\geq1$. Except with probability at most $C T^{-30}$, every such sequence visits a marked cell at its current start $x_i$ in at most
$$
 C\left(\log(2T)+N p+(N p/d)^{2/7}L^{5/7}\right)
\tag{GS7}
$$
slabs. The constant can depend on $C_2$.

To prove this, fix a dyadic upper bound $L_0$ for $L$. A list of $r$ marked visits has at most $(eN/r)^r$ possible increasing slab indices. For a fixed initial cell index $\lfloor u_0/d\rfloor$, the changes $h_1,\ldots,h_r$ of cell index at these visits, beginning at that initial index, obey
$$
 \sum_{a=1}^r |h_a|^{2/5}\leq r+d^{-2/5}L_0
$$
by subadditivity of the power. The number of these integer vectors is at most
$$
 \left[C\left(1+d^{-1}(L_0/r)^{5/2}\right)\right]^r\,.
$$
In fact for $b=1+d^{-2/5}L_0/r$ weight each vector by $\exp(-\sum |h_a|^{2/5}/b)$, at least $e^{-r}$ on this set. Summing over all vectors costs at most $(C b^{5/2})^r$ by comparison with an integral. There are at most $C T$ choices of initial index. Independence over slab indices therefore bounds the probability of such a list by
$$
 C T\left[C (Np/r)(1+d^{-1}(L_0/r)^{5/2})\right]^r\,.
$$
The bracket is below $1/2$ when $r$ is larger than a sufficiently large constant times $Np+(Np/d)^{2/7}L_0^{5/7}$. Add a sufficiently large multiple of $\log(2T)$ to $r$, then sum over the $O(\log(2T))$ dyadic bounds, using $L_0<2L$. This proves (GS7).

**Step 3. Applying the count to the recovering path, proved under (GS1) and (GS2).** For each $r_0\in[T,T+m)$ partition the rows beginning at $r_0$ into consecutive slabs of height $m$, keeping those with beginning below $2T$. Their number $N$ satisfies $N\asymp T/m\geq T^{3/4}$ up to a fixed factor. Put
$$
 x_i=K_{r_0+im},\qquad
 Z_i=U_{m,x_i}^{(i)}/A,\qquad
 G_i=Z_i-\frac{C_{r_0+(i+1)m}-C_{r_0+im}}{A}\,,
$$
where superscript $(i)$ denotes the corresponding slab. By recovery, $G_i\geq0$ and it is exactly the cost relative to the ordinary maximum divided by $A$. Write $L,u_i$ as in Step 2. We first restrict to $K_{3T}\leq C_3 T$ for fixed sufficiently large $C_3$. By [09, (L1)](../../results/09-labels/proof.md) its complement has probability smaller than every inverse power of $T$. Indeed $K_{3T}\geq z$ for $z\geq C_3 T$ forces a fixed angular deviation at step $z$ for large $C_3$, since the path has not passed row $3T$ at that step. This also bounds all moments of $K_{3T}$ by the corresponding powers of $T$. We have $j_m\leq C m$ from (IN7) and $e_m\leq a_m(0)\leq C m$. Thus on the restricted event $L\leq C T^2$ and all $|u_{i+1}-u_i|\leq C T$.

For dyadic $2\leq d\leq C T$ group the indices having $2d\leq |u_{i+1}-u_i|<4d$. Indices with $G_i>d^{2/5}$ have total contribution to $L$ at most $4^{2/5}\sum_i G_i$ over all groups. The remaining indices are marked in Step 1 by the event (GS5). Sum (GS7) with $p=\min(1,Cd^{-3/5})$ multiplied by $(4d)^{2/5}$. On the event where all counts hold, this gives
$$
 L\leq C\left(N+\sum_i G_i+N^{2/7}L^{5/7}\right)\,.
\tag{GS8}
$$
Indeed the first two sums involving the probabilities have powers of $d$ equal to $-1/5$ and $2/5-(8/5)(2/7)=-2/35$, and the logarithm costs $C T^{2/5}\log(2T)\leq C N$. The displacements below four contribute at most $C N$.

Put $q=21/20$. Apply (GS7) with $d=1$ for the events in (GS4) at dyadic $1\leq z\leq T^{2/3}$ and $p=\min(1,Cz^{-4})$. Multiply by $(2z)^q$ and sum. We obtain
$$
 \sum_i (Z_i^+)^q\leq C(N+N^{2/7}L^{5/7})+\mathcal R\,,
\tag{GS9}
$$
where $\mathcal R$ is the sum of $(Z_i^+)^q$ for $Z_i>T^{2/3}$. The powers $q-4$ and $q-8/7$ are negative and $T^{2q/3}\log(2T)\leq C N$. On the restricted event the expectation of $\mathcal R$ is at most $C N T (T^{2/3})^{q-4}\leq C N$ by summing the fourth-moment bound over all starts up to $C_3 T$ on each row. All counts used in (GS8) and (GS9) hold simultaneously except with probability at most $C T^{-29}$.

We may take expectations in these inequalities, retaining an additive $C N$ in each. To justify discarding the exceptional events, the second moment of $L$ is $O(T^4)$ by its definition and the moment bound for $K_{3T}$. Also $A\geq1/4$ by the independent initial weight. For the second moment of $\sum_i (Z_i^+)^q$, first sum over all starts up to $C_3 T$, using (GS2). For larger starts $x$ use Hölder with exponents $4/(2q)$ and $4/(4-2q)$ on each squared term and the event $K_{3T}\geq x$, whose probability is $O(x^{-20})$ by (L1). The triangle inequality for second norms over starts and slabs thus gives a second norm at most $C T^2$. Cauchy–Schwarz now controls the discarded contributions.

Finally (GS1) and telescoping give
$$
 \sum_i\mathbb E G_i\leq N+\sum_i\mathbb E (Z_i^+)^q+C\sqrt T/A\,.
$$
Combining (GS8) and (GS9) and using concavity yields
$$
 \mathbb E L\leq C(N+N^{2/7}(\mathbb E L)^{5/7})\,.
$$
This gives $\mathbb E L\leq C N$ and then $\sum_i\mathbb E(Z_i^+)^q\leq C N$. Sum over the $m$ residue classes $r_0$ and divide by $T$. The translated first-entrance displacements are $x_{i+1}-x_i$ by uniqueness of the path continuation, yielding (GS3).

## What remains

Open. At a scale with $A$ comparable to $b_m=-\mathbb E U_m$, the positive rewards in (GS3) are uniformly integrable on that scale. To use a fixed number of intervening scales in the disjoint tests of [the logarithmic gain](gain.md), one also needs a cheaper preceding slab with a sufficiently wide interval of displacements. Neither a density of such scales nor the covariance bound [in the sign problem, (SG3)](REPORT.md) follows here.
