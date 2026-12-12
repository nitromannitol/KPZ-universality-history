# Two lists at a fixed cut and at a single-seed slab, with zero slope allowed

Use the law of [117](../117-limits/proof.md). We assume
* the stationary block upper bound (P6) of [122](../122-boundary/proof.md) on the original law,
* the survival inequality (L1) of [121](../121-lift/proof.md) for fixed $B>0$ and constant $C_1$.

Neither an upper bound on the support nor the stronger translation hypothesis (P7) of 122 is needed below. The constants are locally uniform on the whole real line of labels $d$.

**Theorem 1.** Under these hypotheses all contacts are singletons. The shape derivative is locally $1/2$-Hölder. The estimates (D1)–(D3) of [95](../95-doubling/proof.md) and (G1)–(G9) of [96](../96-geometry/proof.md) hold on all the indicated compact sets for the given law.

**Theorem 2.** For the stationary profile the estimates (C1)–(C3) of [101](../101-cut/proof.md) hold with the factor $d^2$ on the ordinary probability bound replaced by 1. For the independent slab with single seed, (A1)–(A2) of [102](../102-seeds/proof.md) hold with the same replacement. We recall the two bounds explicitly below.

## 1. Stationary estimates and passage bounds

Here are the needed details for Theorem 1. The upper bound (P6) implies an exponential tail for the weights by recovery (the minimum of the two one-edge increments), and gives the maximal spatial estimate by dyadic summation. As verified in [122, §2](../122-boundary/proof.md), the two-start and terminal estimates of [93](../93-bounded/proof.md) give (BL2) and $m(d,r)\ge c r^2$. This implies the asserted modulus for the derivative by [93, §6](../93-bounded/proof.md). The signed identity and its mass formula are (U2) of 117. The upper bound on the masses $q_k$ follows from $V(k)\le Ck$ and monotonicity of $q_k/k$. The age remainder in (AR3) of [94](../94-rectangles/proof.md) holds as well. Indeed the comparison at $h=T^{-1/12}$ in 122 §2 includes the affine input approximation of 94 §2 by the same separation of inputs. On failure the norm cost of the affine gradient is at most $C_l T\log(2+T)$ by a union over its two finite cones. The error for stationary gradients is controlled by (P6). The spatial average of the linear test of length $k$ over $L$ translates has second norm at most $C k/\sqrt L$ by (P6) applied to each of the $k$ centered sums of length $L$. Hence the proof for the linear test in 94 §2 gives
$$
               q_k^{\ge T}\le C k T^{-\alpha}\qquad(T\ge8k).
 \tag{A7}
$$

By (L2) of 121 and $V(k)\le C k$, (D3) now holds also at zero. This is the sole use of the exclusion of zero from the slope intervals in the proof of (D1)–(D2) in 95. The other uniformity issue is unbounded support, addressed as follows.
* In a contradiction sequence for (D1) the slab length for any fixed multiplier is at most $C A^4$ with $A=1/r$, by $m(d,r)\ge c r^2$. Exchanging endpoint conventions on a polynomial-sized cone therefore costs $o(A)$ in each fixed norm by the exponential tail. This is the only extra cost in reversing the path test for the extension to fixed cuts in 95 §2. The strict path test used as a function of the slab still depends just on the counted weights. The bounds for the full slabs come from (BL2) and (P6). As detailed in [119, §1.3](../119-cutoffs/proof.md), the crossing proof uses only the resulting moments, the product estimate, and the two supporting lines. The strict loss test then uses (D3), the profile comparison, independence of the later profile differences, and positive association for independent weights. The group estimate is unchanged. This proves (D1). Removing possible atoms of the contact measure and comparing on shorter intervals as in 95 §6 gives singleton contacts and (D2) also at zero.
* Define $T=A^2/m(d,1/A)$, $W=A^2$ in the arriving convention (G1). Now (G2) follows from (D2) and the lower mass bound. In [119, §2](../119-cutoffs/proof.md) the proof for a given unbounded law requires only these scale estimates, (P6), (D3), (BL2), the stationary representation, and an exponential tail for the weight. In particular for a piece starting in a unit window the sum of $(|W_z|/A-1)^+$ over the entire allowed cone has a uniform exponential moment since its size is polynomial in $T$ and $A\ge cT^{1/4}$. This controls overshoots in the disjoint crossing tests of 96 §2. In reversing the spatial modulus the smallest nontrivial allowed spatial factor times $A$ is at least $A^{1-2\theta}$ for a chosen $\theta<1/2$, absorbing endpoint costs outside a stretched exponential exception. All the remaining comparisons of 96 use (D3), moment and scale estimates, crossing, and independent path tests, including the fixed lower-index tie rule. This gives (G3)–(G9) directly at the original law. In particular at a fixed window and positive fractional durations in (G4) the random prefactor has all fixed moments uniformly bounded. No approximation of tied paths by passage to a limit of cutoffs is involved.

## 2. An ordered-list test

Let $L,R$ be nonempty finite station lists, $\max L<\min R$, with offsets. For a raw profile $H$ let $M_L(H),M_R(H)$ denote their two offset maxima, $X(H)=M_R(H)-M_L(H)$. Let $G$ be the gap of $m\ge1$ stations strictly between the lists. Test every $j\in G$ by $\phi(X)$ with $\phi$ continuously differentiable and $\psi=\phi'$ taking values in $[0,1]$. At a finite time horizon $t$ take the averaged signed output minus input integral
$$
 \mathscr I_w(\phi)
    =\frac1m\sum_{j\in G}\big(M_j^w(\phi\circ X)-M_{j,t}^w(\phi\circ X)\big),
                   \qquad w=0,B .
$$
We also allow the stationary depth limit as described below. Write $\mathcal V_{L,R}$ for the unlifted area measure with both lists successful as in 101. At finite depth only sources within the slab are included. We have
$$
       \mathscr I_0(\phi)\ge\int\psi(X(Q))\,d\mathcal V_{L,R}\ge0,
 \qquad
       \mathscr I_B(\phi)\ge-C_1\mathscr I_0(\tilde\phi)
 \tag{A8}
$$
whenever $0\le\tilde\phi'\le1$ is continuous and $\tilde\phi'(y)\ge\psi(x)$ for $|x-y|\le B$.

To prove this first replace each maximum by a logarithmic soft maximum with parameter $\lambda$, and let $\lambda\to\infty$ in (L6) of 121. At a fixed finite horizon everything is integrable by the finite second moments and finite masses of the two area densities. The derivatives on a list converge to equal shares on its maximizing set with the corresponding sign. In the resulting coefficient $\mathcal A_j$, a gap station $j\in I$ selects the nonnegative right-list derivative carried by $J$, and $j\in J$ selects the sign-reversed left-list derivative carried by $I$. These are the only possible contributions by order. At almost every pair of integration coordinates, on each list a maximizing origin class containing a mark is the only maximizing class on that list. This follows by comparing the affine maxima including the offsets, since different classes have different two-coordinate slopes. Thus the relevant derivative share at a contributing station is one before multiplication by $\psi$. On success all $m$ gap stations contribute by adjacency. This proves the first inequality.

For the second use (L7). At a contribution of the negative part take the new marks $U+B,V$ at lift zero and leave all other weights unchanged. The height reductions are at most $B$ at every output and the list difference moves by at most $B$. The gap station and the maximizing class on the indicated opposite list retain their forced marks, since the only competitors reduced are strictly to the left of the marks. Thus their contribution is covered by the unlifted one using $\tilde\phi$. This argument is valid one gap station at a time, with zero requirements on the class of maximizers on the unused list. It proves (A8).

For the stationary version, replace $M_{j,t}^w$ by $(d+w)\mathbb E\phi(X(H))$ and use all ages in $\mathcal V_{L,R}$. To justify this, apply (P11) to the smooth approximations with supports of the tests fixed and derivative bounds finite. The proof of (P11) used just (P6). Alternatively its estimate of the change of test on the deep image path applies directly to these Lipschitz tests and at lift zero (U2) passes to maxima by bounded derivatives and finite masses. On each finite edge or finite family of image edges the integrated soft approximation converges by uniform approximation, and each of the finitely many derivative-weighted masses at lift zero converges by domination. Hence the depth limits of these line integral differences have the claimed form. The positive success measures at lift zero increase to their full mass. This suffices for the passage in (A8).

## 3. Stationary lists

Put $n=\max R-\min L$, $N=\#L+\#R$. We claim
$$
 \begin{split}
 \mathcal V_{L,R}(1)+1&\le C\sqrt{n/m},\\
 \mathcal V_{L,R}\{|X(Q)-z|\le a\}
       +\mathbb P\{|X(H)-z|\le a\}
    &\le C\left(\frac{a}{\sqrt m}
                +\frac{\log^2(2+N)}{\sqrt a}\right),
             \qquad a\ge1,\ z\in\mathbb R .
 \end{split}\tag{A9}
$$
Write $X=X(H)$, $D=M_L((H_{l+1})_l)-M_L(H)$ and $Y=\sum_{j\in G}(J_j-d)$. Evaluation of the final integral gives exactly
$$
 \mathscr I_w(\phi)
   =m^{-1}\mathbb E[Y\phi(X-D-w)]
               +(d+w)\mathbb E[\phi(X-D-w)-\phi(X)] .\tag{A10}
$$
For $w=0$ and a linear test of slope one, $\mathbb E D=d$ and the first term is bounded above by $C\sqrt{n/m}$ as in (C4) of 101 by centering the argument and using (P6). This gives the first line of (A9), since $1\le\sqrt{n/m}$.

Choose $\psi$ equal to one on $[z-a,z+a]$, zero outside $[z-2a,z+2a]$, of Lipschitz constant at most $1/a$ and in $[0,1]$. Choose $\tilde\psi$ with the same properties at radius $2a+B$, and primitives bounded by $C_B a$. By the proof of (C5) of 101, which uses just (P6),
$$
 \|D\|_2\le C\log(2+N),\qquad
      |\mathbb E[(D-d)\psi(X)]|\le C\log^2(2+N)/\sqrt a .
$$
Indeed average shifts over $\lceil a\rceil$ sites in the product, pay for the changes of the two maxima by their largest centered input change, and telescope the sum of the shifted $D-d$. The same bound holds for $\tilde\psi$. Taylor expansion in (A10) therefore gives
$$
 \mathscr I_w(\phi)\le
       C\big(a/\sqrt m+\log^2(2+N)/\sqrt a\big)
           -(d+w)^2\mathbb E\psi(X)
$$
and likewise for the enlarged test. Here the first term of (A10) uses $\|Y\|_2\le C\sqrt m$. At $w=0$ apply (A8) with the original test to bound the displaced part and $d^2\mathbb E\psi(X)$. Apply it again with the enlarged test at zero to bound the negative part of $\mathscr I_B(\phi)$. This bounds $(d+B)^2\mathbb E\psi(X)$ by the same error order. Since $d^2+(d+B)^2\ge B^2/2$, we obtain (A9).

## 4. Averages over single starting sites

Take the slab, $P,p,L,R,G,m$ of [102, §1](../102-seeds/proof.md), with a fixed window constant $B_0$ in place of its $B$. In particular the time length $t$ is between $T/B_0$ and $B_0 T$, all listed positions have transverse coordinate bounded by $B_0$ at their respective cuts, $p=\#P\ge W/B_0$ and $m\ge W/B_0$, with $P$ an integer interval. With single input $r\in P$ at height $dr$, use
$$
       H^r_j=dj+bt+K_{0,t}(r,j),\quad X_r=X(H^r),\quad
       D_r=M_L((H^r_{l+1})_l)-M_L(H^r).
$$
Write $\mathcal V^r_{L,R}$ for the corresponding successful area measure within the slab. Then
$$
 \begin{split}
 \frac1p\sum_{r\in P}\mathcal V^r_{L,R}(1)&\le C,\\
 \frac1p\sum_{r\in P}\left(
       \mathcal V^r_{L,R}\{|X(Q)-z|\le\epsilon A\}
       +\mathbb P\{|X_r-z|\le\epsilon A\}\right)
    &\le C(\epsilon+W^{-\kappa})
       \qquad (0<\epsilon\le1,\ z\in\mathbb R)
 \end{split}\tag{A11}
$$
for some $\kappa>0$. The slab has unconditioned independent weights. The offsets can be fixed by independent later data.

First justify (A8) for each single seed using ordinary input $-H$ at every other station and taking $H\to\infty$ at fixed duration and lists. For any realized finite cones, including fixed finite integrating weights, the ordinary output and displaced output on the tests eventually coincide with those from the single seed. All indicated stations are reachable even with one altered step since $W=o(T)$ and the contact fraction is uniformly interior. During the lifted initial shift the left seed $r-1$ moves up to $dr+w$, then $r$ goes down from $dr$. At every intermediate position at least one of these two seeds is at its high value. Thus all the low stations eventually have no effect. For domination, the tested heights along the initial shift, with ordinary later weights, are bounded in absolute value for $H\ge1$ by a deterministic constant at fixed parameters plus $C_t$ times the maximum weight magnitude in the finite cones. The total variation at each output is bounded by four times that bound, using the two monotone parts of completed moves and monotonicity on each edge. This suffices for linear and bounded tests. The area integrals are dominated by bounded derivatives and finite total plane mass at each of finitely many possible sources. For the success event, the accessible values and all maximizing classes stabilize for large $H$. This proves (A8) for each seed with its own image integral of the two moves.

Write $\mathscr I_w^r$ for this version of (A8). We verify that for either radius test as in §3 with $1\le a\le A$, or a linear test centered at $z_0=M_R((dl)_l)-M_L((dl)_l)$ with $a=A$,
$$
 \frac1p\sum_r \mathscr I_w^r(\phi)
      =\frac{d+w}p\sum_r \mathbb E[\phi(X_r-D_r-w)-\phi(X_r)]
                          + O(a/A). \tag{A12}
$$
This is an estimate of the signed integral itself. The endpoint profile of the image shift is $H^{r-1}+d+w$. Along this image $X$ is nonincreasing, as increasing the left input favors earlier sites and decreasing the right input does the same. This follows from the decreasing ratios of §2 of 121, and then comparison on the ordered lists. On a common slab $X_r$ is nondecreasing in $r$ by the same order. At each station the two moves pass through the maximum of their endpoint values, so the total variation equals the absolute difference of the endpoints.

By (G4) the ordinary kernels at all involved positions are bounded in absolute value by $UA$ for a variable $U\ge1$ of bounded fixed moments, and their changes in the seed by one cost at most $U A W^{-\theta}$ for some $\theta>0$. The variation at each output is thus bounded by $|d+w|+U A W^{-\theta}$. In the image integral the replacement of $\phi(X)$ along it by $\phi(X_r)$ costs in the average at most
$$
      \mathbb E[(|d+w|+U A W^{-\theta}) C U a]/p .
$$
Indeed the changes of the test telescope in $r$, with total at most $CUa$. Summation by parts in the remaining average of $(H^{r-1}_j-H^r_j)\phi(X_r)$ costs $C A a/p$ by subtracting the common plane. In the output integral the term with the centered sum over $G$ costs $C A a/m$, by telescoping and (G4). All these bounds are $O(a/A)$, proving (A12).

For the linear test at zero lift, spatial translation gives
$\mathbb E D_r=d+\mathbb E M_L(H^{r-1})-\mathbb E M_L(H^r)$. The mean maxima at either end differ from one common deterministic number by $O(A)$ by (G4). Thus (A12) is bounded above by a constant, giving the first bound in (A11).

For the interval estimate take $a=\max(\epsilon A,W^{1/3})$. The estimates (A5)–(A6) of 102 apply to the given law. In detail, the simultaneous two-slope bracket preceding the spatial modulus in 96 §3 now holds by Theorem 1. Use window parameter a large power of $\log(2+T)$, giving a bound by stationary increments with slopes displaced by at most $C\log^P(2+T)/A$ except with probability at most $C T^{-10}$. Use (P6) at moment of order $\log(2+T)$ for the polynomial number of sites. On failure the fourth norm of the absolute kernel bound from $t$ times a constant plus $t$ times the largest absolute weight in the finite cones is at most $C T\log(2+T)$ by the exponential tail. Cauchy–Schwarz on the squared contribution therefore absorbs this exception. This proves (A5) with $B_T=C\log^P(2+T)$. The spatial averaging of (A6) uses that $(D_{r,u},X_{r,u})$ tested after advancing both lists by $u$ has the law of $(D_{r-u},X_{r-u})$. With $k=\lceil a\rceil$ the two ends of the seed interval cost $O(B_T k/p)$, and after returning to $\psi(X_r)$ the change and the telescoped average cost $O(B_T^2/\sqrt a)$. These bounds work also for the enlarged test using the same $k$.

Apply Taylor expansion to (A12), using $\|D_r\|_2\le B_T+C$ from (A5). For $w=0,B$ we get
$$
 \frac1p\sum_r\mathscr I_w^r(\phi)
       \le C(\epsilon+W^{-\kappa})
                     -\frac{(d+w)^2}p\sum_r\mathbb E\psi(X_r),
$$
and likewise for the enlarged test. Here $W\ge c\sqrt T$, so any fixed $0<\kappa<1/6$ suffices. Apply (A8) after averaging in $r$ and combine both lifts exactly as for (A9). This proves (A11). As in 102 the ordinary bound is on an average over a deterministic seed interval, before the slab is sampled.
