# Ordered discrepancies on the two sides of a horizontal cut

Take independent uniform weights on $[0,1]$ on the vertices of $\mathbb Z^2$. Let ordinary last passage omit the final weight and let $g$ be its shape. Set $f(z)=g(z,1-z)$ and let $t$ be the smallest maximizer of $f(z)+(z-1/2)^2$ on $[0,1]$. Fix $d$ with $0<2d<\min(t,1-t)$. For deterministic labels $z\in[d,1-d]$ write $B^z$ for the point-to-point Busemann limit in direction $(z,1-z)$, with the convention of [01, Corollary 2](../../main/results/01-moments/proof.md). Write
$$
 \mu_1(z)=f(z)+(1-z)f'(z),\qquad \mu_2(z)=f(z)-zf'(z)\,.
$$
These are the means of the horizontal and vertical increments. We work with only finitely many labels at a time.

For integers $m,n\geq 1$ put $N=m+n$, $k=\min(m,n)$,
$$
 L_z=B^z(-m e_1,0),\qquad R_z=B^z(0,n e_1),\qquad C(m,n)=\operatorname{Cov}(L_t,R_t)\,.
$$
Let $p_T$ be the probability that paths recovering $B^t$ from $0,e_1$ first enter row $T$ at different vertices. Fix $d\leq u<t<s\leq 1-d$ and define the nonnegative differences
$$
 A=R_t-R_s,\qquad D=L_u-L_t,\qquad
 a=\mu_1(t)-\mu_1(s),\qquad b=\mu_1(u)-\mu_1(t)\,.
$$
The mean differences $a,b$ are strictly positive, as verified below. Set
$$
 c_A=\frac{\mu_2(s)-\mu_2(t)}{a},\qquad
 c_D=\frac{\mu_2(t)-\mu_2(u)}{b},\qquad
 G=\operatorname{Cov}(L_u,R_t)+\operatorname{Cov}(L_t,R_s)-\operatorname{Cov}(L_u,R_s)\,.
$$

**Theorem 1.** Proved at author level. For every $\epsilon\in(0,1)$ there is $C_\epsilon<\infty$ depending only on $d,\epsilon$ and the fixed law and direction, such that for every choice above and every integer $T\geq 1$,
$$
\begin{aligned}
 0&\leq c_A-c_D\leq \frac{s-u}{(1-s)(1-u)},\\
 0&\leq\mathbb E[AD]\leq k T ab(c_A-c_D)+C_\epsilon mn\min(1,Np_T)^{1-\epsilon},\\
 C(m,n)&=G+mnab-\mathbb E[AD]\\
 &\geq G+mnab\left(1-\frac{T(c_A-c_D)}{\max(m,n)}\right)-C_\epsilon mn\min(1,Np_T)^{1-\epsilon}.
\end{aligned}
\tag{SH1}
$$

For $0<h,\theta\leq d/2$ take $s=t+h$, $u=t-h$ and let
$$
 \Omega(h,\theta)=f'(t-h-\theta)-f'(t-h)+f'(t+h)-f'(t+h+\theta)\,.
$$

**Corollary 2.** Proved at author level using the recorded coalescence estimate in [07, (O9)](../../main/results/07-variation/proof.md). For every $\epsilon\in(0,1)$ and all the indicated $m,n,h,\theta$,
$$
 \frac{C(m,n)}{mn}
 \ \geq\ \frac12 ab-
 C_\epsilon\left[
       N^{3/4}h^{1/4}\log(2N/h)+
       \Omega(h,\theta)+
       \sqrt{\frac{\log(2N/\theta)}{k\theta}}
       \right]^{1-\epsilon}.
\tag{SH2}
$$
In particular, fix $0<\alpha<\eta\leq1$, $B>3$ and $0<\zeta<\min((B-3)/4,(\eta-\alpha)/2)$. Suppose along a sequence $N\to\infty$ that $k\geq N^\eta/3$, $h=N^{-B}$, $\theta=N^{-\alpha}$ and
$$
 N^{-\zeta}=o(ab),\qquad \Omega(h,\theta)^{1-\epsilon_0}=o(ab)
 \quad\text{for some }\epsilon_0\in(0,1).
\tag{SH3}
$$
Then $C(m,n)\geq mnab/4$ eventually along this sequence. There is no assertion that the shape satisfies (SH3) at any sequence.

The direction, stationary cocycles on the same weights, mean vectors, monotonicity and uniform moments are used at the scope in [01, Theorem 1, Corollary 2 and its proof](../../main/results/01-moments/proof.md). These inputs use differentiability from [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of the version 1 preprint](https://arxiv.org/pdf/2611.33433v1) and the identification and comparison in [Georgiou, Rassoul-Agha and Seppäläinen, Theorems 3.1 and 5.2](https://arxiv.org/pdf/1510.00859v2). We use the ordinary passage bound [01, (M3)](../../main/results/01-moments/proof.md) in the proof of (SH2). Theorem 1 in terms of $p_T$ uses no rate. The only rate in Corollary 2 is $p_T\leq C T^{-1/4}\log(2T)$, using R31, Theorem 3, (CE16) exactly as recorded in the proof of (O9). The comparison uses the first-entrance order of [07, Steps 1 and 2](../../main/results/07-variation/proof.md). The flux argument adapts [the antidiagonal calculation (AD7) and (AD8)](../../main/notes/diffusivity/REPORT.md) to a full horizontal row and keeps the product of two adjacent masses in expectation. The identity keeps the signs of the three distinct-label terms in $G$.

A horizontal difference between two ordered labels is a nonnegative mass. At each row the mass can move left by several columns. If two masses straddle the cut in the indicated order and both inverse exits for the middle label are equal, the right mass must pass through a column where some of the left mass enters that row. Stationarity determines exactly the expected product at such a passage. The label separation controls its size. The remaining terms in (SH1) are estimated by the variation of the shape derivative on intervals pointing away from the middle label.

## Proof of Theorem 1

**Step 1. Mean speeds.** Proved. By [01, Corollary 2](../../main/results/01-moments/proof.md), $f(t)+f'(t)(z-t)-f(z)\geq(z-t)^2$. Concavity implies $f'(u)>f'(t)>f'(s)$, since equality on either side would give an affine segment ending at $t$. For $z<y$ in $[d,1-d]$ let $M=f'(z)-f'(y)\geq 0$. The two tangent inequalities give
$$
 zM\leq \mu_2(y)-\mu_2(z)\leq yM,\qquad
 (1-y)M\leq \mu_1(z)-\mu_1(y)\leq(1-z)M\,.
$$
Thus $a,b>0$, and the ratio of the two differences for $M>0$ lies in $[z/(1-z),y/(1-y)]$. Apply this to $(z,y)=(t,s),(u,t)$ to get the first bound in (SH1).

**Step 2. One-row transport and flux.** Proved. For a fixed row $r$ denote by $I_i^z$ the horizontal increment from column $i$ on row $r+1$, by $\widehat I_i^z$ its counterpart on row $r$ and by $J_i^z$ the vertical increment from $(i,r)$. Define
$$
\begin{aligned}
 U_i &= I_i^t-I_i^s, & V_i &= I_i^u-I_i^t,\\
 \widehat U_i&=\widehat I_i^t-\widehat I_i^s, &
 \widehat V_i&=\widehat I_i^u-\widehat I_i^t,\\
 X_i &= J_i^s-J_i^t, & Y_i &= J_i^t-J_i^u.
\end{aligned}
$$
They are nonnegative by monotonicity. Additivity gives
$$
 \widehat U_i=U_i+X_{i+1}-X_i,\qquad
 \widehat V_i=V_i+Y_{i+1}-Y_i\,.
\tag{SH4}
$$
Also $\widehat U_i Y_i=0$. Indeed $\widehat U_i>0$ implies $\widehat I_i^t>\omega_{(i,r)}$ and hence $J_i^t=J_i^u=\omega_{(i,r)}$ by recovery and ordering.

For each integer $j$ put $P_j=\mathbb E[X_1V_j-\widehat U_0 Y_j]$. Equation (SH4), first used on the left factor and then on the right, gives
$$
 0=\mathbb E[\widehat U_0\widehat V_j-U_0V_j]
 =\mathbb E[(X_1-X_0)V_j+\widehat U_0(Y_{j+1}-Y_j)]
 =P_j-P_{j+1}\,.
$$
Horizontal translations of the i.i.d. field are mixing, by approximation in $L^2$ by functions of finitely many coordinates. All increments are square-integrable functions of this field. Sending $j$ to infinity and using $\widehat U_0Y_0=0$ yields
$$
 \mathbb E[X_1 V_0]=P_0=ab(c_A-c_D)\,.
\tag{SH5}
$$

**Step 3. Transport over several rows.** Proved. On row $r$ call $j$ an idle position for label $z$ when $\widehat I_j^z>\omega_{(j,r)}$. Every row has infinitely many idle positions to either side almost surely, for each of the three labels. In fact the mean increment exceeds $1/2$ by [01, Step 1](../../main/results/01-moments/proof.md) on both axes. Horizontal ergodicity and recovery then apply. Almost surely there is no tie at any vertex of these rows, since the two competing outgoing continuations have independent continuous initial weights after conditioning on levels strictly above those weights. The first entrance from column $j$ on row $r$ to row $r+1$ at label $t$ is therefore
$$
 K_r(j)=\min\{i\geq j:i\text{ is idle for }t\}.
$$
Write $F_r(i)=\max\{j:K_r(j)\leq i\}$, the last idle position at or to the left of $i$. Both maps are nondecreasing.

Implement (SH4) for $U$ by splitting the mass $U_i+X_{i+1}$ at each column $i$ in proportions $\widehat U_i$ and $X_i$, sending the latter part left to the next column. If the denominator is zero no portion is sent. Use $\widehat V_i,Y_i$ in the same construction for $V$. At every $s$-idle position, $X_i=0$, and at every $t$-idle position, $Y_i=0$. Consequently each incoming portion stops after finitely many moves on this row, and all the displayed masses are realized by these splittings. To see the latter assertion at a given column one starts from an idle position strictly to its right where the corresponding horizontal flow is zero and applies the finite recursion. No split of positive mass is needed at a zero denominator.

An incoming $U$ portion at $i$ can stop only at a $t$-idle position, hence at a column at most $F_r(i)$. An incoming $V$ portion cannot pass the first $t$-idle position to its left, including $i$ itself, so it stops at a column at least $F_r(i)$. Iterate from row $T$ down to row zero and write $F=F_0\circ\cdots\circ F_{T-1}$. By monotonicity each $U$ portion starting at $i$ finishes at or to the left of $F(i)$ and each $V$ portion finishes at or to its right.

Let $K=K_{T-1}\circ\cdots\circ K_0$. Then $F(i)=\max\{j:K(j)\leq i\}$ because $K_r(j)\leq i$ is equivalent to $j\leq F_r(i)$ at each step. Each nonempty preimage of an integer by $K$ has a first element, since $F$ is finite on $\mathbb Z$. Hence
$$
\begin{aligned}
 \mathbb P(F(-1)<F(0))
 &= \sum_{j\in\mathbb Z}\mathbb P(K(j)=0,\ K(j-1)<K(j))\\
 &= \sum_{j\in\mathbb Z}\mathbb P(K(0)=-j,\ K(-1)<K(0))=p_T\,.
\end{aligned}
$$
A union bound gives $\mathbb P(F(-m)<F(n-1))\leq\min(1,Np_T)$.

**Step 4. Counting the pairs.** Proved. Start $U$ on $[0,n)$ of row $T$ and $V$ on $[-m,0)$ there. Their block totals have the joint law of $(A,D)$ by stationarity. On $F(-m)=F(n-1)$ every pair of portions from these two intervals has finished in weakly reversed order. Assign its product of masses to the first row on which this happens. Write $j$ for the column at which its $V$ portion enters that row. Its $U$ portion enters strictly to the right of $j$, then moves through $j$ since it finishes no further right than the $V$ portion. The assigned product at $(j,r)$ belongs to the product of the incoming masses $X_{j+1} V_j$ of that row. The products here are products of the deterministic split masses, equivalently a sum over all pairs of routes of the products of their fractional weights.

![One step of transport through the cut](flux.svg)

The two portions enter the row at columns $j$ and $i>j$. If their order reverses during this row, the right portion crosses from $j+1$ into $j$.

Repeat with the cut translated by every multiple of $k=\min(m,n)$. A pair of initial sites occurs for at most one translated cut since at least one family of initial intervals is disjoint. Thus the sum of all products assigned to a given $(j,r)$ across cuts is at most $X_{j+1} V_j$. This uses also that the fractional weights of continuations from any current portion sum to one. Let $Q_{j,r}^{l}$ denote the sum assigned to $(j,r)$ by the cut at $lk$. By stationarity and summation of nonnegative terms,
$$
 \sum_{j\in\mathbb Z}\mathbb E Q_{j,r}^{0}
 =\sum_{i=0}^{k-1}\sum_{l\in\mathbb Z}\mathbb E Q_{i,r}^{l}
 \leq k ab(c_A-c_D)
$$
by (SH5). Sum over the $T$ rows. Off the event of equal inverse exits, Hölder's inequality bounds the remaining expected product by $C_\epsilon mn\min(1,Np_T)^{1-\epsilon}$ using the uniform $2/\epsilon$ moments in [01, (M1)](../../main/results/01-moments/proof.md). This proves the second bound in (SH1). The last identity follows by expanding $\operatorname{Cov}(D,A)$, which equals $\mathbb E[AD]-mnab$.

## Proof of Corollary 2

**Step 1. Outward variation.** Proved. Let $z=t\pm h$ and let $\sigma=\pm 1$ be the same sign. For $1\leq j\leq N$,
$$
 \frac1j\mathbb E\big|B^z(0,j e_1)-j\mu_1(z)\big|
 \leq C\left(
 |f'(z+\sigma\theta)-f'(z)|+
 \sqrt{\frac{\log(2N/\theta)}{j\theta}}\right).
\tag{SH6}
$$
To verify this, put $l=\lceil 4j/\theta\rceil$ and take $x$ of level $l$ with first coordinate $\lceil zl\rceil$ for the plus sign and $\lfloor zl\rfloor$ for the minus sign. Set $y=x+\sigma j e_1$. Both vertices are in the quadrant. Their horizontal fractions lie between $z$ and $z+\sigma\theta$ since $(1+j)/(l-j)\leq\theta$. Thus the tangent errors $\mu(z)\cdot w-g(w)$ for $w=x,y$ are at most $(1+j)|f'(z+\sigma\theta)-f'(z)|$ by integration, where $\mu(z)=(\mu_1(z),\mu_2(z))$. For either $w$, domination of ordinary passage by the cocycle, its mean and [01, (M3)](../../main/results/01-moments/proof.md) give
$$
 \mathbb E|B^z(0,w)-\mu(z)\cdot w|
 \leq 2(\mu(z)\cdot w-g(w))+C\sqrt{l\log(2l)}\,.
$$
Indeed the expected nonnegative gap over passage is the tangent error plus the ordinary bias, and the ordinary centered fluctuation is bounded by $C\sqrt l$. Subtract at $x,y$ and use additivity and stationarity to obtain (SH6).

For a centered normalized outer sum $X=L_u/m-\mu_1(u)$ or $R_s/n-\mu_1(s)$ and any other centered normalized sum $Y$ in $G$, we have
$$
 \mathbb E|XY|
 \leq (\mathbb E|X|)^{1-\epsilon}
       (\mathbb E[|X||Y|^{1/\epsilon}])^\epsilon
 \leq C_\epsilon(\mathbb E|X|)^{1-\epsilon}
$$
by Hölder's inequality and the uniform moments of [01, (M1)](../../main/results/01-moments/proof.md). Each term of $G$ contains an outer sum, so (SH6) controls $|G|/(mn)$ by $C_\epsilon$ times the last two terms in brackets in (SH2) raised together to $1-\epsilon$.

**Step 2. Choice of the height.** Proved. Take $T=\lfloor d^2 N/(8h)\rfloor$ when the number inside the floor is at least two. By (SH1), $T(c_A-c_D)/\max(m,n)\leq1/2$. By [07, (O9)](../../main/results/07-variation/proof.md),
$$
 Np_T\leq C N^{3/4}h^{1/4}\log(2N/h)\,.
$$
Use (SH1) with Step 1. When $d^2N/(8h)<2$, the first term in brackets in (SH2) is bounded away from zero in terms of $d$, and the conclusion follows after increasing $C_\epsilon$ by the uniform second moments. This proves (SH2). Under (SH3) choose $\epsilon>0$ sufficiently small that $\epsilon\leq\epsilon_0$ and $(1-\epsilon)\min((B-3)/4,(\eta-\alpha)/2)>\zeta$. Then the errors in (SH2) are $o(ab)$.

## What remains

The open estimate is
$$
 C(m,n)\geq -A_0(m+n)^\gamma\qquad(m,n\geq1)
$$
for one constant $A_0<\infty$ and one $\gamma\in[0,1/4)$. The shape condition (SH3) may fail at every scale. For instance, if $f'$ is Lipschitz near $t$, then $ab\leq C h^2$ by Step 1 of Theorem 1, so $N^{-\zeta}=o(ab)$ is impossible in the displayed ranges. This particular sufficient condition therefore leaves even regular contact open. A bound on the centered product $\mathbb E[AD]-mnab$ at larger angular separations, together with the three distinct-label terms of (SH1), remains necessary for that approach.
