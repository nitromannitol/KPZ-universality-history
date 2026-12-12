# An upper bound on the time of positive gaps of nearby ranks

Use the hypothesis and notation of [Theorem 27, (MV42)](annuli.md). With $a$ a horizontal mean in the interior compact interval $I$, put $M_a(L)=\min\{2^i:i\ge0,\ w_{2^i}(a)\ge L\}$. Let $p_T(a)$ denote the probability that the two recovering paths from $0$ and $e_1-e_2$ are distinct at step $T$, as in [11](../../results/11-basins/proof.md). For $a_0<a_1=a<a_2$ in $I$ use the notation of [Theorem 4](meeting.md),
$$
 U_z=I_z^1-I_z^0,\qquad V_z=I_z^2-I_z^1,\qquad
 d_U=a_1-a_0,\qquad d_V=a_2-a_1,\qquad
 F=d_Ud_V\lambda,
$$
where $I_z^j=B_{a_j}(z,z+e_1)$ and
$$
 \lambda=\frac{b(a_0)-b(a_1)}{d_U}
             -\frac{b(a_1)-b(a_2)}{d_V}
$$
uses the vertical means $b(a_i)$. All these labels have unique supporting ratios $\rho(a_i)$ by [the direction report, Theorem 21](../direction/balanced.md). The proof of Theorem 4, Steps 1 and 2 applies at this middle label. It uses only strict support at these three labels, the horizontal and rational ergodic limits and the ordered gradients with (AD7). Write $U[c,d),V[c,d)$ for horizontal sums on row zero.

**Theorem 28.** Conditional author proof pending the lead's check. Under (MV42), uniformly for these labels and $T\ge1$,
$$
 p_T(a)\le C/w_T(a).
 \tag{MV52}
$$
For each $D>0$ uniformly over integers $1\le K\le L$,
$$
 \mathbb E[V_0 U[1,K+1)]
 \le C_D F M_a(L)
      +\frac{C_D}{K}(d_U K+K^\beta)(d_V K+K^\beta)(K/L)^D .
 \tag{MV53}
$$
Constants may depend on the model, the bounds in (MV42) and $I,J$. The coalescence estimate has a different proof by the direction helper using disjoint paths. The proof here also supplies the first moment for nearby ordered ranks in (MV53).

Suppose in addition the middle label has the two-sided quadratic contact [(DL3)](../direction/balanced.md). Write $q_K=\max(d_U,d_V)K^{1-\beta}$. Then if $d_U/d_V$ stays between two fixed strictly positive finite constants, for every $0<\epsilon<1$,
$$
 q_K\le1\quad\Longrightarrow\quad
 \mathbb E[V_0 U[1,K+1)]\le C_\epsilon d_U d_V K q_K^{1-\epsilon}.
 \tag{MV54}
$$
In particular, if $m,n\ge1$ and $N=m+n$ with $q_N\le1$,
$$
 \operatorname{Cov}(V[-m,0),U[0,n))
 \le d_Ud_V mn\big(C_\epsilon q_N^{1-\epsilon}-1\big).
 \tag{MV55}
$$
The constants here also depend on that contact and on the ratio bounds. For $\beta=1/2$ this gives a strictly negative sign up to a fixed small multiple of the inverse square of the larger shift. It leaves the three mixed terms of [Theorem 4, (MC9)](meeting.md) at these separations uncontrolled. The existence of an interval satisfying (MV42) at the prescribed $t_*$ is not asserted.

## Killing a short target interval

**Step 1. A sufficient condition on the upper row, author proof under (MV42).** Given a fixed row, call a column $x$ good for $(k,L)$ if (MV43) holds at that site with the constant chosen for the desired exponent there. We may further require $W$ to exceed a fixed large constant, increasing the error constant for bounded $L/k$. More explicitly in the proof of Theorem 27 the candidate scales are at least $2^{\log_2 L-\alpha\log_2(L/k)/2}$, which grows uniformly as $L/k$ grows. Goodness uses only weights on or above that row.

Take terminal heights on this row equal to $B_a((y,0),0)$ up to a common shift, with coordinates translated to make the row index zero. Their centered values, after adding $ay$ and subtracting a constant, are the negatives of the centered horizontal sums. For any good $x$ choose one witnessing $W$ deterministically from the upper data. Put $h=M_a(W)$. By (MV44), $W\asymp w_h$ and $W^\beta\asymp A_h$. The oscillation on
$$
 [x-k,x+k]\cup\{x-W,x+W\}
$$
of these centered heights is at most $C A_h$. Extend the heights on this set to a profile on $[x-W,x+W]$ taking values in their range. By [the direction helper, Theorem 24, (DM3)](../direction/extinction.md), with conditional probability at least $p_0>0$ in the next $h$ fresh rows below this one, for every lower starting point on row $-h$ the ordinary scores to all columns in $[x-k,x+k]$ plus their centered terminal heights are strictly beaten by the better of the two scores to $x-W,x+W$ plus their centered heights, whenever a central column is reachable. Here the terminal column is the first entrance on the upper row. This uses $k\le W/16$, and the comparison on the smaller target set follows by discarding the added points in (DM3). The same conclusion holds when the actual terminal heights agree with the specified ones only on a subset of the small interval and are at least the specified heights at the two outer columns, with that subset as target.

Since $h\le M_a(L)$, the target is then missed by every maximizing path from $M_a(L)$ rows below. This follows by taking its suffix from its first entrance on row $-h$. The positive constant $p_0$ may depend on the chosen exponent of goodness but is uniform in the upper data and the three labels. All comparisons use first entrances, with the final vertical step charged without the weight of the site it reaches.

**Step 2. A single-label preimage interval, author proof under (MV42).** For $t\ge1$ let $F_t(i)$ be the column of first entrance on row zero of the recovering ray from $(i,-t)$ at label $a$. This is a nondecreasing map, by planarity and continuation after meeting. Its values are finite almost surely by [09, (L1)](../../results/09-labels/proof.md). It tends to both signed infinities in the corresponding directions since $F_t(i)-i$ has a fixed law and the map is nondecreasing. Write
$$
 A_t=\{i:F_t(i)=0\},\qquad n_t=|A_t|,\qquad P_t=\mathbb P(n_t>0).
$$
These sets are finite integer intervals, possibly empty. Emptiness persists with increasing $t$. Horizontal translation and summation give
$$
 \mathbb E n_t=1,\qquad P_t=\mathbb P\{F_t(0)\ne F_t(1)\},\qquad
 \mathbb E\sum_{i\in A_t}\mathbf1_{\{(i,-t)\text{ is bad for }(k,L)\}}
 \le C_D(k/L)^D .
 \tag{MV56}
$$
For the second equality count the final index of the preimage of zero, unique when the interval is nonempty, then translate the index to zero and sum over its image. For the last estimate translate each $i$ to zero and sum the conditions $F_t(0)=-i$, using (MV43) for the remaining bad event. No independence between that event and the image is needed.

Use $D=2$ in (MV56). For each dyadic $k\le L$, if $k/2<n_t\le k$ and $A_t$ has no good index for $(k,L)$, the last sum is at least $k/2$. The sum of these exceptional probabilities is at most $C/L$. Widths larger than the largest such dyadic $k$ also cost at most $2/L$ by the first identity of (MV56). Otherwise on $\{n_t>0\}$ choose any good index in the interval at the corresponding $k$. The entire interval lies within distance $k$ of this index. The data determining the choice use only rows at or above $-t$. Apply Step 1 with this as the upper row and $A_t$ as the target. If all paths miss it, no ray from the chosen lower row can reach zero at first entrance on row zero. Thus
$$
 P_{t+M_a(L)}\le (1-p_0)P_t+C/L.
 \tag{MV57}
$$

To obtain $P_t\le C'/w_t$ directly from (MV57) we need ratios of widths close to one over small relative time increases. One can avoid this requirement by grouping a fixed number of equal increments. Choose an integer $s$ so large that
$$
 (1-p_0)^s\sup_{a\in I,\,t\ge2} w_t(a)/w_{\lfloor t/2\rfloor}(a)\le1/2,
$$
possible by (DL5). For all large $t$ take the largest dyadic $m\le t/(2s)$ and $L=w_m(a)$. Then $M_a(L)\le m$ and $L\ge c_s w_t$ by (DL5). Apply (MV57) consecutively $s$ times starting at $\lfloor t/2\rfloor$ and use monotonicity to conclude
$$
 w_t P_t\le \tfrac12 w_{\lfloor t/2\rfloor} P_{\lfloor t/2\rfloor}+C_s.
$$
This proves the bound for $P_t$, including bounded $t$ by increasing the constant.

To pass to antidiagonal starts, fix $c>0$ small and $m=\lfloor cT\rfloor$. Consider the paths from $(i,-i)$ for $0\le i\le m$. Outside a set of probability $O(T^{-3})$ they all enter row $m$ within $T$ steps by (L1) and a union bound, taking $2c$ strictly smaller than a uniform lower bound on their vertical fraction. This use is uniform by ordering the paths against the most horizontal fixed endpoint of the interval as in [the direction report, (DA10)](../direction/windows.md). They enter row zero at columns in $[0,T+m]$. Their entrance columns at row $m$ form a nondecreasing list. On the stated event, every consecutive pair distinct at step $T$ has distinct first entrances on row $m$. The number of such pairs is bounded by the number of adjacent changes in the entrance columns on row $m$ of paths begun at $0,\ldots,T+m$ on row zero. Indeed the former list is a subsequence with possible repeated indices of the latter. By stationarity and (MV56) we obtain
$$
 m p_T(a)\le (T+m)P_m+O(m T^{-3}).
$$
Using the bound just proved and (DL5), including $w_T\le C T$, proves (MV52) after enlarging the constant for bounded times.

## Two ordered ranks

**Step 3. The intensity of short trajectories, author proof under (MV42).** Use the horizontal ranks of [Theorem 4](meeting.md),
$$
 u(X_j,j)\le s<u(X_j+1,j),\qquad
 v(Y_j,j)\le r<v(Y_j+1,j),\qquad G_j=X_j-Y_j
$$
for the differences $u=B^0(\cdot,0)-B^1(\cdot,0)$ and $v=B^1(\cdot,0)-B^2(\cdot,0)$. Integrate with respect to $\mathbb P(d\omega)\,ds\,dr$, writing $\mathcal M$ for this measure. By Theorem 4, Steps 1 and 2, every pair almost surely has one transition from positive to nonpositive gap in descent, after which the gap stays nonpositive. The measure of the transition across a given pair of rows with the upper $Y$ index fixed at zero is $F$. For any integer $h\ge1$,
$$
 \mathcal M\{Y_0=0,\ G_0>0,\ G_{-h}\le0\}=hF .
 \tag{MV58}
$$
Indeed split by the transition from row $-j$ to $-j-1$ for $0\le j<h$, and by $Y_{-j}$. Translate horizontally by that index and vertically by $-j$, shifting ranks by the corresponding potential values. The ranks retain Lebesgue measure. Summing over $Y_{-j}$ now removes the original constraint $Y_0=0$ and leaves exactly one transition at the translated site.

At row zero the height
$$
 H(z)=\max\{B^2(z,0)+r,\ B^1(z,0),\ B^0(z,0)-s\}
$$
is its middle term precisely on $(Y_0,X_0]$ up to null rank boundaries. At every lower row the same formula gives the propagated height by optimizing first to row zero, then over labels, or in the opposite order. In particular a lower site where the middle term wins has a maximizing path whose first entrance lies in the original middle interval. This follows since an optimal middle path to another column would be beaten there by an outer term. The optimal paths to row zero exist by recovery for each label, and ties between labels at any site have zero rank measure. The data on row zero and the two ranks only involve the weights at or above that row.

Assume now $L\ge2K$. On $\{Y_0=0,\ 1\le G_0\le K\}$, suppose there exists a good index $x\in[0,K-1]$ on row zero for $(2K,L)$. The middle interval is contained in $[x-2K,x+2K]$. Its heights agree there with the middle label on the target and dominate the middle label at the two outside columns. Step 1 therefore gives conditional probability at least $p_0$ of $G_{-M_a(L)}\le0$. By (MV58),
$$
 \mathcal M\{Y_0=0,\ 1\le G_0\le K,\ \text{some such good index}\}
 \le p_0^{-1} F M_a(L).
 \tag{MV59}
$$

**Step 4. Averaging over a horizontal interval, author proof under (MV42).** With no goodness condition the measure on the left of (MV59) is $\mathbb E[V_0 U[1,K+1)]$. If no such index is good, each of the $K$ bad indicators equals one. Use their average to bound this part of the measure. Translating each tested index to zero shows this part is at most
$$
 \frac1K\mathbb E\left[
    V[1-K,1)\, U[1-K,K+1)\,
    \mathbf1_{\{0\text{ is bad for }(2K,L)\}}\right].
$$
The fourth norms of the two factors are at most $C(d_V K+K^\beta)$ and $C(d_U K+K^\beta)$ by (MV38) applied to the two differences. Take exponent $2D$ for goodness and use Hölder together with (MV43). Combining this bound with (MV59) proves (MV53). For $K\le L<2K$ the same computation with the indicator replaced by one suffices.

**Step 5. At two-sided quadratic contact, author proof under (MV42).** By (DL4), (MV44) we have $M_a(L)\asymp L^{2-\beta}$. Also $\lambda\le C\max(d_U,d_V)$ since the two ratios in its difference lie between the respective characteristic ratios, and these change by at most $C|a'-a|$ from the middle point. For the latter bound, the lower quadratic tangent bound at the middle point gives
$$
 c|\rho(a')-\rho(a)|^2
 \le a\rho(a')+b(a)-g(\rho(a'),1)
 \le |a'-a|\cdot|\rho(a')-\rho(a)|
$$
by comparing the two supports at $\rho(a)$ and $\rho(a')$ on a compact interval. Now for $q=q_K\le1$, take $L=\lceil K q^{-\theta}\rceil$ with $\theta=\epsilon/(2-\beta)$. Divide (MV53) by $d_Ud_V K$. The first term is at most $C_D q^{1-\theta(2-\beta)}$ and the second at most $C_D q^{\theta D-2}$ by the ratio bounds. Taking $D\ge3/\theta$ proves (MV54). Each separation occurs at most $\min(m,n)$ times for the two blocks of (MV55), and $\min(m,n)N\le2mn$. Summing (MV54) as a bound for all these products and subtracting the product of the means proves (MV55).
