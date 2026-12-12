# Adding a constant to the translated layer

Use [the uniform model of 63](../63-shift/proof.md), at any deterministic interior direction. Retain $H_j(t),a,b,d,J_j,V(k),\mathcal D_{ij}$ there and put $L(k)=\log(2+k)$. We use the estimates of [19](../19-tilts/STATUS.md) and [20](../20-profile/STATUS.md) with the same dependencies as in 63.

**Theorem 1.** Uniformly on every compact interval of horizontal means in $(1/2,\infty)$ there are constants $C,p<\infty$ with the following properties for $k\ge1$:
$$
 \begin{split}
 d^2\le V(k)-V(k-1)&\le C L(k)^p,\\
 c |d|\sqrt k\le\Lambda_a(k)&\le C\sqrt k\, L(k)^p,\\
 \big\| B(0,k e_i)-k\mu_i\big\|_q&\le C_q\sqrt k\, L(k)^p
       \qquad(i=1,2,\ 1\le q<\infty).
 \end{split}\tag{L1}
$$
Here $\mu=(a,b)$ and (PF1) of 20 defines $\Lambda_a$. We can also replace the single endpoint in the last line by the maximum in absolute value over the first $k$ partial sums, changing $C_q$. The same bound holds for centered antidiagonal differences and their partial maxima.

At the specific $t_*$ of [01, (M2)](../01-moments/proof.md) one also has
$$
 \liminf_{k\to\infty}\frac1k\operatorname{Var} B(0,k e_i)>0
 \quad(i=1,2).
 \tag{L2}
$$
In fact, if $t$ is the horizontal fraction of a strictly quadratically supported direction, the lower bounds on these two lower limits are $(1-t)d^2$ and $t d^2$, respectively. The proof uses [25, (MS1)](../25-caps/slope.md) to make both strictly positive at $t_*$. Here and below $d$ is signed.

**Additional bound.** For any $D>0$ there is a fixed $R$ such that, uniformly over $k\ge2$, the total mass in (S2) from $s\ge\lceil k^R\rceil$ is at most $C_D k^{-D}$.

## 1. A second path on the input profiles

Fix $i<j$, $k=j-i$, and the linear form
$$
 f(h)=h_i-h_j-d(i-j).
$$
Join each profile $h$ to $S h+B$ where $(S h)_r=h_{r+1}$ and $B\ge0$ is deterministic. As in 63, change the coordinates linearly in increasing index order, now to $h_{r+1}+B$. Let $M^B_{j,T}$ be the expected integral of $f(Q)\,dQ_j$ on the image of this path from $H(-T)$ by the $T$ later layers through zero. Integration at $T=0$ gives
$$
 M^B_{j,0}=\tfrac12\{(d+B)^2-V(k)+V(k-1)\}.
 \tag{L3}
$$
Indeed the integrand starts at $d+B-\sum_{r=i+1}^{j-1}(J_r-d)$ at this segment, and the change in the $j$th coordinate is $J_j+B$.

Write $D_{B,s}$ for one layer's contribution at index $s$ in (S2) with $g=1$, using the following change to (S1). Add $B$ to $L_r$ for every $r\le x$ including the left site of the displayed pair. The height on the right member of the pair is unchanged. We claim
$$
 M^B_{j,s}-M^B_{j,s+1}\ \ge -D_{B,s}.
 \tag{L4}
$$

To see this use $h=H(-s-1)$, $A_r=\max(h_{r-1},h_r)$, $W=W(-s)$, $X=\Phi_W h$. In the image by $\Phi_W$ the step changing coordinate $r$ moves the two maxima before adding weights along
$$
 (x(z),y(z))=(\max(h_r+B,z),\max(z,h_{r+1})),\qquad
       z\colon h_r\longrightarrow h_{r+1}+B .
$$
The first maximum changes only if $h_{r+1}>h_r$, and then both motions are nondecreasing. Replace this part of the image by first moving the left output to its final value and then the right one. This can only increase the integral after the subsequent layers. Indeed for the two coordinates of any such pair the pulled-back form has exterior derivative with coefficient
$$
 \partial_x Q_i\,\partial_y Q_j-\partial_y Q_i\,\partial_x Q_j\ \ge0
$$
almost everywhere. The partial derivatives in these variables refer to the two moving output heights, with an additive weight immaterial to the calculation. Ordered optimal ancestors give the sign as in (S8). Equivalently, if two derivatives are nonzero in reversed order on an open affine piece, paths from the two sites must cross. Swapping their tails forces a tie between their two input choices, which cannot persist on an open set of independent height variables. The polygon enclosed by the new path and the reverse of the old path is positively oriented, since the new path first goes to the right and then up. Integrating on pieces and cancelling common boundaries as in 63 proves the assertion, including possible coincident parts and fixed other coordinates. If the first maximum does not change the replacement is identical.

After this replacement the output sites move in increasing order. At site $r$ the two successive motions join $X_r$ through $h_r+B+W_r$ to $A_{r+1}+B+W_r$. Retracing can be cancelled. Comparing this path with the path out of $X$ to $S X+B$ is now the same endpoint calculation as (S7), with the left member of a repeated pair having the extra $B$. The earlier coordinates include $B$ as well. Thus the integral on the path out of $X$ minus the integral on the replaced path is $-D_{B,s}$ in expectation. This proves (L4) with the indicated orientation. For $B=0$ it is an equality by 63.


## 2. The initial term and a long straight segment

For some $\eta>0$ we have
$$
 |M^B_{j,T}|\le C k T^{-\eta}\qquad
     (T\ \text{large},\ 1\le k\le T/8,\ 0\le B\le \log^p(2+T)).
 \tag{L5}
$$
Any fixed finite $p$ is allowed, with constants depending on it. To prove this translate so $j=0$. Use the argument of (S10)–(S12). For the new path the input error tolerance $C T^{\beta'}$ works unchanged for large $T$, and maximum displacement from the initial input or output profile is bounded by $U_T+B$ on the same cones. The two outer stationary fields still bracket the output increments throughout the path. This gives the second norm bound of (S12) with an exponent $\delta_1>0$ uniformly at output indices in $[-T/2,T/2-1]$. Take $\delta_1<1/2$. The variation argument of 63 uses two partial maxima, now with $B$ included in the first one. It gives total variation at station zero at most $4(U_T+B)$. Write $D_{j,T}^B$ for the total signed change there, or at its translate $j$. For every $\epsilon>0$,
$$
 \begin{split}
 \left|M^B_{0,T}-\mathbb E[f(Q(0))D^B_{0,T}]\right|
   &\le C_\epsilon k T^{-\delta_1+\epsilon},\\
 \|D^B_{r,T}-D^B_{0,T}\|_2&\le C r T^{-\delta_1},\qquad 0\le r\le T/4 .
 \end{split}
$$
Here $Q(0)$ is the initial point of the image path. For the first line sum the gradient errors over the $k$ intervening edges before applying Cauchy–Schwarz against the variation bound.

Translate both factors by $0\le r<m=\lfloor T^{\delta_1/2}\rfloor$ and average. Replace the second factors by $D^B_{0,T}$ at cost at most $C k m T^{-\delta_1}$ using unit moments. The first-factor average has second norm at most $C k m^{\beta-1}$ by (PF3) on both axes, since it is a sum of $k$ centered antidiagonal sums of length $m$, divided by $m$. The second factor has second norm at most $C_\epsilon T^\epsilon$. Choose $\epsilon<\delta_1(1-\beta)/4$. This proves (L5). Setting $B=0$ and using the exact equality of (L4) through arbitrarily long finite times proves the additional bound by taking $R$ large after $D$.

For the estimate in (L4) with $B>0$, view $u,v$ in the definition of $D_{B,s}$ as independent uniforms at $x,x+1$ of the ordinary layer and bound $K$ by one. All ordinary heights at and to the right of $x+1$ are then unchanged in the modified layer. At $x$ the modified height exceeds that at $x+1$ by at least $B-1$. Suppose $r=\lfloor B/2\rfloor\ge2$, $s\ge r$, and the two selected indices in the modified experiment are $x,x+1$. The path from $x+1$ to $j$ must move one step right at each of the first $r$ layers. If the first stay occurs at step $l\le r$, the path from $x$ moving right at every step up to $l$ reaches the same vertex. Up to there it loses at most $l-1$ in weights, so it would give a strict improvement.

All paths from layer $-s$ to the point reached by this straight segment at step $r$ start at or to the right of $x+1$, by the maximum speed of one. Thus this straight segment is also maximizing with the ordinary stationary input. Its ordinary height difference is the sum of its $r$ fresh weights. The ordinary difference is a translate of a first-axis Busemann sum of length $r$, with mean $ar$. The independent weight sum has mean $r/2$. The positive gap $a-1/2$ is uniform on compact mean intervals. The large-deviation bound for the weight sum and (PF2) with $\Lambda_a(r)\le C r^\beta$ show that the probability of equality is at most $C\exp(-c r^\lambda)$ for some $\lambda>0$. One can test both at threshold $(a+1/2)r/2$. No independence between the two sums is used.

For the source with $i<j$ one needs $s\ge k-1$ by the input cones, and there are at most $s+1$ choices of $x$. Choose $R>1$ so large that the right side of (L5) is bounded by one at $T=\lceil k^R\rceil$ for large $k$. Choose $B=L(k)^{p_1}$ with $p_1\lambda>1$. Then for large $k$, $2\le r\le k-1$, and
$$
 \sum_{0\le s<T}D_{B,s}\le C T^2\exp(-c r^\lambda)\le1.
$$
Combining (L3)–(L5) gives $V(k)-V(k-1)\le(d+B)^2+4$. Bounded $k$ use unit moments. The lower bound is (S4).

## 3. From the antidiagonal to the axes

Summing first differences and using dyadic prefix decompositions yields
$$
 \left\|\max_{|l|\le k}|H_l(0)-H_0(0)-d l|\right\|_2\le C\sqrt k L(k)^{p_2} .
 \tag{L6}
$$
Indeed after rounding up to a dyadic length $N$, at block size $m\le N$ the second norm of the largest absolute sum over aligned blocks is at most $\sqrt{2N/m}$ times the second norm for one such block. This costs one further logarithm on summation.

For $j=0,k$, express $H_j(k)-H_0(0)$ by its maximum over initial indices in $[j-k,j]$ and $k$ subsequent layers. Replace the initial heights relative to their pin by $d l$ at each initial index $l$. The change has second norm bounded by (L6). The resulting maximum has variance at most $k$, by revealing the $k$ independent layers successively. Each replacement of a single layer changes the maximum by at most one. Subtracting expectations, this gives the bound in (L6) for each centered axis sum in second norm. This argument does not require a rate of approximation for the mean passage time.

Apply [20, (PF14)](../20-profile/proof.md) with $\alpha=1/2$ to get the upper bound for $\Lambda_a(k)$. Reflection gives the same conclusion at the vertical mean. Use (PF2) for all the fixed-moment bounds. The antidiagonal uses the sum of two axis bounds. For a partial maximum choose a moment order larger than both $2$ and the requested $q$ and repeat the dyadic argument of (L6) at this order. The aligned maximum now costs $C_q (N/m)^{1/q'}$ for some $q'>2$. The sum is bounded by a constant times the largest scale bound. Increasing $p$ to include all required log powers proves (L1), with the lower bound from (S6).

## 4. Positive lower limit in a curved direction

Let $\rho=t/(1-t)$ at a fixed interior direction with strictly quadratic support. Then $w_m\le C\sqrt{m A_m}$ by [15, (AT1)](../15-all-lengths/proof.md) or by the bound $m\psi_a\le2 A_m$ on the defining displacements, (TU1) and the quadratic gap. Here $\psi_a(x)=a x+b-G(x)$. Using (L1), (PF4) and $w_m\le C m$ gives
$$
 A_m\le C\sqrt{w_m} L(m)^p,\qquad
 w_m\le C m^{2/3}L(m)^{2p/3},\qquad
 A_m\le C m^{1/3}L(m)^{4p/3}.
 \tag{L7}
$$
These are upper bounds.

Take $l=\lfloor(1-t)k\rfloor$. Insert $(l,-l)$ in the centered difference from zero to $(k,0)$. The second leg has displacement $(k-l,l)$ with $k-l=\rho l+O_t(1)$. Its second norm after centering is at most $C_t(1+A_l)$ by (PF16) and unit moments. Its ratio to $\sqrt k$ tends to zero by (L7). The first centered leg has variance $V(l)$ by stationarity. Consequently
$$
 \left|\sqrt{\operatorname{Var} B(0,k e_1)}-\sqrt{V(l)}\right|
 \le C_t(1+A_l)
$$
for large $k$. This proves the first lower limit by (S4). Reflection proves the second. In the setting of (M2), differentiability and the maximizing condition give $d=1-2t_*$, strictly larger than $1/3$ by (MS1). This proves (L2).

In particular this proof does not use (B4) as an assumption. It does not give a finite upper limit for the normalized variances or a Gaussian limit.

