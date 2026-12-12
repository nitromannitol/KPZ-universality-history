# Weighted sums of all pair-response rows

This note uses the finite binary contour sector of [Theorem 6](ring.md), with $n\ge8$, $3\le m\le n-3$. In addition to its notation put
$$
L_0=n-2,\quad a=m-1,\quad d=\frac{m(n-m)}{n(n-1)},\quad
K=\lfloor n/2\rfloor-1,\quad w_k=1-\frac{2k}{n-1}\quad (1\le k\le K).
$$
Here $L_0$ denotes an integer length, and $L$ still denotes ordinary right TASEP on the ring. Extend $M$ of Theorem 6 to include row and column 1 with zeros, since $T_1=0$. Write $R=P I-M$, where $P=(m)_2(n-m)_2/(n)_4$. For $s\ge0$ and integral $h$ put
$$
\Delta_s(h)=\binom{s}{h}^2-\binom{s}{h+1}\binom{s}{h-1},\qquad Z=\Delta_{L_0}(a),
$$
using zero for binomial coefficients outside their natural range. Define
$$
Q_t=\sum_h\Delta_{t-1}(h)\Delta_{L_0-t-1}(a-1-h),
\qquad 1\le t<L_0 .
$$

**Theorem 9. Author proof.** One has the exact identities
$$
(Rw)_k=\frac{d}{2Z}\sum_{t=k}^{L_0-k} Q_t,\qquad
(Mw)_k=P w_k-\frac{d}{2Z}\sum_{t=k}^{L_0-k} Q_t
\qquad (1\le k\le K).
\tag{NW1}
$$
For $m/n\in[\epsilon,1-\epsilon]$, $0<\epsilon<1/2$, with positive constants depending only on $\epsilon$,
$$
(Rw)_k\asymp_\epsilon \frac{w_k}{\sqrt k}\qquad(1\le k\le K),\qquad
(Mw)_k\asymp_\epsilon w_k\qquad(2\le k\le K).
\tag{NW2}
$$
In particular $w^{\mathsf T} R w\asymp_\epsilon\sqrt n$. No individual off-diagonal sign is asserted.

## Step 1. Pairing with the height maximum

Set $U_k=(-L^*)^{-1}T_k$ on the mean-zero space. Repeating (NB5)–(NB6) with source $T_k$ gives
$$
n^{-1}\langle G_i-G_{i+1},U_k\rangle=M_{ik},\qquad 1\le i\le K.
$$
Indeed the reflection-odd part of $U_k$ is $B^{-1}T_k$ for $B=D-A D^{-1}A$. Since $G_i=G_{n-i}$ and $\sum_{i=1}^{n-1}G_i=m(m-1)$ is constant, telescoping gives
$$
(Mw)_k=n^{-1}\langle F,U_k\rangle=-n^{-1}\langle h,T_k\rangle,
\tag{NW3}
$$
where $h$ is the Poisson solution of Theorem 6, Step 2. The last expression also makes sense up to $k=n-2$ by the definition of $T_k$ there.

For $1\le k\le n-2$, telescoping in $j$ gives
$$
T_k=\sum_{j=2}^k\sum_i(\eta_i-\eta_{i+1})
(\eta_{i-j}\eta_{i+1-j}+\eta_{i+j}\eta_{i+1+j}).
\tag{NW4}
$$
The two products of adjacent bits in parentheses do not use $i,i+1$. Pair configurations differing by the exchange of those two bits, as in (NB4). Given 10 there, a specified adjacent pair of the other $L_0$ sites is 11 with probability $p_2=a(a-1)/(L_0(L_0-1))$. The probability of 10 itself is $d$. With $\xi$ an independent uniform string, the event that $i$ is the unique maximum of the difference of their partial sums has probability $Z/\binom nm^2=d/n$. This follows as in Theorem 6 by counting strictly ordered binary paths starting at $0,1$, ending at $a,a+1$, of length $L_0$. Conditional on that event the two paths are uniform among the $Z$ ordered pairs.

Let $N_t$ count the ordered bridge pairs weighted by the number of their two paths having two consecutive increments one at steps $t,t+1$. For $t=j-1$, the right pair in (NW4) is the lower path at those steps. The left pair gives the upper path there in expectation, by reversing both increment sequences and interchanging the paths. Thus
$$
-n^{-1}\langle h,T_k\rangle
=d\sum_{t=1}^{k-1}(N_t/Z-2p_2).
\tag{NW5}
$$

## Step 2. The two-step contact term

For a one-body transition matrix $H$ on the integers with bounded step range, write $\wedge^2 H$ for the matrix on ordered distinct pairs whose entries are the two-row minors with those start and end positions. Products satisfy $\wedge^2(H_1 H_2)=(\wedge^2 H_1)(\wedge^2 H_2)$ by expanding the minors. Let $S$ be a unit right shift and $T=\wedge^2(I+S)$. This $T$ enumerates one step of two strictly ordered binary paths since crossing to exchanged endpoints in a single step is impossible. Consider
$$
C=\left.\partial_\lambda\wedge^2\big((I+S)^2+\lambda S^2\big)\right|_{\lambda=0}.
$$
It commutes with $T$ by the product formula. The two-step matrix counting ordered pairs with the observable for $N_t$ equals $C+J$, where $J$ has entries one precisely for a transition $(x,x+1)\mapsto(x+1,x+2)$ and zero otherwise.

To verify the identity let the starts be $0,b$ and the ends $u,b+v$ with $b\ge1$. The observable multiplies the two-step path count by $\mathbf1_{u=2}+\mathbf1_{v=2}$. This agrees with differentiating the direct product of counts in the minor since the number of two-step paths with displacement two is one. An exchanged term can be nonzero only if $b\le u<b+v\le2$. Hence $b=u=v=1$. In this case the direct observable vanishes and the derivative of the exchanged term is one, with negative sign in the minor. This is exactly the extra entry $J$.

In the full product $T^{t-1}(C+J)T^{L_0-t-1}$ between the prescribed endpoints, the contribution from $C$ is independent of $t$ and that from $J$ is $Q_t$ by summing over the adjacent intermediate heights. Thus $N_t=C_0+Q_t$. Taking $k=n-2$ in (NW5) gives zero because $T_{n-2}=0$ in (NW4). Consequently
$$
(Mw)_k=\frac d Z\left(\sum_{t=1}^{k-1}Q_t-\frac{k-1}{L_0-1}\sum_{t=1}^{L_0-1}Q_t\right)
\qquad (1\le k\le K).
\tag{NW6}
$$

## Step 3. Total and monotonicity of the contact counts

Let $F_s(z)=\sum_h\Delta_s(h)z^h$. These polynomials count paths from zero to zero staying nonnegative. Each full step first takes a binary upward increment $u$, then a binary downward increment $v$, with weight $z^u$. Indeed these increments record the upper and lower binary paths, with the initial difference one subtracted. Counting a path by its first step and first return after a rise gives
$$
\mathcal F(x,y)=\sum_{s,h}\Delta_s(h)x^{s-h} y^h
=1+(x+y)\mathcal F(x,y)+xy\mathcal F(x,y)^2.
$$
Here a horizontal step has weight $x+y$, a rising step weight $y$ and a falling step weight $x$. Taking the coefficient at $x^{L_0-a}y^a$ yields
$$
\sum_{t=1}^{L_0-1}Q_t=Z-\Delta_{L_0-1}(a)-\Delta_{L_0-1}(a-1)
=\frac{2a(L_0-a)Z}{L_0(L_0+1)} .
\tag{NW7}
$$
The last equality follows by the binomial formula for $\Delta_s(h)$. Since $Q_t=Q_{L_0-t}$ and $P=d\,a(L_0-a)/(L_0(L_0-1))$, equations (NW6) and (NW7) give (NW1).

For integers $0\le u<v-1$, the polynomial
$$
F_u(z)F_v(z)-F_{u+1}(z)F_{v-1}(z)
$$
has nonnegative coefficients and positive coefficients at degrees $1,\ldots,u+v-1$. To see this use the staggered upward and downward half-steps above. Start two paths at height zero and times $0,-(v-u-1)$, ending at height zero and times $u,u+1$. The two products give the two assignments of targets. Intersecting paths cancel by interchanging tails at the first common vertex. The second assignment forces a common vertex, since one path has to pass from weakly above the other to weakly below it, and each half-step changes the difference by at most one. The first assignment allows disjoint paths by taking a horizontal inner path, an outer path that rises on the first step and falls on the last, and horizontal steps otherwise. Use the variant of a horizontal step that first rises and then falls for any chosen number of steps. To preserve disjointness on overlapping horizontal steps of height difference one, choose all the outer variants before choosing inner ones, so the lower one never rises alone under a horizontal upper half-step. This realizes every degree from $1$ to $u+v-1$. Thus $Q_t>Q_{t+1}$ whenever $t<(L_0-1)/2$, by taking the coefficient of degree $a-1$ with $u=t-1$ and $v=L_0-t-1$. Indeed $1\le a-1\le L_0-3$.

In (NW1), $(Rw)_k/w_k$ is a fixed multiple of the average of $Q_t$ on $[k,L_0-k]$, hence decreases in $k$. Thus for $k\ge2$,
$$
\frac{(Mw)_k}{w_k}\ge \frac{(Mw)_2}{w_2}
=\frac{(m)_3(n-m)_3}{w_2 n(n-1)^2(n-2)^2(n-3)}
$$
by (NB2). This is uniformly positive in the stated density interval. The upper bound $P$ follows from (NW1).

## Step 4. Size of the contact tail

Uniformly for $1\le t<L_0$ in the density range above,
$$
\frac{Q_t}{Z}\asymp_\epsilon \left(\frac{L_0}{t(L_0-t)}\right)^{3/2}.
\tag{NW8}
$$
Here is the estimate in detail. Put $\theta=a/L_0$, which stays in a compact subinterval of $(0,1)$, and set
$$
D_s(h)=\Delta_s(h)\theta^{2h}(1-\theta)^{2(s-h)}
=\frac{s+1}{(h+1)(s-h+1)}
\left[\binom{s}{h}\theta^h(1-\theta)^{s-h}\right]^2 .
$$
For $0\le h\le s$, Stirling bounds give
$$
D_s(h)\le C_\epsilon(s+1)^{-2}
\exp(-c_\epsilon(h-s\theta)^2/(s+1)).
$$
For clarity, when $h/s$ stays in a fixed enlarged compact subinterval of $(0,1)$ containing the entire range of $\theta$ in its interior, the bracket is bounded above and below by constant multiples of $s^{-1/2}\exp[-s I(h/s)]$, with
$I(x)=x\log(x/\theta)+(1-x)\log((1-x)/(1-\theta))$ comparable to $(x-\theta)^2$ by Taylor's formula. Outside that interval the bound by $\exp[-s I(h/s)]$ follows by estimating the same point probability with success parameter $h/s$ by one. There $I$ is bounded away from zero, so the polynomial factors are absorbed by decreasing the exponential constant. For $|h-s\theta|\le C_0\sqrt{s+1}$ the corresponding lower bound $c_{\epsilon,C_0}(s+1)^{-2}$ holds by the same compact-interval estimate for large $s$, with remaining cases covered by finiteness.

Take $s=t-1$, $s'=L_0-t-1$, supposing $s\le s'$ by symmetry. Then
$$
Q_t/Z=\theta^2(1-\theta)^2
\sum_h D_s(h)D_{s'}(a-1-h)/D_{L_0}(a).
$$
The upper bound follows by summing the first Gaussian for a factor $C\sqrt{s+1}$. For the lower bound, choose $0\le h\le s$ within $\sqrt{s+1}$ of $s\theta$. There are at least $c\sqrt{s+1}$ such choices and $a-1-h$ differs from $s'\theta$ by at most $1+\sqrt{s+1}$. This lies in $[0,s']$ for all sufficiently large $s'$ uniformly in the density interval. For bounded $s'$ the finitely many remaining cases have $Q_t>0$ because $0\le a-1\le s+s'$. Using $s'+1\asymp L_0$ proves (NW8).

For $k\le L_0/4$ the sum in (NW1) divided by $Z$ is comparable to $k^{-1/2}$ by (NW8), using $k\le t\le2k$ for the lower bound and symmetry for the upper bound. In the remaining range each term divided by $Z$ is comparable to $L_0^{-3/2}$ and there are $(L_0+1)w_k$ terms. This completes (NW2). Its quadratic-form consequence follows by summation.

## Scope

The signs in (NW2) are signs of weighted row sums. The estimates give no entrywise sign for $M_{i2}=C_i-C_{i+1}$ beyond (NB3), and no control of the higher responses at a fixed positive atom. In [matrix.txt](matrix.txt), the numerical solutions of [matrix.c](matrix.c) for $n=12,18,20$ and three occupations each have positive entries throughout these rows. The direct comparison by [matrix_check.py](matrix_check.py) has maximum discrepancy below $6\cdot10^{-14}$ in (NW1). These computations are independent of the proof.
