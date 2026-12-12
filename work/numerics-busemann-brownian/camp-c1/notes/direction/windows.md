# A lower bound at every length for almost every slope label

Use the uniform model, label $a=f'(t)$, the leftmost inverse $t(a)$ and the horizontal variance $v_a$ of [the direction report](REPORT.md). For a compact interval $I$ of real labels with nonempty interior, an integer $N\geq1$ and $V\geq1$, put
$$
 G_I(N,V)=\left\{a\in I:\min_{N\leq n\leq 2N}v_a(n)\leq V\right\}\,,
$$
where the minimum runs over integers. Write $|E|$ for Lebesgue measure on the label line.

**Theorem 2. Author proof pending check.** For every $I$ as above there is $C_I<\infty$ such that for every integer $N\geq1$ and real $V\geq1$,
$$
 |G_I(N,V)|\leq C_I\frac{V^{3/2}}{N}\log^4(2N)\,.
 \tag{DA6}
$$
Consequently for Lebesgue-almost every slope label $a\in\mathbb R$ the direction $t(a)$ is outside every closed nontrivial flat edge, has a strictly positive lower quadratic tangent deficit, and for each $\epsilon>0$ there is $c_{a,\epsilon}>0$ satisfying
$$
 v_a(n)\geq c_{a,\epsilon}\frac{n^{2/3}}{\log^{10/3+\epsilon}(2n)}
 \qquad(n\geq1)\,.
 \tag{DA7}
$$

**Corollary 3. Author proof pending check.** Let $0<\beta<2$ and $C_0<\infty$. Suppose $v_a(n)\leq C_0 n^\beta$ for all $a\in I$ and all integers $n\geq1$. Then there is $C=C(I,C_0,\beta)$ with
$$
 |f'(x)-f'(y)|\leq C |x-y|^{(2-\beta)/(2\beta)}
 \qquad(f'(x),f'(y)\in I)\,.
 \tag{DA8}
$$
In particular the first alternative of [the Baire argument in the moments report, Corollary 3](../moments/contact.md) at $\beta=1$ has the modulus $C\sqrt h$ on every compact subinterval of the resulting label interval. This strengthens the modulus in that alternative only. It does not rule out either alternative.

The inputs are the direction and moment facts in [01, Theorem 1 and Step 1](../../results/01-moments/proof.md), [09, Theorem 1](../../results/09-labels/proof.md), the frequency of changes of the entrance map from [11, Theorem 3](../../results/11-basins/occupancy.md), the flux calculation of [the diffusivity report, (AD7)](../diffusivity/REPORT.md), and the horizontal rank rectangles of [the moments report, (MC6)](../moments/meeting.md). These are author results. The estimate (DA6) uses a version of the two-interval argument of [the diffusivity report, (AD8)](../diffusivity/REPORT.md) on horizontal rows. Each label can use a different length in $[N,2N]$. A triangular sum of the difference of two profiles lets us test each profile at its own length. The crossing count then forces the directions of three such labels to occupy a definite interval.

## Proof

**Step 1. Entrance sites, author proof.** Constants below may depend on $I$. The preimage of $I$ under $f'$ lies in some $[\tau,1-\tau]$ with $0<\tau<1/2$, since the endpoint limits are infinite in magnitude. For a fixed middle label $a\in I$ let $K_T(x)$ be the first entrance column on row zero of the recovering path from $(x,-T)$ for $x\in\mathbb Z$ and $T\geq2$. The recovering paths are unique almost surely as in [09, Theorem 1, Step 1](../../results/09-labels/proof.md). Thus $K_T$ is nondecreasing by planarity. The entrances are finite by (L1) there, since the whole supporting interval lies strictly in the interior. We have $K_T(x)\to+\infty$ as $x\to+\infty$ since $K_T(x)\geq x$. The limit at $-\infty$ is $-\infty$ by monotonicity and $K_T(x)-x\overset{\rm law}=K_T(0)$.

Let $p_s(a)$ be the probability that the two recovering paths of this label from $0$ and $(1,-1)$ have distinct vertices after $s$ steps. Every entrance column has a unique first preimage. By stationarity,
$$
 \begin{aligned}
 \mathbb P(0\in K_T(\mathbb Z))
 &=\sum_{x\in\mathbb Z}\mathbb P(K_T(x-1)<0=K_T(x))\\
 &=\mathbb P(K_T(-1)<K_T(0))\leq p_{T-1}(a)\,.
 \end{aligned}
 \tag{DA9}
$$
For the inequality translate the two starts to $0,e_1$. If the path from zero goes right the paths meet immediately. Otherwise they continue from $e_2,e_1$. A meeting of the latter pair within $T-1$ steps is strictly below height $T$ since the path from $e_1$ cannot reach that height by then.

The estimates (BA13) and (BA14) of [11, Theorem 3](../../results/11-basins/occupancy.md) give
$$
 p_s(a)\leq C_I\left(\frac1m+\frac{\log^4(2s)}s v_a(m)\right)
 \qquad (s,m\geq1)\,,
 \tag{DA10}
$$
and under the hypothesis of Corollary 3,
$$
 p_s(a)\leq C(I,C_0,\beta)s^{-1/(1+\beta)}\qquad(s\geq1)\,.
 \tag{DA11}
$$
We detail the uniformity in the label, as that theorem is stated at a selected direction. The interval argument (BA3)–(BA7) of [11](../../results/11-basins/proof.md) needs only recovery, ordering, uniqueness and independent uniform weights. In [11, (BA17)](../../results/11-basins/occupancy.md) use $d=\lfloor\tau m/2\rfloor$ and $c_0=\tau/8$, so $d\geq2l$ for the required $1\leq l\leq c_0 m$. A violation of that terminal restriction requires a recovering ray to have horizontal fraction larger than $1-\tau/2$ at level $m$. This event has probability at most $C_{I,A}m^{-A}$ for every $A>0$. Indeed at each common site the smaller label is at least as likely to choose the horizontal step in the pointwise order, by [GRS, Theorem 5.2(iv)](../../sources/1510.00859v2.pdf) and recovery. The two rays from the same start are therefore ordered at each level, because they cannot reverse order without meeting. Apply [09, (L1)](../../results/09-labels/proof.md) to the fixed smallest label in $I$, whose supporting interval ends at or before $1-\tau$. The fourth moments in that step are uniform by [01, (M1)](../../results/01-moments/proof.md). The inequality $v_a(m)\geq1/12$ follows from the independent additive initial weight at zero in the point-to-point difference. These facts supply (BA17) with uniform constants. The averaging, scores and summations in Steps 2–4 of the occupancy proof then have only those constants and, in (DA11), $C_0,\beta$.

If $a\in G_I(N,V)$ and $1\leq V\leq N^2$, choose $n\in[N,2N]$ with $v_a(n)\leq V$. There is $C_1=C_1(I)$ such that one can take
$$
 T=1+\lceil C_1 N V\log^4(2N)\rceil
 \quad\text{and obtain}\quad 8N p_{T-1}(a)\leq 1/8\,.
 \tag{DA12}
$$
Indeed fix an integer $q$ with $8 C_I/q\leq1/16$. By the triangle inequality in $L^2$ and stationarity $v_a(qn)\leq q^2 V$. Use (DA10) with $m=qn$. Since $V\leq N^2$, $\log(2T)\leq C(1+\log C_1)\log(2N)$ for $C_1\geq1$. Choose $C_1$ large enough that $C C_I q^2(1+\log C_1)^4/C_1\leq1/16$, absorbing fixed numerical factors into $C$. Under the hypothesis of Corollary 3 the same bound on $8N p_{T-1}(a)$ holds at
$$
 T=1+\lceil C_2 N^{1+\beta}\rceil
 \tag{DA13}
$$
by (DA11), with $C_2$ depending only on $I,C_0,\beta$.

**Step 2. The crossing count, author proof.** Take three fixed labels $a_0<a_1<a_2$ in $I$ and write $t_j=t(a_j)$, $B^j=B^{a_j}$. The direction for (DA9) is now $t_1$. For sites $z$ let $I_z^j=B^j(z,z+e_1)$, $J_z^j=B^j(z,z+e_2)$ and
$$
 U_z=I_z^1-I_z^0,\qquad V_z=I_z^2-I_z^1,\qquad
 A_z=J_z^0-J_z^1,\qquad D_z=J_z^1-J_z^2\,.
$$
Write $d_U,d_V,d_A,d_D$ for the expectations of these nonnegative variables. For an integer interval $L$, write $U(L)$ for the sum of $U$ on that interval of row zero, and likewise for $V$. The tangent inequalities give
$$
 \begin{aligned}
 d_U&\geq \tau(a_1-a_0),& d_V&\geq \tau(a_2-a_1),\\
 \frac{t_1}{1-t_1}&<\frac{d_A}{d_U}<\frac{t_0}{1-t_0},&
 \frac{t_2}{1-t_2}&<\frac{d_D}{d_V}<\frac{t_1}{1-t_1}\,.
 \end{aligned}
 \tag{DA14}
$$
Indeed $a_1-a_0=d_U+d_A$ and the difference of the two support lines is $p d_U-(1-p)d_A$ at horizontal fraction $p$, with strict opposite signs at $t_0,t_1$. Equality there would require equal derivatives by differentiability. The second pair has the identical inequalities with indices increased by one. Thus no assumption of strict support at the individual directions is needed.

Let $u(z)=B^0(z,0)-B^1(z,0)$ and $w(z)=B^1(z,0)-B^2(z,0)$. Their changes to the right are $U_z,V_z$ and their changes upwards are $-A_z,-D_z$. On each row $j$ define integer indices $X_j(s),Y_j(r)$ by
$$
 u(X_j(s),j)\leq s<u(X_j(s)+1,j),\qquad
 w(Y_j(r),j)\leq r<w(Y_j(r)+1,j)\,.
$$
They exist for every finite $s,r$ on an event of probability one, by horizontal ergodicity and strictly positive means. At $z=(i,j)$ define the rectangle
$$
 \mathcal R_z=[u(i+1,j+1),u(i+1,j))\times[w(i,j+1),w(i+1,j+1))\,.
$$
By [the diffusivity report, (AD7)](../diffusivity/REPORT.md) and the translation of its positive and negative parts to the horizontal rectangles in [the moments report, Theorem 4, Step 1](../moments/meeting.md),
$$
 \mathbb E|\mathcal R_z|=\mathbb E[A_{z+e_1}V_{z+e_2}]
 =d_U d_V\lambda,\qquad
 \lambda=\frac{d_A}{d_U}-\frac{d_D}{d_V}\leq \tau^{-2}(t_0-t_2)\,.
 \tag{DA15}
$$
The transport argument for (AD7) assumes only three ordered distinct labels and applies also when a label has a nontrivial supporting interval.

For an integer $l\geq1$ let $E$ be the event that $K_T(\mathbb Z)$ misses $[-l,l)$. Then
$$
 \mathbb E\left[V([-l,0))U([0,l))\mathbf1_E\right]
 \leq l T d_U d_V\lambda\,.
 \tag{DA16}
$$
To prove this, take ranks with $-l\leq Y_0(r)<0\leq X_0(s)<l$. If $X_{-T}(s)>Y_{-T}(r)$, choose an integer $x$ with $Y_{-T}(r)<x\leq X_{-T}(s)$. The middle ray recovers from $(x,-T)$ to $(K_T(x),0)$ and the other two cocycles dominate the same passage time. Thus
$$
 u(K_T(x),0)\leq u(x,-T)\leq s,\qquad
 w(K_T(x),0)\geq w(x,-T)>r\,.
$$
This places $K_T(x)$ in $(Y_0(r),X_0(s)]$, impossible on $E$. There must then be some $j\in[-T,-1]$ with $X_{j+1}(s)>Y_{j+1}(r)$ and $X_j(s)\leq Y_j(r)$. With $i=Y_{j+1}(r)$ we have $Y_j(r)\leq i$ since $w$ decreases upwards. Thus $(s,r)\in\mathcal R_{(i,j)}$. This is the configuration in [the meeting figure](../moments/meeting.svg).

The left side of (DA16) is the expected area of all the tested pairs on $E$. Bound this by the sum over $j,i$ of the expected area in $\mathcal R_{(i,j)}$ retaining only $Y_0(r)\in[-l,0)$. At fixed $j$ translate by $i$ columns. The rectangle becomes the one at $(0,j)$ after translating the ranks by constants to account for the changes of anchor. The horizontal index condition becomes $Y_0(r)+i\in[-l,0)$ in the translated coordinates. Summing over all $i$ gives exactly $l$ copies of the rectangle area since each rank has one finite index. All terms are nonnegative. Now apply (DA15).

**Step 3. The two lengths of each difference, author proof.** Suppose each $a_j$ has a length $n_j\in[N,2N]$ with $v_{a_j}(n_j)\leq V$. We claim that whenever
$$
 \min(a_1-a_0,a_2-a_1)\geq C_3\sqrt V/N,
 \qquad 8N p_{T-1}(a_1)\leq1/8\,,
 \tag{DA17}
$$
one has
$$
 t_0-t_2\geq c_I N/T\,.
 \tag{DA18}
$$
Here $C_3$ depends only on $I$. Take $l=4N$. Form the weighted difference
$$
 W_U=\sum_{i=0}^{n_0-1}\sum_{j=0}^{n_1-1}U_{(i+j,0)}\,.
$$
It has mean $d_U n_0 n_1$ and
$$
 \|W_U-\mathbb E W_U\|_2\leq (n_0+n_1)\sqrt V\,.
 \tag{DA19}
$$
Indeed the centered part at label $a_1$ is a sum over $i$ of translated blocks of length $n_1$. At label $a_0$ first sum over $i$ to get a sum over $j$ of blocks of length $n_0$. The triangle inequality proves (DA19). Each site is counted at most $2N$ times and is in $[0,l)$. Since all $U_z$ are nonnegative, (DA14), (DA17) and Chebyshev's inequality imply
$$
 \mathbb P\{U([0,l))<d_U N/4\}
 \leq\mathbb P\{W_U<d_U n_0 n_1/2\}
 \leq 64/(\tau^2 C_3^2)\leq 1/8
$$
on choosing $C_3$ sufficiently large. Using the lengths $n_1,n_2$ and translating the sum by $-l$ gives $V([-l,0))\geq d_V N/4$ outside an event of probability at most $1/8$. The event $E$ in (DA16) fails with probability at most $1/8$ by (DA9) and (DA17). The three desired events therefore hold together with probability at least $1/2$. Combining with (DA16) gives
$$
 d_U d_V N^2/32\leq 4N T d_U d_V\lambda\,.
$$
Apply (DA15).

**Step 4. Packing the labels, author proof.** For $V>N^2$ the bound (DA6) follows by enlarging $C_I$, so assume $1\leq V\leq N^2$. At each fixed length $v_a(n)$ is continuous in the label by the monotone coupling, continuity of the means and uniform fourth moments, as detailed in [the moments report, Corollary 3](../moments/contact.md). Thus $G_I(N,V)$ is measurable. Steps 1 and 3 show that three labels in this set with both successive gaps at least $C_3\sqrt V/N$ must satisfy
$$
 t_0-t_2\geq c'_I/(V\log^4(2N))\,.
$$
Partition $[0,1]$ into at most $C V\log^4(2N)$ subintervals each shorter than this lower bound. Within the labels whose chosen directions lie in a single subinterval there can be at most two points of $G_I(N,V)$ mutually separated by at least $C_3\sqrt V/N$. Taking a maximal such set covers those labels in $G_I(N,V)$ by at most two intervals of radius $C_3\sqrt V/N$. Summing proves (DA6).

For $N=2^j$ take $V=N^{2/3}\log^{-10/3-\epsilon}(2N)$, which exceeds one for all sufficiently large $j$. The right side of (DA6) is then bounded by $C_I(1+j)^{-1-3\epsilon/2}$. The first Borel–Cantelli lemma, a countable exhaustion by compact label intervals and a countable sequence of positive $\epsilon$ decreasing to zero prove the variance assertion of (DA7) at all sufficiently large lengths. Adjust its constant at the finitely many others by $v_a(n)\geq1/12$.

The labels with a nontrivial supporting interval are countable since their interiors are disjoint. At almost every other label $a$ the monotone map $t(\cdot)$ has a finite derivative, hence $|t(b)-t(a)|\leq C_a|b-a|$ near $a$. If $x>t(a)$ is sufficiently close and $b=f'(x)$, then $b<a$. For $b'<b$ increasing to $b$, $t(b')>x$, so $x-t(a)\leq C_a(a-b)$. For $x<t(a)$ use $b'>b$ decreasing to $b$. Integrate these bounds for $f'$ to obtain a lower quadratic tangent deficit locally at $t(a)$. Strict support and continuity give a strictly positive global coefficient on $[0,1]$ after decreasing the local one.

**Step 5. Corollary 3, author proof under its hypothesis.** Given $x<y$ with $a_2=f'(x)>f'(y)=a_0$ in $I$, use $a_1=(a_0+a_2)/2$. The proof of Steps 1–3 applies with the chosen directions $y,t(a_1),x$ since any fixed direction of a label gives the same field almost surely. Put $d=(a_2-a_0)/2$ and $N=\lceil C_4 d^{-2/(2-\beta)}\rceil$ with $C_4$ sufficiently large that $N\geq1$ and $C_3\sqrt{C_0}N^{\beta/2-1}\leq d$. Take $n_j=N$ for each label, $V=C_0 N^\beta$, and use (DA13). By (DA18),
$$
 y-x\geq c N^{-\beta}\geq c' d^{2\beta/(2-\beta)}\,.
$$
The constants depend only on $I,C_0,\beta$, using boundedness of $d$ for the rounding. This is (DA8), which also holds when $f'(x)=f'(y)$.

## Remaining estimate

The proof tests three labels. It gives no (DA7) at a prescribed exceptional label, including the selected $t_*$ unless further information excludes it from the exception. It does not control the sign or size of the same-label adjacent covariance, or the functional limit.
